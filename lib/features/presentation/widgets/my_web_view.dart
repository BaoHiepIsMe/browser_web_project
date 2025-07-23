import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class MyWebView extends StatefulWidget {
  final String url;

  const MyWebView({super.key, required this.url});

  @override
  State<MyWebView> createState() => _MyWebViewState();
}

class _MyWebViewState extends State<MyWebView> {
  InAppWebViewController? webViewController;
  final TextEditingController _textEditingController = TextEditingController();
  late PullToRefreshController pullToRefreshController;
  double zoomLevel = 1.0;
  int loadingProgress = 0;
  bool isFullScreen = false;


  @override
  void initState() {
    super.initState();
    _textEditingController.text = widget.url;

    pullToRefreshController = PullToRefreshController(
      onRefresh: () async {
        await webViewController?.reload();
      },
    );
  }

  void _handleGoButton() {
    final input = _textEditingController.text.trim();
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
  }

  void _applyZoom() {
    // Áp dụng zoom bằng JavaScript
    webViewController?.evaluateJavascript(
      source: "document.body.style.zoom = '$zoomLevel';",
    );
  }

  @override
  Widget build(BuildContext context) {
    return  WillPopScope(
      onWillPop: () async {
        // Kiểm tra xem webView có thể quay lại không
        if (webViewController != null) {
          bool canGoBack = await webViewController!.canGoBack();
          if (canGoBack) {
            webViewController!.goBack();
            return false; // KHÔNG thoát app, chỉ quay lại trong WebView
          }
        }
        return true; // Nếu không quay lại được thì thoát app/màn
      },
      child: Scaffold(
      appBar: isFullScreen ? null : AppBar(
        title: const Text("Web View"),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () async {
              if (await webViewController?.canGoBack() ?? false) {
                webViewController?.goBack();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("No Back History Found")),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () async {
              if (await webViewController?.canGoForward() ?? false) {
                webViewController?.goForward();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("No Forward History Found")),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.replay_outlined),
            onPressed: () {
              webViewController?.reload();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textEditingController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter URL or search...',
                    ),
                    onSubmitted: (_) => _handleGoButton(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _handleGoButton,
                  child: const Text('Go'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                InAppWebView(
                  initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    useShouldOverrideUrlLoading: true,
                    supportZoom: true,
                    builtInZoomControls: true,
                    displayZoomControls: false,
                  ),
                  pullToRefreshController: pullToRefreshController,
                  onWebViewCreated: (controller) {
                    webViewController = controller;
                  },
                  onLoadStart: (controller, url) {
                    setState(() => loadingProgress = 0);
                  },
                  onLoadStop: (controller, url) async {
                    setState(() => loadingProgress = 100);
                    pullToRefreshController.endRefreshing();
                    _textEditingController.text = url?.toString() ?? "";
                    _applyZoom(); // Áp dụng lại zoom sau khi load
                  },
                  onProgressChanged: (controller, progress) {
                    setState(() => loadingProgress = progress);
                  },
                  shouldOverrideUrlLoading: (controller, navigationAction) async {
                    final uri = navigationAction.request.url;
                    return uri != null
                        ? NavigationActionPolicy.ALLOW
                        : NavigationActionPolicy.CANCEL;
                  },
                ),
                if (loadingProgress < 100)
                  LinearProgressIndicator(value: loadingProgress / 100.0),
                if(!isFullScreen)
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4,
                          color: Colors.black26,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            setState(() {
                              zoomLevel = (zoomLevel - 0.1).clamp(0.5, 3.0);
                            });
                            _applyZoom();
                          },
                        ),
                        Expanded(
                          child: Slider(
                            value: zoomLevel,
                            min: 0.5,
                            max: 3.0,
                            divisions: 25,
                            label: "${(zoomLevel * 100).toInt()}%",
                            onChanged: (value) {
                              setState(() => zoomLevel = value);
                              _applyZoom();
                            },
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              zoomLevel = (zoomLevel + 0.1).clamp(0.5, 3.0);
                            });
                            _applyZoom();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                 Positioned(
                          bottom: 70,
                          right: 20,
                          child: FloatingActionButton(
                            onPressed: () {
                              setState(() => isFullScreen = !isFullScreen);
                            },
                            backgroundColor: Colors.white.withOpacity(0.9),
                            child: Icon(
                              isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
                              color: Colors.black87,
                            ),
                          ),
                        ),
              ],
            ),
          )
        ],
      ),
    )
  );
  }
}
