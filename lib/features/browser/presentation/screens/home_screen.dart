import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:http/http.dart' as http;
import 'package:browser_web_project/features/browser/presentation/widgets/acction_select.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/action_setting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';
import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/download/di/download_dependency_injection.dart';
import 'package:browser_web_project/features/download/integration/browser_download_integration.dart';



class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  InAppWebViewController? webViewController;
  final TextEditingController _textController = TextEditingController();
  double zoomLevel = 1.0;
  bool isFullScreen = false;
  int progress = 0;

  List<String> searchSuggestions = [];
  bool isTyping = false;

  // Thêm 2 biến này để lưu tiêu đề và URL hiện tại
  String currentTitle = '';
  String currentUrl = '';

  @override
  void initState() {
    super.initState();
    _textController.text = widget.url;
    
    // Initialize download system
    // _initializeDownloadSystem();
  }

  Future<void> _initializeDownloadSystem() async {
    try {
      await DownloadDependencyInjection.initialize();
    } catch (e) {
      debugPrint('Failed to initialize download system: $e');
    }
  }

  Future<List<String>> fetchGoogleSuggestions(String query) async {
    final url = Uri.parse(
        'https://suggestqueries.google.com/complete/search?client=firefox&q=$query');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return List<String>.from(data[1]);
    } else {
      return [];
    }
  }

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

    webViewController?.loadUrl(
      urlRequest: URLRequest(url: WebUri(finalUrl)),
    );
    setState(() {
      isTyping = false;
      searchSuggestions = [];
    });
  }

  void _zoomWeb() {
    final zoom = zoomLevel.toStringAsFixed(2);
    webViewController?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoom'",
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            if (!isFullScreen)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                child: Column(
                  children: [
                    // Thanh tìm kiếm
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey[200],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.lock, size: 18, color: Colors.grey),
                              const SizedBox(width: 6),
                              Expanded(
                                child: TextField(
                                  controller: _textController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                  ),
                                  onChanged: (value) async {
                                    if (value.isNotEmpty) {
                                      final suggestions =
                                          await fetchGoogleSuggestions(value);
                                      setState(() {
                                        searchSuggestions = suggestions;
                                        isTyping = true;
                                      });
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
                          if (isTyping && searchSuggestions.isNotEmpty)
                            Container(
                              height: 150,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 4, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey),
                              ),
                              child: ListView.builder(
                                itemCount: searchSuggestions.length,
                                itemBuilder: (context, index) {
                                  final suggestion = searchSuggestions[index];
                                  return ListTile(
                                    title: Text(suggestion),
                                    onTap: () {
                                      _textController.text = suggestion;
                                      _goToUrl();
                                    },
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Thanh toolbar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.home),
                          onPressed: () {
                            const String homeUrl = 'https://www.google.com';
                            webViewController?.loadUrl(
                              urlRequest: URLRequest(url: WebUri(homeUrl)),
                            );
                            setState(() {
                              _textController.text = homeUrl;
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.bookmarks),
                          onPressed: () async {
                            final title = await webViewController?.getTitle();
                            final url =
                                (await webViewController?.getUrl())?.toString();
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
                            final url =
                                (await webViewController?.getUrl())?.toString();
                            showOptions(context, title, url);
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.settings),
                          onPressed: () {
                            showOptionSetting(context);
                          },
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              child: SizedBox(width: 40, height: 40, child: iconBtn),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),
              ),

            // WebView
            Expanded(
              child: Stack(
                children: [
                  InAppWebView(
                    initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      supportZoom: true,
                    ),
                    onWebViewCreated: (controller) async {
                      webViewController = controller;
                      
                      // Set up download handling
                      try {
                        await BrowserDownloadIntegration.setupDownloadHandling(controller);
                      } catch (e) {
                        debugPrint('Failed to setup download handling: $e');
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

                      // Thêm vào history nếu bật
                      if (title != null && title.isNotEmpty) {
                        final historyCubit = context.read<HistoryCubit>();
                        final currentState = historyCubit.state;

                        currentState.maybeWhen(
                          loaded: (items, enabled) {
                            if (enabled) {
                              historyCubit.add(HistoryEntity(
                                title: title,
                                url: urlString,
                                timestamp: DateTime.now(),
                              ));
                            }
                          },
                          orElse: () {},
                        );
                      }

                      _zoomWeb();
                    },
                    onProgressChanged: (controller, p) {
                      setState(() => progress = p);
                    },
                    
                    // Add download URL interception
                    shouldOverrideUrlLoading: (controller, navigationAction) async {
                      final url = navigationAction.request.url?.toString() ?? '';
                      
                      try {
                        // Check if URL should be intercepted for download
                        if (DownloadDependencyInjection.webViewInterceptor.shouldInterceptNavigation(url)) {
                          final fileName = DownloadDependencyInjection.webViewInterceptor.getSuggestedFileName(url);
                          
                          // Handle download request
                          await BrowserDownloadIntegration.handleDownloadWithContext(
                            context,
                            url,
                            fileName,
                          );
                          
                          // Prevent navigation to download URL
                          return NavigationActionPolicy.CANCEL;
                        }
                      } catch (e) {
                        debugPrint('Error handling download URL: $e');
                      }
                      
                      // Allow normal navigation
                      return NavigationActionPolicy.ALLOW;
                    },
                  ),

                  if (progress < 100)
                    LinearProgressIndicator(
                      value: progress / 100.0,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),

                  // Thanh zoom
                  if (!isFullScreen)
                    Positioned(
                      left: 1,
                      right: 1,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.zoom_out),
                            Expanded(
                              child: Slider(
                                value: zoomLevel,
                                min: 0.5,
                                max: 3.0,
                                activeColor: Colors.blue,
                                inactiveColor: Colors.blue,
                                onChanged: (val) {
                                  setState(() => zoomLevel = val);
                                  _zoomWeb();
                                },
                              ),
                            ),
                            const Icon(Icons.zoom_in),
                          ],
                        ),
                      ),
                    ),

                  // Nút full screen
                  Positioned(
                    right: 10,
                    bottom: 100,
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: FloatingActionButton(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        shape: const CircleBorder(),
                        onPressed: () =>
                            setState(() => isFullScreen = !isFullScreen),
                        child: Icon(
                          isFullScreen
                              ? Icons.fullscreen_exit
                              : Icons.fullscreen,
                          color: Colors.black87,
                          size: 30,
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

