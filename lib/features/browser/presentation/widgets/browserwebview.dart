import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/presentation/widgets/device_selector.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/core/providers/language_provider.dart';
import 'package:browser_web_project/features/browser/services/popup_settings_service.dart';
import 'package:browser_web_project/features/browser/services/advanced_popup_blocker_service.dart';
import 'package:url_launcher/url_launcher.dart';

class BrowserWebView extends StatefulWidget {
  final String? savedUrlToLoad;
  final String initialUrl;
  final DeviceType deviceType;
  final Function(InAppWebViewController) onWebViewCreated;
  final Function(InAppWebViewController, WebUri?) onLoadStop;
  final Function(InAppWebViewController, int) onProgressChanged;
  final Future<bool?> Function(InAppWebViewController, CreateWindowAction)
  onCreateWindow;
  final Function(InAppWebViewController, DownloadStartRequest) onDownloadStart;
  final Function(InAppWebViewHitTestResult) onCreateContextMenu;
  final Widget? fullscreenButton;

  const BrowserWebView({
    super.key,
    required this.savedUrlToLoad,
    required this.initialUrl,
    required this.deviceType,
    required this.onWebViewCreated,
    required this.onLoadStop,
    required this.onProgressChanged,
    required this.onCreateWindow,
    required this.onDownloadStart,
    required this.onCreateContextMenu,
    this.fullscreenButton,
  });

  @override
  State<BrowserWebView> createState() => _BrowserWebViewState();
}

class _BrowserWebViewState extends State<BrowserWebView> {
  bool _allowPopups = true;

  @override
  void initState() {
    super.initState();
    _loadPopupSettings();
  }

  Future<void> _loadPopupSettings() async {
    final allowPopups = await PopupSettingsService.instance.getAllowPopups();
    if (mounted) {
      setState(() {
        _allowPopups = allowPopups;
      });
    }
  }

  /// Lấy User-Agent dựa trên platform thực sự (Android/iOS)
  /// Nếu isForYouTube = true, dùng Desktop UA để fix video playback
  String? _getUserAgent({bool isForYouTube = false}) {
    // DEBUG: Log platform detection cho User-Agent
    // debugPrint('🔍 [UserAgent] Platform.isAndroid: ${Platform.isAndroid}');
    // debugPrint('🔍 [UserAgent] Platform.isIOS: ${Platform.isIOS}');
    // debugPrint('🔍 [UserAgent] Platform.operatingSystem: ${Platform.operatingSystem}');
    // debugPrint('🔍 [UserAgent] DeviceType: ${widget.deviceType}');
    // debugPrint('🔍 [UserAgent] isForYouTube: $isForYouTube');

    if (widget.deviceType == DeviceType.desktop) {
      if (Platform.isIOS) {
        // iOS: để hệ thống tự chọn UA (theo preferredContentMode) để tránh YouTube block UA tùy biến
        debugPrint('🖥️🍎 [UserAgent] Use default UA (WKWebView decides)');
        return null;
      }

      debugPrint('🖥️ [UserAgent] Using Desktop UA');
      return "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.60 Safari/537.36";
    }

    // Mobile mode - detect platform thực sự
    if (Platform.isAndroid) {
      // Android: Dùng Android Mobile UA để website nhận đúng platform
      // debugPrint('🤖 [UserAgent] Using Android Mobile UA');
      // return "Mozilla/5.0 (Linux; Android 14; SM-S918B Build/UP1A.231005.007) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.60 Mobile Safari/537.36";
    } else if (Platform.isIOS) {
      // iOS: dùng UA mặc định để tránh YouTube chặn UA custom
      // debugPrint('🍎 [UserAgent] Using default iOS UA');
      return null;
    }

    // Fallback: Android UA
    // debugPrint('❓ [UserAgent] Using Fallback Android UA');
    // return "Mozilla/5.0 (Linux; Android 14; SM-S918B Build/UP1A.231005.007) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/133.0.6943.60 Mobile Safari/537.36";
  }

  /// Xử lý các URL scheme đặc biệt
  Future<NavigationActionPolicy> _handleUrlOverride(
    InAppWebViewController controller,
    NavigationAction navigationAction,
  ) async {
    final uri = navigationAction.request.url;
    if (uri == null) return NavigationActionPolicy.ALLOW;

    final scheme = uri.scheme.toLowerCase();
    final urlString = uri.toString();
    final host = uri.host.toLowerCase();

    // DEBUG: Log platform detection
    // debugPrint('🔍 [Platform Debug] isAndroid: ${Platform.isAndroid}');
    // debugPrint('🔍 [Platform Debug] isIOS: ${Platform.isIOS}');
    // debugPrint('🔍 [Platform Debug] operatingSystem: ${Platform.operatingSystem}');
    // debugPrint('🔍 [URL] scheme: $scheme, host: $host');
    // debugPrint('🔍 [DeviceType] ${widget.deviceType}');

    // 0. Xử lý YouTube - CHỈ redirect khi user chọn Desktop mode
    // Khi ở Mobile mode, giữ nguyên m.youtube.com
    if (widget.deviceType == DeviceType.desktop) {
      // Desktop mode: redirect m.youtube.com → www.youtube.com
      if (host == 'm.youtube.com') {
        final desktopUrl = urlString.replaceFirst('m.youtube.com', 'www.youtube.com');
        // debugPrint("🔄 [Desktop Mode] Redirecting YouTube mobile → desktop: $desktopUrl");
        await controller.loadUrl(urlRequest: URLRequest(url: WebUri(desktopUrl)));
        return NavigationActionPolicy.CANCEL;
      }
    }
    // Mobile mode: KHÔNG redirect YouTube, để user xem m.youtube.com bình thường

    // 1. CANCEL skd:// trên Android (FairPlay DRM - chỉ iOS hỗ trợ)
    // Nếu xuất hiện skd:// trên Android nghĩa là server đang gửi sai DRM
    if (Platform.isAndroid && scheme == 'skd') {
      // debugPrint("🚫 Blocked FairPlay DRM request on Android: $urlString");
      return NavigationActionPolicy.CANCEL;
    }

    // 2. Xử lý itms-appss:// và itms:// (iOS App Store) trên Android
    // Redirect sang Google Play Store
    if (Platform.isAndroid &&
        (scheme == 'itms-appss' || scheme == 'itms' || scheme == 'itms-apps')) {
      // debugPrint("🔄 iOS App Store URL detected on Android: $urlString");
      try {
        // Parse app ID từ URL (vd: apps.apple.com/us/app/facebook/id284882215)
        final appIdMatch = RegExp(r'/id(\d+)').firstMatch(urlString);
        if (appIdMatch != null) {
          final appId = appIdMatch.group(1);
          // Map iOS app ID sang Android package name (common apps)
          final packageMap = {
            '284882215': 'com.facebook.katana', // Facebook
            '389801252': 'com.instagram.android', // Instagram
            '333903271': 'com.twitter.android', // Twitter/X
            '310633997': 'com.whatsapp', // WhatsApp
            '544007664': 'com.google.android.youtube', // YouTube
            '686449807': 'com.zhiliaoapp.musically', // TikTok
          };

          final packageName = packageMap[appId];
          if (packageName != null) {
            final playStoreUrl = Uri.parse('market://details?id=$packageName');
            if (await canLaunchUrl(playStoreUrl)) {
              await launchUrl(
                playStoreUrl,
                mode: LaunchMode.externalApplication,
              );
            } else {
              // Fallback: mở Play Store web
              await controller.loadUrl(
                urlRequest: URLRequest(
                  url: WebUri(
                    'https://play.google.com/store/apps/details?id=$packageName',
                  ),
                ),
              );
            }
          }
        }
      } catch (e) {
        // debugPrint("⚠️ iOS App Store redirect error: $e");
      }
      return NavigationActionPolicy.CANCEL;
    }

    // 3. Xử lý intent:// - mở app Android
    if (scheme == 'intent') {
      try {
        // Parse intent URL để lấy fallback URL
        final fallbackMatch = RegExp(
          r'S\.browser_fallback_url=([^;]+)',
        ).firstMatch(urlString);
        if (fallbackMatch != null) {
          final fallbackUrl = Uri.decodeComponent(fallbackMatch.group(1)!);
          await controller.loadUrl(
            urlRequest: URLRequest(url: WebUri(fallbackUrl)),
          );
        }
      } catch (e) {
        // debugPrint("⚠️ Intent parse error: $e");
      }
      return NavigationActionPolicy.CANCEL;
    }

    // 3. Xử lý youtube://, vnd.youtube:// - mở YouTube app
    if (scheme == 'youtube' || scheme == 'vnd.youtube') {
      try {
        // Extract video ID và mở trong YouTube app
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          // Fallback: mở web URL
          final videoId =
              uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
          if (videoId.isNotEmpty) {
            await controller.loadUrl(
              urlRequest: URLRequest(
                url: WebUri("https://m.youtube.com/watch?v=$videoId"),
              ),
            );
          }
        }
      } catch (e) {
        debugPrint("⚠️ YouTube scheme error: $e");
      }
      return NavigationActionPolicy.CANCEL;
    }

    // 4. Xử lý market://, fb://, twitter://, instagram:// - mở app tương ứng
    if ([
      'market',
      'fb',
      'twitter',
      'instagram',
      'whatsapp',
      'tg',
      'viber',
    ].contains(scheme)) {
      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        debugPrint("⚠️ External app scheme error: $e");
      }
      return NavigationActionPolicy.CANCEL;
    }

    // 5. Xử lý tel://, mailto://, sms://
    if (['tel', 'mailto', 'sms'].contains(scheme)) {
      try {
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        debugPrint("⚠️ System scheme error: $e");
      }
      return NavigationActionPolicy.CANCEL;
    }

    return NavigationActionPolicy.ALLOW;
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final currentLanguageCode = languageProvider.currentLocale.languageCode;

    // Build Accept-Language header
    String acceptLanguage;
    switch (currentLanguageCode) {
      case 'vi':
        acceptLanguage = 'vi-VN,vi;q=0.9,en;q=0.8';
        break;
      default:
        acceptLanguage = 'en-US,en;q=0.9';
    }

    // Get correct User-Agent based on actual platform
    final userAgent = _getUserAgent();

    return Stack(
      children: [
        InAppWebView(
          initialSettings: InAppWebViewSettings(
            // === JavaScript & Basic ===
            javaScriptEnabled: true,
            supportZoom: true,
            disableContextMenu: true,


            // === URL Loading ===
            useShouldOverrideUrlLoading: true,
            useOnDownloadStart: true,

            // === Popup Settings ===
            javaScriptCanOpenWindowsAutomatically: _allowPopups,
            supportMultipleWindows: _allowPopups,

            // === User-Agent ===
            // Android: dùng UA tùy chỉnh; iOS: để null để WKWebView tự quyết (tránh YouTube chặn UA custom)
            userAgent: userAgent,

            // === Media Playback - CRITICAL cho video ===
            mediaPlaybackRequiresUserGesture: false, // Cho phép autoplay
            allowsInlineMediaPlayback: true, // Video phát inline (không force fullscreen)
            allowsPictureInPictureMediaPlayback: true, // Cho phép PIP trên iOS
            allowsAirPlayForMediaPlayback: true, // Cho phép AirPlay khi có hỗ trợ
            sharedCookiesEnabled: true, // Chia sẻ cookie Safari cho YouTube đăng nhập trên iOS
            
            // === CRITICAL: Hybrid Composition cho Android Video ===
            // Bắt buộc để video YouTube hoạt động trên Android
            useHybridComposition: true,
            
            // === Android Video Specific Settings ===
            useWideViewPort: true, // Cho phép viewport rộng cho video
            loadWithOverviewMode: true, // Load page với overview mode
            builtInZoomControls: true, // Zoom controls
            displayZoomControls: false, // Ẩn zoom UI
            
            // === Cookies - CRITICAL cho YouTube login ===
            thirdPartyCookiesEnabled: true,

            // === Performance ===
            hardwareAcceleration: true,

            // === Content Mode - Theo DeviceType mà user chọn ===
            preferredContentMode: widget.deviceType == DeviceType.desktop 
                ? UserPreferredContentMode.DESKTOP 
                : UserPreferredContentMode.MOBILE,
            mixedContentMode: MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW,

            // === Storage ===
            domStorageEnabled: true,
            databaseEnabled: true,
            cacheEnabled: true,

            // === Security ===
            allowFileAccessFromFileURLs: false,
            allowUniversalAccessFromFileURLs: false,
            
            // === Additional Android Settings ===
            allowContentAccess: true,
            allowFileAccess: true,
            blockNetworkImage: false,
            blockNetworkLoads: false,
            
            // === Geolocation ===
            geolocationEnabled: true,

          ),

          // === shouldOverrideUrlLoading - Xử lý URL schemes ===
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            return await _handleUrlOverride(controller, navigationAction);
          },

          onWebViewCreated: (controller) async {
            await widget.onWebViewCreated(controller);

            // Inject JavaScript để đảm bảo navigator properties đúng với platform
            // CRITICAL: Android dùng Desktop UA để YouTube video hoạt động
            // Chỉ override navigator trên Android; iOS giữ UA/Platform mặc định để tránh bị YouTube chặn
            if (Platform.isAndroid) {
              await controller.evaluateJavascript(
                source: """
                (function() {
                  Object.defineProperty(navigator, 'language', {
                    get: function() { return '$currentLanguageCode'; }
                  });
                  Object.defineProperty(navigator, 'languages', {
                    get: function() { return ['$currentLanguageCode', 'en']; }
                  });

                  Object.defineProperty(navigator, 'userAgent', {
                    get: function() { return '$userAgent'; }
                  });
                  Object.defineProperty(navigator, 'platform', {
                    get: function() { return 'Linux armv8l'; }
                  });
                })();
              """,
              );
            } else {
              await controller.evaluateJavascript(
                source: """
                (function() {
                  Object.defineProperty(navigator, 'language', {
                    get: function() { return '$currentLanguageCode'; }
                  });
                  Object.defineProperty(navigator, 'languages', {
                    get: function() { return ['$currentLanguageCode', 'en']; }
                  });
                })();
              """,
              );
            }

            // Inject Advanced Popup Blocker
            await AdvancedPopupBlockerService.injectAdvancedBlocker(controller);

            // Load URL với Accept-Language header
            final urlToLoad = widget.savedUrlToLoad ?? widget.initialUrl;
            await controller.loadUrl(
              urlRequest: URLRequest(
                url: WebUri(urlToLoad),
                headers: {'Accept-Language': acceptLanguage},
              ),
            );
          },

          onLoadStop: (controller, url) async {
            await AdvancedPopupBlockerService.reinjectOnNavigation(controller);
            
            // Re-inject navigator overrides sau mỗi lần navigate
            if (Platform.isAndroid) {
              await controller.evaluateJavascript(
                source: """
                (function() {
                  Object.defineProperty(navigator, 'userAgent', {
                    get: function() { return '$userAgent'; },
                    configurable: true
                  });
                  Object.defineProperty(navigator, 'platform', {
                    get: function() { return 'Linux armv8l'; },
                    configurable: true
                  });
                })();
              """,
              );
            } else {
              await controller.evaluateJavascript(
                source: """
                (function() {
                  Object.defineProperty(navigator, 'language', {
                    get: function() { return '$currentLanguageCode'; },
                    configurable: true
                  });
                  Object.defineProperty(navigator, 'languages', {
                    get: function() { return ['$currentLanguageCode', 'en']; },
                    configurable: true
                  });
                })();
              """,
              );
            }
            
            // Fix YouTube video playback - inject sau khi page load
            final urlStr = url?.toString() ?? '';
            if (urlStr.contains('youtube.com') || urlStr.contains('youtu.be')) {
              await controller.evaluateJavascript(
                source: """
                (function() {
                  // Force HTML5 player
                  if (typeof document !== 'undefined') {
                    // Thêm thuộc tính playsinline cho tất cả video elements
                    var observer = new MutationObserver(function(mutations) {
                      document.querySelectorAll('video').forEach(function(video) {
                        video.setAttribute('playsinline', '');
                        video.setAttribute('webkit-playsinline', '');
                      });
                    });
                    observer.observe(document.body, { childList: true, subtree: true });
                    
                    // Apply ngay cho video hiện có
                    document.querySelectorAll('video').forEach(function(video) {
                      video.setAttribute('playsinline', '');
                      video.setAttribute('webkit-playsinline', '');
                    });
                  }
                  console.log('🎬 [YouTube Fix] Applied');
                })();
                """,
              );
            }
            
            await widget.onLoadStop(controller, url);
          },

          onProgressChanged: widget.onProgressChanged,
          onCreateWindow: widget.onCreateWindow,
          onDownloadStartRequest: widget.onDownloadStart,

          contextMenu: ContextMenu(
            settings: ContextMenuSettings(
              hideDefaultSystemContextMenuItems: true,
            ),
            onCreateContextMenu: widget.onCreateContextMenu,
          ),

          // === Error Handler - Hiển thị thông báo khi video lỗi ===
          onReceivedError: (controller, request, error) {
            final urlString = request.url.toString();
            // Nếu lỗi liên quan đến video/media
            if (urlString.contains('googlevideo.com') ||
                urlString.contains('youtube.com') &&
                    error.type == WebResourceErrorType.UNKNOWN) {
              debugPrint("🎬 Video playback error: ${error.description}");
              // Có thể show dialog ở đây để user chọn mở YouTube app
            }
          },
        ),

        if (widget.fullscreenButton != null) widget.fullscreenButton!,
      ],
    );
  }
}
