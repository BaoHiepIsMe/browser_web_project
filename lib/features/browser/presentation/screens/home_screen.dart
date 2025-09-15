import 'dart:convert';
import 'dart:io' show Platform;
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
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

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  DeviceType currentDeviceType = DeviceType.mobile;
  InAppWebViewController? webViewController;
  final TextEditingController _textController = TextEditingController();

  

  // Đoạn dùng để đo vị trí search bar cho overlay suggestions
  final GlobalKey _searchBarKey = GlobalKey();
  double _suggestionsTop = 0;

  double zoomLevel = 1.0;
  bool isFullScreen = false;
  int progress = 0;
  bool _isStateLoaded = false;

  List<String> searchSuggestions = [];
  bool isTyping = false;

  String currentTitle = '';
  String currentUrl = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadSavedState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _saveCurrentState();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _saveCurrentState();
        break;
      case AppLifecycleState.resumed:
        // Optionally reload state when app resumes
        break;
      default:
        break;
    }
  }

  Future<void> _loadSavedState() async {
    try {
      final savedZoom = await AppStateService.getZoomLevel();
      final savedDeviceType = await AppStateService.getDeviceType();
      final savedFullScreen = await AppStateService.getFullScreenState();
      final savedUrl = await AppStateService.getCurrentUrl();

      setState(() {
        zoomLevel = savedZoom;
        currentDeviceType = savedDeviceType;
        isFullScreen = savedFullScreen;
        _isStateLoaded = true;
        
        // Use saved URL if available, otherwise use the provided URL
        if (savedUrl != null && savedUrl.isNotEmpty) {
          _textController.text = savedUrl;
        } else {
          _textController.text = widget.url;
        }
      });

      debugPrint("📱 State loaded - Zoom: ${zoomLevel}x, Device: ${currentDeviceType.name}, FullScreen: $isFullScreen");
    } catch (e) {
      debugPrint("❌ Error loading saved state: $e");
      // Fallback to defaults
      setState(() {
        _textController.text = widget.url;
        _isStateLoaded = true;
      });
    }
  }

  Future<void> _saveCurrentState() async {
    try {
      await AppStateService.saveZoomLevel(zoomLevel);
      await AppStateService.saveDeviceType(currentDeviceType);
      await AppStateService.saveFullScreenState(isFullScreen);
      
      // Save current URL from WebView if available
      final currentWebUrl = await webViewController?.getUrl();
      if (currentWebUrl != null) {
        await AppStateService.saveCurrentUrl(currentWebUrl.toString());
      } else {
        await AppStateService.saveCurrentUrl(_textController.text);
      }
      
      debugPrint("💾 State saved - Zoom: ${zoomLevel}x, Device: ${currentDeviceType.name}, FullScreen: $isFullScreen");
    } catch (e) {
      debugPrint("❌ Error saving state: $e");
    }
  }

  void _switchDeviceView(DeviceType deviceType) {
    setState(() {
      currentDeviceType = deviceType;
    });

    // Save device type immediately when changed
    AppStateService.saveDeviceType(deviceType);

    // Apply device-specific settings using WebView controller
    switch (deviceType) {
      case DeviceType.mobile:
        _applyMobileSettings();
        break;
      case DeviceType.desktop:
        _applyDesktopSettings();
        break;
    }
    
    debugPrint("🔄 Device switched to: ${deviceType.name}");
  }

  void _applyMobileSettings() {
  webViewController?.setSettings(settings: InAppWebViewSettings(
    userAgent: "Mozilla/5.0 (iPhone; CPU iPhone OS 14_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/14.1.2 Mobile/15E148 Safari/604.1",
  ));
  
  webViewController?.evaluateJavascript(
    source: """
      var viewport = document.querySelector('meta[name=viewport]');
      if (viewport) {
        viewport.setAttribute('content', 'width=400, initial-scale=${zoomLevel}, user-scalable=yes');
      } else {
        var meta = document.createElement('meta');
        meta.name = 'viewport';
        meta.content = 'width=400, initial-scale=${zoomLevel}, user-scalable=yes';
        document.getElementsByTagName('head')[0].appendChild(meta);
      }
      
      // Remove fixed width constraints for responsive zoom
      document.body.style.maxWidth = 'none';
      document.body.style.margin = 'unset';
      document.body.style.width = 'auto';
      
      // Apply zoom to viewport instead of body
      document.body.style.zoom = '${zoomLevel.toStringAsFixed(2)}';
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
        viewport.setAttribute('content', 'width=device-width, initial-scale=${zoomLevel}, user-scalable=yes');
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
    String finalUrl;

    if (input.startsWith('http://') || input.startsWith('https://')) {
      finalUrl = input;
    } else if (RegExp(r'^[a-zA-Z0-9\-\.]+\.[a-z]{2,}$').hasMatch(input)) {
      finalUrl = 'https://$input';
    } else {
      finalUrl = 'https://www.google.com/search?q=$input';
    }

    webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(finalUrl)));
    setState(() {
      isTyping = false;
      searchSuggestions = [];
    });
  }

  /// Zoom page
  void _zoomWeb() {
    final zoom = zoomLevel.toStringAsFixed(2);
    debugPrint("🔍 Zoom level changed: ${zoom}x (${(zoomLevel * 100).toInt()}%)");
    webViewController?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoom'",
    );

    AppStateService.saveZoomLevel(zoomLevel);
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

  /// Download image (sử dụng Permission phù hợp theo platform)
  Future<void> _downloadImage(String imageUrl) async {
    try {
      PermissionStatus status;
      if (Platform.isIOS) {
        status = await Permission.photos.status;
        if (status.isDenied) {
          status = await Permission.photos.request();
        }
      } else {
        // Android / others
        status = await Permission.storage.status;
        if (status.isDenied) {
          status = await Permission.storage.request();
        }
      }

      if (status.isGranted) {
        final uri = Uri.parse(imageUrl);
        String fileName = uri.pathSegments.isNotEmpty
            ? uri.pathSegments.last
            : 'image_${DateTime.now().millisecondsSinceEpoch}.png';

        final result = await BrowserDownloadIntegration.handleDownloadWithContext(
          context,
          imageUrl,
          fileName,
        );

        if (result) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Đang tải $fileName...')),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Quyền lưu trữ bị từ chối')),
        );
      }
    } catch (e) {
      debugPrint('Download error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tải ảnh thất bại')),
      );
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
          onPressed: () => webViewController?.reload(),
        ),
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () async {
            if (await webViewController?.canGoBack() ?? false) {
              webViewController?.goBack();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios),
          onPressed: () async {
            if (await webViewController?.canGoForward() ?? false) {
              webViewController?.goForward();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.more_horiz),
          onPressed: () async {
            final title = await webViewController?.getTitle();
            final url = (await webViewController?.getUrl())?.toString();
            showOptions(context, title, url,currentDeviceType,  // Pass current device type
      _switchDeviceView,webViewController);
          },
        ),
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () => showOptionSetting(context),
        ),
        IconButton(
          icon: const Icon(Icons.grid_view),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.download),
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
    // Show loading until state is loaded
    if (!_isStateLoaded) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Đang tải trạng thái...'),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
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
                    Container(
                      key: _searchBarKey,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey[200],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.lock, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextField( 
                              controller: _textController,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                                hintText: 'Nhập URL hoặc từ khóa...',
                              ),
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
                          IconButton(
                            icon: const Icon(Icons.arrow_forward_ios, size: 18),
                            onPressed: _goToUrl,
                          ),
                        ],
                      ),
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
                    initialUrlRequest: URLRequest(url: WebUri(_textController.text)),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      supportZoom: true,
                      disableContextMenu: true,
                    ),
                    onWebViewCreated: (controller) async {
                      webViewController = controller;
                      await BrowserDownloadIntegration.setupDownloadHandling(controller);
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

                      switch (currentDeviceType) {
                        case DeviceType.mobile:
                          _applyMobileSettings();
                          break;
                        case DeviceType.desktop:
                          _applyDesktopSettings();
                          break;
                      }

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

                      AppStateService.saveCurrentUrl(urlString);
                    },
                    onProgressChanged: (controller, p) {
                      setState(() => progress = p);
                    },

                    shouldOverrideUrlLoading: (controller, navigationAction) async {
                      final url = navigationAction.request.url?.toString() ?? '';
                      try {
                        if (DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
                          // Log headers for debug and try to determine filename
                          await _logContentType(url);

                          String? fileName;
                          try {
                            fileName = await DownloadDependencyInjection.webViewInterceptor
                                .getFilenameFromContentDisposition(url);
                          } catch (e) {
                            debugPrint("getFilenameFromContentDisposition error: $e");
                          }

                          if (fileName == null) {
                            try {
                              fileName = DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                            } catch (_) {
                              fileName = null;
                            }
                          }

                          fileName ??= "download_${DateTime.now().millisecondsSinceEpoch}";

                          await BrowserDownloadIntegration.handleDownloadWithContext(
                            context,
                            url,
                            fileName,
                          );

                          return NavigationActionPolicy.CANCEL;
                        }
                      } catch (e) {
                        debugPrint('Error intercepting download: $e');
                      }
                      return NavigationActionPolicy.ALLOW;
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
                          color: Colors.white.withOpacity(0.95),
                          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.zoom_out),
                              onPressed: () {
                                final newZoom = (zoomLevel - 0.05).clamp(0.5, 1.0);
                                debugPrint("🔍 Zoom out: ${zoomLevel.toStringAsFixed(2)}x → ${newZoom.toStringAsFixed(2)}x");
                                setState(() => zoomLevel = newZoom);
                                _zoomWeb();
                              },
                            ),
                            Expanded(
                              child: Slider(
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
                              icon: const Icon(Icons.zoom_in),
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
                      backgroundColor: Colors.white.withOpacity(0.9),
                      shape: const CircleBorder(),
                      onPressed: () {
                        setState(() {
                          isFullScreen = !isFullScreen;
                        });
                        // Save fullscreen state immediately
                        AppStateService.saveFullScreenState(isFullScreen);
                      },
                      child: Icon(isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen, color: Colors.black87),
                    ),
                  ),

                  // overlay để bắt tap ngoài khi hiển thị suggestion
                  if (isTyping && searchSuggestions.isNotEmpty)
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
