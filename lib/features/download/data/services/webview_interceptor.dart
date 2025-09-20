import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:dio/dio.dart';
import 'package:browser_web_project/features/download/data/services/download_manager.dart';
import 'dart:convert'; // Import for UTF-8 decoding

class WebViewDownloadInterceptor {
  final DownloadManager _downloadManager;

  WebViewDownloadInterceptor(this._downloadManager);

  /// Set up download interceptor for InAppWebView
  void setupDownloadInterceptor(InAppWebViewController controller) {
    controller.addJavaScriptHandler(
      handlerName: 'downloadHandler',
      callback: (args) {
        if (args.isNotEmpty) {
          final url = args[0] as String;
          final fileName = args.length > 1 ? args[1] as String : null;
          _handleDownloadRequest(url, fileName);
        }
      },
    );

    // Inject JavaScript to detect download links
    controller.evaluateJavascript(source: _getDownloadDetectionScript());
  }

  /// Handle download request from web view
  void _handleDownloadRequest(String url, String? fileName) {
    if (_downloadManager.isDownloadableUrl(url)) {
      // This will be handled by the browser when the context is available
      debugPrint('Download detected: $url');
    }
  }

  /// Get JavaScript code to detect download links
  String _getDownloadDetectionScript() {
    return '''
      (function() {
        // Function to handle download links
        function handleDownloadLink(url, fileName) {
          if (window.flutter_inappwebview) {
            window.flutter_inappwebview.callHandler('downloadHandler', url, fileName);
          }
        }

        // Override window.open to catch download popups
        const originalWindowOpen = window.open;
        window.open = function(url, target, features) {
          const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
          if (url && downloadExtensions.some(ext => url.toLowerCase().endsWith(ext))) {
            handleDownloadLink(url);
            return null;
          }
          return originalWindowOpen.call(this, url, target, features);
        };

        // Intercept clicks on download links
        document.addEventListener('click', function(e) {
          const target = e.target.closest('a');
          if (target && target.href) {
            const url = target.href;
            const fileName = target.download || target.textContent.trim();
            
            const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
            if (downloadExtensions.some(ext => url.toLowerCase().endsWith(ext)) ||
                url.includes('download') ||
                url.includes('attachment') ||
                target.hasAttribute('download')) {
              
              e.preventDefault();
              e.stopPropagation();
              handleDownloadLink(url, fileName);
            }
          }
        }, true);

        // Intercept form submissions for file downloads
        document.addEventListener('submit', function(e) {
          const form = e.target;
          const downloadExtensions = ['.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx', '.zip', '.rar', '.7z', '.tar', '.gz', '.mp3', '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.jpg', '.jpeg', '.png', '.gif', '.bmp', '.svg', '.txt', '.rtf', '.csv', '.json', '.xml', '.apk', '.ipa', '.exe', '.msi', '.dmg'];
          if (form.action && downloadExtensions.some(ext => form.action.toLowerCase().endsWith(ext))) {
            e.preventDefault();
            e.stopPropagation();
            handleDownloadLink(form.action);
          }
        }, true);

        console.log('Download interceptor initialized');
      })();
    ''';
  }

  /// Handle navigation to download URLs
  bool shouldInterceptNavigation(String url) {
    return _downloadManager.isDownloadableUrl(url);
  }

  /// Get suggested filename from URL
  String? getSuggestedFileName(String url) {
    try {
      final uri = Uri.parse(url);
      final pathSegments = uri.pathSegments;
      if (pathSegments.isNotEmpty) {
        final lastSegment = pathSegments.last;
        if (lastSegment.contains('.')) {
          // Decode the URL-encoded filename
          try {
            return Uri.decodeComponent(lastSegment);
          } catch (e) {
            debugPrint('Failed to URI decode filename from path: $e');
            try {
              // Try to decode as UTF-8
              final bytes = lastSegment.codeUnits;
              return utf8.decode(bytes, allowMalformed: true);
            } catch (e) {
              debugPrint('Failed to UTF-8 decode filename from path: $e');
              return lastSegment;
            }
          }
        }
      }

      // Check query parameters for filename
      final queryParams = uri.queryParameters;
      if (queryParams.containsKey('filename')) {
        // Decode the URL-encoded filename from query parameter
        final rawFilename = queryParams['filename']!;
        try {
          return Uri.decodeComponent(rawFilename);
        } catch (e) {
          debugPrint('Failed to URI decode filename from query: $e');
          try {
            // Try to decode as UTF-8
            final bytes = rawFilename.codeUnits;
            return utf8.decode(bytes, allowMalformed: true);
          } catch (e) {
            debugPrint('Failed to UTF-8 decode filename from query: $e');
            return rawFilename;
          }
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error getting suggested filename: $e');
      return null;
    }
  }

  /// Fetch HTTP headers to check for Content-Disposition and extract filename
  Future<String?> getFilenameFromContentDisposition(String url) async {
    try {
      // Create a Dio instance for more control over the request
      final dio = Dio();

      // First, try using HEAD request which is faster and uses less bandwidth
      try {
        final headResponse = await dio.head(
          url,
          options: Options(
            followRedirects: true,
            validateStatus: (status) => status! < 400,
            headers: {
              'Accept': '*/*',
              'User-Agent':
                  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
            },
          ),
        );

        final contentDisposition = headResponse.headers.value(
          'content-disposition',
        );
        if (contentDisposition != null) {
          final extractedName = extractFilenameFromContentDisposition(
            contentDisposition,
          );
          if (extractedName != null) {
            debugPrint(
              'Found filename from HEAD Content-Disposition: $extractedName',
            );
            return extractedName;
          }
        }
      } catch (headError) {
        // If HEAD request fails, we'll try with GET later
        debugPrint('HEAD request failed, will try GET: $headError');
      }

      // If HEAD didn't work, try with a range GET request to minimize data transfer
      // Some servers only include Content-Disposition in GET responses
      try {
        final getResponse = await dio.get(
          url,
          options: Options(
            responseType: ResponseType.stream,
            followRedirects: true,
            validateStatus: (status) => status! < 400,
            headers: {
              'Accept': '*/*',
              'User-Agent':
                  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
              'Range':
                  'bytes=0-1', // Request only the first byte to minimize transfer
            },
          ),
        );

        // Cancel the download immediately since we only need headers
        getResponse.data?.stream.listen(null).cancel();

        final contentDisposition = getResponse.headers.value(
          'content-disposition',
        );
        if (contentDisposition != null) {
          final extractedName = extractFilenameFromContentDisposition(
            contentDisposition,
          );
          if (extractedName != null) {
            debugPrint(
              'Found filename from GET Content-Disposition: $extractedName',
            );
            return extractedName;
          }
        }
      } catch (getError) {
        debugPrint('GET request failed: $getError');
      }

      return null;
    } catch (e) {
      debugPrint('Error fetching Content-Disposition: $e');
      return null;
    }
  }

  /// Extract filename from Content-Disposition header
  String? extractFilenameFromContentDisposition(String disposition) {
    try {
      // Check for filename or filename*
      final filenameRegex = RegExp(r'filename="?([^"]+)"?');
      final filenameStarRegex = RegExp(r"filename\*=([^']+)'([^']*)'([^;]+)");

      // First try with RFC 5987 encoded filename (filename*=) - this is the preferred approach for international chars
      final matchStar = filenameStarRegex.firstMatch(disposition);
      if (matchStar != null && matchStar.group(3) != null) {
        final charset = matchStar.group(1)?.toLowerCase();
        final encodedValue = matchStar.group(3)!;

        // Handle UTF-8 and other encodings
        if (charset == 'utf-8' || charset == 'utf8') {
          // URL decode the UTF-8 value
          return Uri.decodeComponent(encodedValue);
        } else {
          // For other charsets, at least URL decode it (better than nothing)
          return Uri.decodeComponent(encodedValue);
        }
      }

      // Then try with standard filename parameter
      final match = filenameRegex.firstMatch(disposition);
      if (match != null && match.group(1) != null) {
        String filename = match.group(1)!;

        // Handle quoted-string format with potential escaping
        if (filename.startsWith('"') && filename.endsWith('"')) {
          filename = filename.substring(1, filename.length - 1);
        }

        // Try to decode potential percent-encoded UTF-8 bytes
        try {
          // Some servers incorrectly encode UTF-8 chars even in the standard filename parameter
          return Uri.decodeComponent(filename);
        } catch (e) {
          // If decoding fails, return the original string
          return filename;
        }
      }

      return null;
    } catch (e) {
      debugPrint('Error extracting filename: $e');
      return null;
    }
  }
}
