import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';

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

  String currentTitle = '';
  String currentUrl = '';

  @override
  void initState() {
    super.initState();
    _textController.text = widget.url;
  }

  void _goToUrl() {
    String input = _textController.text.trim();
    String url = input.startsWith("http") ? input : "https://$input";
    webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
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
            // --- TOP TOOLBAR + URL
            if (!isFullScreen)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey[200],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.lock, size: 18, color: Colors.grey),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextField(
                              controller: _textController,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                isDense: true,
                              ),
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

                    // --- ICON TOOLBAR
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            [
                                  //Home
                                  IconButton(
                                    icon: const Icon(Icons.home),
                                    onPressed: () {
                                      const String homeUrl =
                                          'https://www.google.com'; // Trang chủ mặc định
                                      webViewController?.loadUrl(
                                        urlRequest: URLRequest(
                                          url: WebUri(homeUrl),
                                        ),
                                      );
                                      setState(() {
                                        _textController.text = homeUrl;
                                      });
                                    },
                                  ),
                                  // Bookmarks
                                  IconButton(
                                    icon: const Icon(Icons.bookmarks),
                                    onPressed: () async {
                                      final title =
                                          await webViewController?.getTitle();
                                      final url =
                                          (await webViewController?.getUrl())
                                              ?.toString();

                                      if (title != null && url != null) {
                                        Navigator.pushNamed(
                                          context,
                                          '/bookmarks',
                                          arguments: {
                                            'title': title,
                                            'url': url,
                                          },
                                        );
                                      }
                                    },
                                  ),

                                  IconButton(
                                    icon: const Icon(Icons.replay),
                                    onPressed:
                                        () => webViewController?.reload(),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.arrow_back_ios),
                                    onPressed: () async {
                                      if (await webViewController
                                              ?.canGoBack() ??
                                          false) {
                                        webViewController?.goBack();
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.arrow_forward_ios),
                                    onPressed: () async {
                                      if (await webViewController
                                              ?.canGoForward() ??
                                          false) {
                                        webViewController?.goForward();
                                      }
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.more_horiz),
                                    onPressed: () {
                                      showModalBottomSheet(
                                        context: context,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(
                                            top: Radius.circular(16),
                                          ),
                                        ),
                                        builder: (context) {
                                          return Padding(
                                            padding: const EdgeInsets.all(16.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ListTile(
                                                  title: Text('View History'),
                                                  onTap: () {},
                                                ),
                                                ListTile(
                                                  title: Text(
                                                    'Switch to Desktop Weebsite',
                                                  ),
                                                  onTap: () {},
                                                ),
                                                ListTile(
                                                  title: Text(
                                                    'Share this Page',
                                                  ),
                                                  onTap: () {},
                                                ),
                                                ListTile(
                                                  title: Text(
                                                    'Set as Home Page',
                                                  ),
                                                  onTap: () {},
                                                ),
                                                ListTile(
  title: const Text('Add to Bookmarks'),
  onTap: () async {
    final title = await webViewController?.getTitle();
    final url = (await webViewController?.getUrl())?.toString();

    if (title != null && url != null) {
      if (!mounted) return;
      context.read<BookmarkCubit>().add(
                                BookmarkEntity(title: title, url: url),
                              );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bookmarked: $title")),
      );
    }

    Navigator.pop(context); // đóng bottom sheet
  },
),

                                                ListTile(
                                                  title: Text('Open in Chrome'),
                                                  onTap: () {},
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.settings),
                                    onPressed: () {},
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.grid_view),
                                    onPressed: () {},
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.download),
                                    onPressed: () {},
                                  ),
                                ]
                                .map(
                                  (iconBtn) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    child: SizedBox(
                                      width: 48,
                                      height: 48,
                                      child: iconBtn,
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ],
                ),
              ),

            // --- WEBVIEW
            Expanded(
              child: Stack(
                children: [
                  InAppWebView(
                    initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      supportZoom: true,
                    ),
                    onWebViewCreated: (controller) {
                      webViewController = controller;
                    },
                    onLoadStop: (controller, url) {
                      setState(() {
                        _textController.text = url.toString();
                        progress = 100;
                      });
                      _zoomWeb();
                    },
                    onProgressChanged: (controller, p) {
                      setState(() => progress = p);
                    },
                  ),

                  if (progress < 100)
                    LinearProgressIndicator(
                      value: progress / 100.0,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),

                  // --- Zoom Bar
                  if (!isFullScreen)
                    Positioned(
                      left: 1,
                      right: 1,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          // borderRadius: BorderRadius.circular(20),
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

                                // divisions: 25,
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

                  // --- Full Screen Toggle
                  Positioned(
                    right: 10,
                    bottom: 100,
                    child: SizedBox(
                      width: 60, // Chiều rộng nút
                      height: 60, // Chiều cao nút
                      child: FloatingActionButton(
                        backgroundColor: Colors.white.withOpacity(0.9),
                        shape: const CircleBorder(),
                        onPressed:
                            () => setState(() => isFullScreen = !isFullScreen),
                        child: Icon(
                          isFullScreen
                              ? Icons.fullscreen_exit
                              : Icons.fullscreen,
                          color: Colors.black87,
                          size: 30, // Cỡ icon bên trong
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
