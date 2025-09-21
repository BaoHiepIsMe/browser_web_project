import 'dart:async';
import 'dart:convert';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';

import 'dart:io' show Platform;

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:browser_web_project/features/browser/presentation/widgets/acction_select.dart';
import 'package:browser_web_project/features/settings/presentation/screens/action_setting.dart';




import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';
import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:browser_web_project/features/browser/services/app_state_service.dart';

class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DeviceType currentDeviceType = DeviceType.mobile;
  InAppWebViewController? webViewController;

  String get currentTabId => context.read<TabCubit>().currentTabId?.toString() ?? 'default';

  int? get tabId => context.read<TabCubit>().currentTabId;

  final TextEditingController _textController = TextEditingController();

  // Đoạn dùng để đo vị trí search bar cho overlay suggestions
  final GlobalKey _searchBarKey = GlobalKey();
  double _suggestionsTop = 0;

  double zoomLevel = 1.0;
  bool isFullScreen = false;
  int progress = 0;

  List<String> searchSuggestions = [];
  bool isTyping = false;
  bool isSearchFocused = false;

  String currentTitle = '';
  String currentUrl = '';
  String? _savedUrlToLoad;

  StreamSubscription? _homepageSub;

  @override
  void dispose() {
    _homepageSub?.cancel(); // Hủy lắng nghe
    _textController.dispose(); // cũng nên dispose controller
    context.read<TabCubit>().clearCurrentTab();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _textController.text = widget.url;
    requestStoragePermission();
    _restoreSavedState();
  }


  Future<void> _restoreSavedState() async {
    try {
      // Use tab-specific state
      final tabId = currentTabId;
      final savedZoom = await AppStateService.getTabZoomLevel(tabId);
      final savedDevice = await AppStateService.getTabDeviceType(tabId);
      final savedUrl = await AppStateService.getTabUrl(tabId);
      final savedFullscreen = await AppStateService.getTabFullScreenState(tabId);

      if (!mounted) return;
      setState(() {
        zoomLevel = savedZoom;
        currentDeviceType = savedDevice;
        isFullScreen = savedFullscreen;
        _savedUrlToLoad = (savedUrl != null && savedUrl.isNotEmpty) ? savedUrl : null;
        if (_savedUrlToLoad != null) {
          _textController.text = _savedUrlToLoad!;
        }
      });
      debugPrint("♻️ Restored tab $tabId state → device: ${savedDevice.name}, zoom: ${savedZoom.toStringAsFixed(2)}x, fullscreen: $savedFullscreen, url: ${_savedUrlToLoad ?? '(none)'}");
    } catch (e) {
      debugPrint('Failed to restore saved state for tab $currentTabId: $e');
    }
  }

  void _switchDeviceView(DeviceType deviceType) {
    setState(() {
      currentDeviceType = deviceType;
    });

    // Save device type for current tab
    AppStateService.saveTabState(currentTabId, deviceType: deviceType);

    // Apply device-specific settings using WebView controller
    switch (deviceType) {
      case DeviceType.mobile:
        _applyMobileSettings();
        break;
      case DeviceType.desktop:
        _applyDesktopSettings();
        break;
    }
    
    debugPrint("🔄 Tab $currentTabId device switched to: ${deviceType.name}");
  }

  void _applyMobileSettings() {
  webViewController?.setSettings(settings: InAppWebViewSettings(
    userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1",
  ));
  
  webViewController?.evaluateJavascript(
    source: """
      var viewport = document.querySelector('meta[name=viewport]');
      if (viewport) {
        viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, user-scalable=yes');
      } else {
        var meta = document.createElement('meta');
        meta.name = 'viewport';
        meta.content = 'width=400, initial-scale=${zoomLevel}, user-scalable=yes';
        document.getElementsByTagName('head')[0].appendChild(meta);
      }
      
      // Remove fixed width constraints for responsive zoom
      document.body.style.maxWidth = '';
      document.body.style.margin = '';
      document.body.style.width = '';
      
      document.body.style.zoom = '1.0';
    """,
  );
  debugPrint("📱 Applied Mobile settings with zoom: ${zoomLevel}x");
}


  /// Apply desktop device settings
  void _applyDesktopSettings() {
  webViewController?.setSettings(settings: InAppWebViewSettings(
    userAgent: "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
  ));
  
  webViewController?.evaluateJavascript(
    source: """
      var viewport = document.querySelector('meta[name=viewport]');
      if (viewport) {
        viewport.setAttribute('content', 'width=1024, initial-scale=${zoomLevel}, user-scalable=yes');

      } else {
        var meta = document.createElement('meta');
        meta.name = 'viewport';
        meta.content = 'width=device-width, initial-scale=${zoomLevel}, user-scalable=yes';
        document.getElementsByTagName('head')[0].appendChild(meta);
      }
      
      // Remove fixed width constraints for responsive zoom
      document.body.style.maxWidth = 'none';
      document.body.style.margin = 'unset';
      document.body.style.width = 'auto';
      
      // Apply zoom for desktop mode
      
    """,
  );
  debugPrint("🖥️ Applied Desktop settings with zoom: ${zoomLevel}x");
}

  // Gợi ý tìm kiếm
  Future<List<String>> fetchGoogleSuggestions(String query) async {
    try {
      final url = Uri.parse(
        'https://suggestqueries.google.com/complete/search?client=firefox&q=$query',
      );
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return List<String>.from(data[1]);
      }
    } catch (_) {}
    return [];
  }

  // Navigate theo input
  void _goToUrl() {
    String input = _textController.text.trim();
    _navigateToUrl(input);
  }

  /// Navigate to specific URL (can be called from outside)
  void _navigateToUrl(String input) {
    String finalUrl;

    if (input.startsWith('http://') || input.startsWith('https://')) {
      finalUrl = input;
    } else if (RegExp(r'^[a-zA-Z0-9\-\.]+\.[a-z]{2,}$').hasMatch(input)) {
      finalUrl = 'https://$input';
    } else {
      finalUrl = 'https://www.google.com/search?q=$input';
    }


    // Update text controller to show the URL
    _textController.text = input;


    webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(finalUrl)));

    AppStateService.saveTabState(currentTabId, url: finalUrl);
    setState(() {
      isTyping = false;
      searchSuggestions = [];
      isSearchFocused = false;
    });
    FocusScope.of(context).unfocus();

    debugPrint("🔗 Navigating to: $finalUrl");
  }

  /// Public method to navigate to URL from external sources (like history)
  void navigateToUrl(String url) {
    _navigateToUrl(url);
  }

  /// Zoom page
  void _zoomWeb() {
    final zoom = zoomLevel.toStringAsFixed(2);
    debugPrint("🔍 Tab $currentTabId zoom level changed: ${zoom}x (${(zoomLevel * 100).toInt()}%)");
    webViewController?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoom'",
    );
    // Persist zoom level for current tab
    AppStateService.saveTabState(currentTabId, zoomLevel: zoomLevel);
  }

  /// Hiện popup xác nhận tải ảnh (giữ nguyên logic)
  void _showImageDownloadDialog(String imageSrc) {
    showDialog(
      context: context,
      builder: (_) {
        Widget imagePreview;

        if (imageSrc.startsWith("data:image")) {
          final base64Data = imageSrc.split(",").last;
          final bytes = base64Decode(base64Data);
          imagePreview = Image.memory(bytes, fit: BoxFit.cover);
        } else {
          imagePreview = Image.network(imageSrc, fit: BoxFit.cover);
        }

        return AlertDialog(
          title: const Text("Ảnh được chọn"),
          content: SizedBox(width: 200, height: 200, child: imagePreview),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Hủy"),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await _downloadImage(imageSrc);
              },
              child: const Text("Tải xuống"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _copyImageUrl(imageSrc);
              },
              child: const Text("Copy URL"),
            ),
          ],
        );
      },
    );
  }

  Future<bool> requestStoragePermission() async {
  if (Platform.isAndroid) {
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdkInt = androidInfo.version.sdkInt;

    if (sdkInt <= 29) {
      // Android 10 trở xuống
      final status = await Permission.storage.request();
      return status.isGranted;
    } else if (sdkInt >= 30) {
      // Android 11 trở lên
      if (await Permission.manageExternalStorage.isGranted) {
        return true;
      } else {
        // Chuyển hướng đến trang cài đặt
        final status = await Permission.manageExternalStorage.request();
        if (status.isGranted) {
          return true;
        } else {
          // Nếu vẫn chưa cấp, mở trang settings
          await openAppSettings();
          return false;
        }
      }
    }
  }
  return true;
}

  /// Download image (sử dụng Permission phù hợp theo platform)
  /// Enhanced image download with content type detection and auto extension
  Future<void> _downloadImage(String imageUrl) async {
    try {
      // Request storage permission
      PermissionStatus status;
      if (Platform.isIOS) {
        status = await Permission.photos.status;
        if (status.isDenied) {
          status = await Permission.photos.request();
        }
      } else {
        // Android / others
        status = await Permission.photos.status;
        if (status.isDenied) {
          status = await Permission.photos.request();
        }
      }

      if (!status.isGranted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('❌ Quyền lưu trữ bị từ chối')),
          );
        }
        return;
      }

      debugPrint("📥 Starting enhanced image download: $imageUrl");

      // Generate smart filename with extension detection
      String fileName = await _generateImageFileName(imageUrl);
      
      debugPrint("📁 Generated filename: $fileName");

      final result = await BrowserDownloadIntegration.handleDownloadWithContext(
        context,
        imageUrl,
        fileName,
      );

      if (!mounted) return;

      if (result) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Đang tải $fileName...'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Không thể tải ảnh'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      debugPrint('❌ Enhanced download error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Lỗi tải ảnh: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Generate smart filename for images with auto extension detection
  Future<String> _generateImageFileName(String imageUrl) async {
    try {
      final uri = Uri.parse(imageUrl);
      String baseName;
      String extension = '';

      // Try to get filename from URL path
      if (uri.pathSegments.isNotEmpty) {
        final lastSegment = uri.pathSegments.last;
        if (lastSegment.contains('.')) {
          // URL already has extension
          baseName = lastSegment;
          extension = lastSegment.substring(lastSegment.lastIndexOf('.'));
        } else {
          baseName = lastSegment;
        }
      } else {
        baseName = 'image_${DateTime.now().millisecondsSinceEpoch}';
      }

      // If no extension found, try to detect from Content-Type
      if (extension.isEmpty) {
        try {
          final dio = Dio();
          final response = await dio.head(
            imageUrl,
            options: Options(
              followRedirects: true,
              validateStatus: (status) => status != null && status < 400,
              headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
              },
            ),
          ).timeout(const Duration(seconds: 5));

          final contentType = response.headers.value('content-type')?.toLowerCase();
          debugPrint("🔍 Content-Type detected: $contentType");

          if (contentType != null) {
            extension = _getExtensionFromContentType(contentType);
            debugPrint("📝 Extension from Content-Type: $extension");
          }
        } catch (e) {
          debugPrint("⚠️ Could not get Content-Type: $e");
        }
      }

      // Fallback to .jpg if still no extension
      if (extension.isEmpty) {
        extension = '.jpg';
        debugPrint("🔄 Using fallback extension: $extension");
      }

      // Clean basename (remove special characters)
      baseName = baseName.replaceAll(RegExp(r'[^\w\-_\.]'), '_');
      
      // Ensure extension starts with dot
      if (!extension.startsWith('.')) {
        extension = '.$extension';
      }

      // If basename already has extension, don't duplicate
      if (baseName.endsWith(extension)) {
        return baseName;
      }

      return '$baseName$extension';
    } catch (e) {
      debugPrint("❌ Error generating filename: $e");
      return 'image_${DateTime.now().millisecondsSinceEpoch}.jpg';
    }
  }

  /// Get file extension from Content-Type header
  String _getExtensionFromContentType(String contentType) {
    // Remove charset and other parameters
    final mimeType = contentType.split(';').first.trim();
    
    switch (mimeType) {
      case 'image/jpeg':
      case 'image/jpg':
        return '.jpg';
      case 'image/png':
        return '.png';
      case 'image/gif':
        return '.gif';
      case 'image/webp':
        return '.webp';
      case 'image/bmp':
        return '.bmp';
      case 'image/svg+xml':
        return '.svg';
      case 'image/tiff':
        return '.tiff';
      case 'image/x-icon':
      case 'image/vnd.microsoft.icon':
        return '.ico';
      case 'image/heic':
        return '.heic';
      case 'image/heif':
        return '.heif';
      case 'image/avif':
        return '.avif';
      default:
        debugPrint("⚠️ Unknown image MIME type: $mimeType");
        return '.jpg'; // Safe fallback
    }
  }

  void _copyImageUrl(String imageUrl) {
    // Bạn có thể copy vào clipboard ở đây nếu muốn (thêm package nếu cần)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đã copy URL ảnh')),
    );
  }

  /// Log content-type / content-disposition để lấy filename
  Future<void> _logContentType(String url) async {
    try {
      final dio = Dio();
      try {
        final response = await dio.head(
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

        final contentType = response.headers.value('content-type');
        final disposition = response.headers.value('content-disposition');

        debugPrint("👉 Content-Type: $contentType");
        debugPrint("👉 Content-Disposition: $disposition");

        if (disposition != null) {
          // parse filename (standard + RFC5987)
          final filenameRegex = RegExp(r'filename="?([^"]+)"?');
          final match = filenameRegex.firstMatch(disposition);
          if (match != null && match.group(1) != null) {
            String filename = match.group(1)!;
            if (filename.startsWith('"') && filename.endsWith('"')) {
              filename = filename.substring(1, filename.length - 1);
            }
            debugPrint("👉 Filename from Content-Disposition: $filename");
          }

          final filenameStarRegex =
              RegExp(r"filename\*=([^']+)'([^']*)'([^;]+)");
          final matchStar = filenameStarRegex.firstMatch(disposition);
          if (matchStar != null && matchStar.group(3) != null) {
            final encodedValue = matchStar.group(3)!;
            try {
              final decoded = Uri.decodeComponent(encodedValue);
              debugPrint("👉 Decoded extended filename: $decoded");
            } catch (e) {
              debugPrint("❌ Error decoding extended filename: $e");
            }
          }
        }

        debugPrint("👉 All response headers:");
        response.headers.forEach((name, values) {
          debugPrint("    $name: $values");
        });
      } catch (headError) {
        debugPrint("❌ HEAD request failed: $headError");
        // fallback to GET range
        try {
          final getResponse = await dio.get(
            url,
            options: Options(
              responseType: ResponseType.stream,
              followRedirects: true,
              validateStatus: (status) => status! < 400,
              headers: {
                'Range': 'bytes=0-1',
              },
            ),
          );
          // cancel stream if available
          try {
            getResponse.data?.stream.listen(null).cancel();
          } catch (_) {}
          debugPrint(
              "👉 Content-Type (GET): ${getResponse.headers.value('content-type')}");
          debugPrint(
              "👉 Content-Disposition (GET): ${getResponse.headers.value('content-disposition')}");
        } catch (getError) {
          debugPrint("❌ GET request also failed: $getError");
        }
      }
    } catch (e) {
      debugPrint("❌ Error getting Content-Type: $e");
    }
  }

  // Build toolbar duy nhất (loại bỏ duplication)
  Widget _buildToolbar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: const Icon(Icons.home),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
            final homepageCubit = context.read<HomepageCubit>();
            await homepageCubit.loadHomepage();
            // đọc state hiện tại (tránh stream.listen ở onPressed)
            final state = homepageCubit.state;
            state.maybeWhen(
              loaded: (url) {
                webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
                setState(() {
                  _textController.text = url;
                });
              },
              orElse: () {},
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.bookmarks),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
            final title = await webViewController?.getTitle();
            final url = (await webViewController?.getUrl())?.toString();
            if (title != null && url != null) {
              Navigator.pushNamed(
                context,
                '/bookmarks',
                arguments: {'title': title, 'url': url},
              );
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.replay),
          color: CupertinoColors.activeBlue,
          onPressed: () => webViewController?.reload(),
        ),
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
            if (await webViewController?.canGoBack() ?? false) {
              webViewController?.goBack();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
            if (await webViewController?.canGoForward() ?? false) {
              webViewController?.goForward();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.more_horiz),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
            final title = await webViewController?.getTitle();
            final url = (await webViewController?.getUrl())?.toString();
            // showOptions(context, title, url);
            showOptions(
              context, 
              title, 
              url,
              currentDeviceType,  // Pass current device type
              _switchDeviceView,
              webViewController,
              onUrlSelected: (selectedUrl) {
                // Handle URL selected from history
                navigateToUrl(selectedUrl);
              },
            );
          },
        ),
        IconButton(
          icon: const Icon(Icons.settings),
          color: CupertinoColors.activeBlue,
          onPressed: () => showOptionSetting(context),
        ),
        IconButton(
          icon: const Icon(Icons.grid_view),
          color: CupertinoColors.activeBlue,
          onPressed: () async {
                                        final title =
                                            await webViewController?.getTitle();
                                        final url =
                                            (await webViewController?.getUrl())
                                                ?.toString();
                                        final screenshot =
                                            await webViewController
                                                    ?.takeScreenshot()
                                                as Uint8List;
                                        if (!mounted) return;
                                        final int id = tabId ?? 1;

                                        context.read<TabCubit>().addOrUpdateTab(
                                          id, // id hiện tại (ví dụ: 1)
                                          thumbnail: screenshot ?? Uint8List(0),
                                          url: url ?? "",
                                          title: title ?? "",
                                        );

                                        // mở màn hình tab
                                        Navigator.pushNamed(context, '/tab');
                                      },
        ),
        IconButton(
          icon: const Icon(Icons.download),
          color: CupertinoColors.activeBlue,
          onPressed: () {
            Navigator.pushNamed(context, '/downloads');
          },
        ),
      ]
          .map(
            (iconBtn) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: SizedBox(width: 35, height: 40, child: iconBtn),
            ),
          )
          .toList(),
    );
  }

  // Cập nhật vị trí top của suggestion overlay (sau mỗi lần text thay đổi)
  void _updateSuggestionsPosition() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final box = _searchBarKey.currentContext?.findRenderObject() as RenderBox?;
        if (box != null) {
          final offset = box.localToGlobal(Offset.zero);
          setState(() {
            _suggestionsTop = offset.dy + box.size.height + 8; // 8 px margin
          });
        }
      } catch (_) {}
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(242, 241, 247, 1),
      body: SafeArea(
        child: Column(
          children: [

            /// Thanh tìm kiếm + toolbar
            if (!isFullScreen)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Column(
                  children: [
                    // Search bar (gắn key để đo vị trí)
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            key: _searchBarKey,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Color.fromRGBO(230, 229, 233, 1),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 6),
                                Expanded(
                                  child: TextField( 
                                    controller: _textController,
                                    textAlignVertical: TextAlignVertical.center,
                                    textAlign: TextAlign.center,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                      hintText: 'Nhập URL hoặc từ khóa...',
                                    ),
                                    onTap: () {
                                      setState(() {
                                        isSearchFocused = true;
                                      });
                                    },
                                    onChanged: (value) async {
                                      if (value.isNotEmpty) {
                                        final suggestions = await fetchGoogleSuggestions(value);
                                        setState(() {
                                          searchSuggestions = suggestions;
                                          isTyping = true;
                                        });
                                        _updateSuggestionsPosition();
                                      } else {
                                        setState(() {
                                          searchSuggestions = [];
                                          isTyping = false;
                                        });
                                      }
                                    },
                                    onSubmitted: (_) => _goToUrl(),
                                  ),
                                  
                                ),
                                if (isSearchFocused)
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _textController.clear();
                                          searchSuggestions = [];
                                          isTyping = false;
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        child: const Icon(
                                          Icons.close,
                                          size: 18,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ),
                              ],
                            ),
                          ),
                        ),
                        // Animated Cancel button with slide effect
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          width: isSearchFocused ? 80 : 0,
                          constraints: BoxConstraints(
                            minHeight: 0,
                            maxHeight: 48,
                          ),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: isSearchFocused ? 1.0 : 0.0,
                            child: Container(
                              margin: const EdgeInsets.only(left: 8),
                              alignment: Alignment.center,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isSearchFocused = false;
                                    isTyping = false;
                                    searchSuggestions = [];
                                  });
                                  // Remove focus from TextField
                                  FocusScope.of(context).unfocus();
                                },
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(
                                    color: CupertinoColors.activeBlue,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  overflow: TextOverflow.clip,
                                  maxLines: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    
                    _buildToolbar(),
                  ],
                ),
              ),
            /// WebView + overlay (Stack)
            Expanded(
              child: Stack(
                children: [
                  InAppWebView(
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      supportZoom: true,
                      disableContextMenu: true,
                      useShouldOverrideUrlLoading: true,
                      useOnDownloadStart: true,
                      javaScriptCanOpenWindowsAutomatically: true,
                      supportMultipleWindows: true,
                    ),

                    onWebViewCreated: (controller) async {
                      webViewController = controller;
                      await BrowserDownloadIntegration.setupDownloadHandling(controller);
                      // Apply UA based on restored device before any load
                      await controller.setSettings(
                        settings: InAppWebViewSettings(
                          userAgent: currentDeviceType == DeviceType.mobile
                              ? "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1"
                              : "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36",
                        ),
                      );
                      // If we have a saved URL, load it (overrides initial)
                      if (_savedUrlToLoad != null && _savedUrlToLoad!.isNotEmpty) {
                        await controller.loadUrl(
                          urlRequest: URLRequest(url: WebUri(_savedUrlToLoad!)),
                        );
                      } else {
                        // Fallback to initial widget URL
                        await controller.loadUrl(
                          urlRequest: URLRequest(url: WebUri(widget.url)),
                        );
                      }
                    },
                    onLoadStop: (controller, url) async {
                      final title = await controller.getTitle();
                      final urlString = url.toString();

                      setState(() {
                        _textController.text = urlString;
                        progress = 100;
                        currentTitle = title ?? '';
                        currentUrl = urlString;
                      });

                      // Persist current URL after navigation completes
                      await AppStateService.saveTabState(currentTabId, url: urlString);

                      if (title != null && title.isNotEmpty) {
                        final historyCubit = context.read<HistoryCubit>();
                        final currentState = historyCubit.state;

                        currentState.maybeWhen(
                          loaded: (items, enabled) {
                            if (enabled) {
                              historyCubit.add(
                                HistoryEntity(
                                  title: title,
                                  url: urlString,
                                  timestamp: DateTime.now(),
                                ),
                              );
                            }
                          },
                          orElse: () {},
                        );
                      }

                      // keep zoom consistent
                      _zoomWeb();

                      // Re-apply device-specific settings on each load to ensure correct viewport/UA tweaks
                      switch (currentDeviceType) {
                        case DeviceType.mobile:
                          _applyMobileSettings();
                          break;
                        case DeviceType.desktop:
                          _applyDesktopSettings();
                          break;
                      }
                    },
                    onProgressChanged: (controller, p) {
                      setState(() => progress = p);
                    },

                    // Handle links that request a new window (target=_blank, window.open)
                    onCreateWindow: (controller, createWindowRequest) async {
                      try {
                        final uri = createWindowRequest.request.url;
                        if (uri != null) {
                          final url = uri.toString();
                          // Prefer download interception if it's a file
                          if (DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
                            String? fileName;
                            try {
                              fileName = await DownloadDependencyInjection.webViewInterceptor.getFilenameFromContentDisposition(url);
                            } catch (_) {}
                            fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                            fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
                            await BrowserDownloadIntegration.handleDownloadWithContext(
                              context,
                              url,
                              fileName,
                            );
                          } else {
                            // Otherwise, open in the same webview
                            await controller.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
                          }
                        }
                        return true;
                      } catch (e) {
                        debugPrint('onCreateWindow error: $e');
                        return false;
                      }
                    },

                    // Native download start hook
                    onDownloadStartRequest: (controller, request) async {
                      try {
                        final url = request.url.toString();
                        String? fileName = request.suggestedFilename;
                        fileName ??= await DownloadDependencyInjection.webViewInterceptor.getFilenameFromContentDisposition(url);
                        fileName ??= DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                        fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";
                        await BrowserDownloadIntegration.handleDownloadWithContext(
                          context,
                          url,
                          fileName,
                        );
                      } catch (e) {
                        debugPrint('onDownloadStartRequest error: $e');
                      }
                    },

                    

                    contextMenu: ContextMenu(
                      settings: ContextMenuSettings(
                        hideDefaultSystemContextMenuItems: true,
                      ),
                      onCreateContextMenu: (hitTestResult) async {
                        if (hitTestResult.type == InAppWebViewHitTestResultType.IMAGE_TYPE ||
                            hitTestResult.type == InAppWebViewHitTestResultType.SRC_IMAGE_ANCHOR_TYPE) {
                          final src = hitTestResult.extra ?? "";
                          _showImageDownloadDialog(src);
                        }
                      },
                    ),
                  ),

                  // progress bar
                  if (progress < 100) LinearProgressIndicator(value: progress / 100),

                  // zoom slider bottom
                  if (!isFullScreen)
                    Positioned(
                      left: 1,
                      right: 1,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(242, 241, 247, 1),
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.zoom_out,color: CupertinoColors.activeBlue),
                              onPressed: () {
                                final newZoom = (zoomLevel - 0.05).clamp(0.5, 1.0);
                                debugPrint("🔍 Zoom out: ${zoomLevel.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
                                setState(() => zoomLevel = newZoom);
                                _zoomWeb();
                              },
                            ),
                            Expanded(
                              child: Slider(
                                activeColor: CupertinoColors.activeBlue,
                                inactiveColor: CupertinoColors.activeBlue,
                                thumbColor: CupertinoColors.white,
                                value: zoomLevel,
                                min: 0.50,
                                max: 1.0,
                                onChanged: (val) {
                                  debugPrint("🎚️ Zoom slider moved from ${zoomLevel.toStringAsFixed(2)}x to ${val.toStringAsFixed(2)}x");
                                  setState(() => zoomLevel = val);
                                  _zoomWeb();
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.zoom_in,color: CupertinoColors.activeBlue,),
                              onPressed: () {
                                final newZoom = (zoomLevel + 0.05).clamp(0.5, 1.0);
                                debugPrint("🔍 Zoom in: ${zoomLevel.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
                                setState(() => zoomLevel = newZoom);
                                _zoomWeb();
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                  // fullscreen toggle
                  Positioned(
                    right: 10,
                    bottom: 100,
                    child: FloatingActionButton(
                      backgroundColor: Color.fromRGBO(242, 241, 247, 1),
                      shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(100), 
      side: const BorderSide(color: Colors.black, width: 0.5), 
    ),
                      elevation: 0,

                      onPressed: () async {
                        setState(() => isFullScreen = !isFullScreen);
                        await AppStateService.saveFullScreenState(isFullScreen);
                      },
                      child: Icon(isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen, color: CupertinoColors.activeBlue,),
                    ),
                  ),

                  // overlay để bắt tap ngoài khi hiển thị suggestion
                  if (isTyping && searchSuggestions.isNotEmpty || isSearchFocused)
                    Positioned.fill(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            isTyping = false;
                            searchSuggestions = [];
                          });
                        },
                        behavior: HitTestBehavior.opaque,
                        child: Container(color: Colors.transparent),
                      ),
                    ),

                  // suggestions dropdown (nằm trên webview, vị trí dựa trên search bar)
                  if (isTyping && searchSuggestions.isNotEmpty)
                    Positioned(
                      top: _suggestionsTop,
                      left: 12,
                      right: 12,
                      child: Material(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(8),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 250),
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: searchSuggestions.length,
                            separatorBuilder: (_, __) => const Divider(height: 1),
                            itemBuilder: (context, index) {
                              final s = searchSuggestions[index];
                              return ListTile(
                                dense: true,
                                title: Text(s, maxLines: 1, overflow: TextOverflow.ellipsis),
                                onTap: () {
                                  _textController.text = s;
                                  setState(() {
                                    isSearchFocused = false;
                                    isTyping = false;
                                    searchSuggestions = [];
                                  });
                                  _goToUrl();
                                },
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
