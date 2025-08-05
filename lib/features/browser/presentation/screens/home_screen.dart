import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';
import 'package:browser_web_project/features/browser/presentation/cubits/browser_cubit.dart';
import 'package:browser_web_project/features/browser/domain/entities/browser_entity.dart';

class HomeScreen extends StatefulWidget {
  final String url;

  const HomeScreen({super.key, required this.url});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  InAppWebViewController? webViewController;
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textController.text = widget.url;
    // Initialize browser state with the provided URL
    context.read<BrowserCubit>().navigateToUrl(widget.url);
  }

  void _goToUrl() {
    final input = _textController.text.trim();
    final url = input.startsWith("http") ? input : "https://$input";
    context.read<BrowserCubit>().navigateToUrl(url);
    webViewController?.loadUrl(urlRequest: URLRequest(url: WebUri(url)));
  }

  void _zoomWeb() {
    final currentState = context.read<BrowserCubit>().state;
    if (currentState is BrowserState) {
      currentState.when(
        initial: () {},
        loading: () {},
        loaded: (browserEntity) {
          final zoom = browserEntity.zoomLevel.toStringAsFixed(2);
          webViewController?.evaluateJavascript(
            source: "document.body.style.zoom = '$zoom'",
          );
        },
        error: (_) {},
      );
    }
  }

  void _addToBookmarks() async {
    final title = await webViewController?.getTitle();
    final url = (await webViewController?.getUrl())?.toString();

    if (title != null && url != null) {
      if (!mounted) return;
      context.read<BookmarkCubit>().add(BookmarkEntity(title: title, url: url));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bookmarked: $title")),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BrowserCubit, BrowserState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                state.when(
                  initial: () => const SizedBox.shrink(),
                  loading: () => const SizedBox.shrink(),
                  loaded: (browserEntity) => !browserEntity.isFullScreen 
                    ? _buildTopToolbar(state) 
                    : const SizedBox.shrink(),
                  error: (_) => const SizedBox.shrink(),
                ),
                Expanded(child: _buildWebView(state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopToolbar(BrowserState state) {
    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
      loaded: (browserEntity) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
        child: Column(
          children: [
            _buildUrlBar(browserEntity),
            const SizedBox(height: 10),
            _buildIconToolbar(browserEntity),
          ],
        ),
      ),
      error: (_) => const SizedBox.shrink(),
    );
  }

  Widget _buildUrlBar(BrowserEntity browserEntity) {
    return Container(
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
              decoration: const InputDecoration(border: InputBorder.none),
              onSubmitted: (_) => _goToUrl(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 18),
            onPressed: _goToUrl,
          ),
        ],
      ),
    );
  }

  Widget _buildIconToolbar(BrowserEntity browserEntity) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => context.read<BrowserCubit>().goHome(),
          ),
          IconButton(
            icon: const Icon(Icons.bookmarks),
            onPressed: () async {
              final title = await webViewController?.getTitle();
              final url = (await webViewController?.getUrl())?.toString();
              if (title != null && url != null) {
                Navigator.pushNamed(context, '/bookmarks', arguments: {'title': title, 'url': url});
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.replay), 
            onPressed: () => webViewController?.reload()
          ),
          IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () async {
              if (browserEntity.canGoBack) {
                webViewController?.goBack();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: () async {
              if (browserEntity.canGoForward) {
                webViewController?.goForward();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.more_horiz), 
            onPressed: _showMoreOptions
          ),
          IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
          IconButton(icon: const Icon(Icons.grid_view), onPressed: () {}),
          IconButton(icon: const Icon(Icons.download), onPressed: () {}),
        ]
            .map((iconBtn) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4), 
              child: SizedBox(width: 48, height: 48, child: iconBtn)
            ))
            .toList(),
      ),
    );
  }

  Widget _buildWebView(BrowserState state) {
    return Stack(
      children: [
        InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(widget.url)),
          initialSettings: InAppWebViewSettings(javaScriptEnabled: true, supportZoom: true),
          onWebViewCreated: (controller) => webViewController = controller,
          onLoadStop: (controller, url) async {
            final title = await controller.getTitle();
            final canGoBack = await controller.canGoBack();
            final canGoForward = await controller.canGoForward();
            
            context.read<BrowserCubit>().updateUrl(url.toString());
            if (title != null) {
              context.read<BrowserCubit>().updateTitle(title);
            }
            context.read<BrowserCubit>().updateLoading(false);
            context.read<BrowserCubit>().updateProgress(100);
            context.read<BrowserCubit>().updateCanGoBack(canGoBack);
            context.read<BrowserCubit>().updateCanGoForward(canGoForward);
            
            setState(() {
              _textController.text = url.toString();
            });
            _zoomWeb();
          },
          onProgressChanged: (controller, progress) {
            context.read<BrowserCubit>().updateProgress(progress);
          },
          onLoadStart: (controller, url) {
            context.read<BrowserCubit>().updateLoading(true);
            context.read<BrowserCubit>().updateProgress(0);
          },
        ),
        state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const SizedBox.shrink(),
          loaded: (browserEntity) => _buildOverlayWidgets(browserEntity),
          error: (_) => const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildOverlayWidgets(BrowserEntity browserEntity) {
    return Stack(
      children: [
        if (browserEntity.progress < 100)
          LinearProgressIndicator(
            value: browserEntity.progress / 100.0,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
        if (!browserEntity.isFullScreen)
          Positioned(
            left: 1,
            right: 1,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Row(
                children: [
                  const Icon(Icons.zoom_out),
                  Expanded(
                    child: Slider(
                      value: browserEntity.zoomLevel,
                      min: 0.5,
                      max: 3.0,
                      activeColor: Colors.blue,
                      inactiveColor: Colors.blue,
                      onChanged: (val) {
                        context.read<BrowserCubit>().updateZoomLevel(val);
                        _zoomWeb();
                      },
                    ),
                  ),
                  const Icon(Icons.zoom_in),
                ],
              ),
            ),
          ),
        Positioned(
          right: 10,
          bottom: 100,
          child: SizedBox(
            width: 60,
            height: 60,
            child: FloatingActionButton(
              backgroundColor: Colors.white.withOpacity(0.9),
              shape: const CircleBorder(),
              onPressed: () => context.read<BrowserCubit>().toggleFullScreen(),
              child: Icon(
                browserEntity.isFullScreen 
                  ? Icons.fullscreen_exit 
                  : Icons.fullscreen,
                color: Colors.black87,
                size: 30,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: const Text('View History'), onTap: () {}),
            ListTile(title: const Text('Switch to Desktop Website'), onTap: () {}),
            ListTile(title: const Text('Share this Page'), onTap: () {}),
            ListTile(title: const Text('Set as Home Page'), onTap: () {}),
            ListTile(title: const Text('Add to Bookmarks'), onTap: _addToBookmarks),
            ListTile(title: const Text('Open in Chrome'), onTap: () {}),
          ],
        ),
      ),
    );
  }
}

