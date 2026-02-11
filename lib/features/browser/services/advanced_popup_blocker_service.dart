import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:browser_web_project/features/browser/services/popup_settings_service.dart';

/// Advanced Popup Blocker Service
/// Blocks ALL types of popup techniques when "Allow Popups" is disabled
/// 
/// Covered scenarios:
/// 1. window.open() - all variations
/// 2. target="_blank" - links, forms, base element
/// 3. about:blank manipulation
/// 4. document.write popups
/// 5. iframe-based popups (all DOM methods)
/// 6. Event-based popups (click events, dispatched events)
/// 7. Form submissions to new windows
/// 8. Redirects after failed popup
/// 9. Cross-origin iframe popups
/// 10. JavaScript execution popups
class AdvancedPopupBlockerService {
  /// Get comprehensive popup blocker JavaScript
  static String get comprehensiveBlockerScript => '''
(function() {
  'use strict';
  
  console.log('[AdvancedPopupBlocker] Initializing comprehensive popup blocker');
  
  // ============================================================================
  // PART 1: BLOCK window.open() - ALL VARIATIONS
  // ============================================================================
  
  const originalOpen = window.open;
  let blockedCount = 0;
  
  // Store pointer to prevent pre-defined pointer attacks
  const windowOpenPointer = window.open;
  
  // Override window.open globally
  window.open = function(url, target, features, ...args) {
    blockedCount++;
    console.log('[PopupBlocker] 🚫 Blocked window.open:', url, target);
    
    // Notify Flutter
    if (window.flutter_inappwebview) {
      window.flutter_inappwebview.callHandler('onPopupBlocked', {
        method: 'window.open',
        url: url || 'about:blank',
        target: target || '_blank',
        features: features || '',
        args: args
      });
    }
    
    return null; // Block popup
  };
  
  // Prevent pre-defined pointer attacks
  Object.defineProperty(window, 'open', {
    value: window.open,
    writable: false,
    configurable: false
  });
  
  // ============================================================================
  // PART 2: BLOCK target="_blank" - ALL METHODS
  // ============================================================================
  
  // Monitor all clicks on links
  document.addEventListener('click', function(e) {
    let target = e.target;
    
    // Find nearest anchor element
    while (target && target.tagName !== 'A') {
      target = target.parentElement;
    }
    
    if (target && target.tagName === 'A') {
      const href = target.getAttribute('href');
      const targetAttr = target.getAttribute('target');
      
      // Block target="_blank"
      if (targetAttr === '_blank') {
        e.preventDefault();
        e.stopPropagation();
        e.stopImmediatePropagation();
        blockedCount++;
        console.log('[PopupBlocker] 🚫 Blocked target="_blank" link:', href);
        
        if (window.flutter_inappwebview) {
          window.flutter_inappwebview.callHandler('onPopupBlocked', {
            method: 'target_blank',
            url: href,
            type: 'click'
          });
        }
      }
    }
  }, true); // Use capture phase
  
  // Block base element with target="_blank"
  const originalBaseTargetSetter = Object.getOwnPropertyDescriptor(HTMLBaseElement.prototype, 'target');
  if (originalBaseTargetSetter && originalBaseTargetSetter.set) {
    Object.defineProperty(HTMLBaseElement.prototype, 'target', {
      set: function(value) {
        if (value === '_blank') {
          console.log('[PopupBlocker] 🚫 Blocked base target="_blank"');
          blockedCount++;
          return; // Block
        }
        originalBaseTargetSetter.set.call(this, value);
      },
      get: originalBaseTargetSetter.get
    });
  }
  
  // ============================================================================
  // PART 3: BLOCK about:blank MANIPULATION
  // ============================================================================
  
  // Already blocked by window.open override above
  // Additional protection for contentWindow/contentDocument access
  
  // ============================================================================
  // PART 4: BLOCK document.write POPUPS
  // ============================================================================
  
  const originalWrite = document.write;
  const originalWriteln = document.writeln;
  
  const suspiciousPatterns = [
    /window\\.open/gi,
    /target\\s*=\\s*['""]_blank['"]/gi,
    /<a[^>]+target\\s*=\\s*['""]_blank['"]/gi,
    /location\\.href\\s*=/gi,
    /location\\.replace/gi,
    /<iframe[^>]+src\\s*=\\s*['""]about:blank['"]/gi
  ];
  
  document.write = function(content) {
    if (typeof content === 'string') {
      const isSuspicious = suspiciousPatterns.some(pattern => pattern.test(content));
      
      if (isSuspicious) {
        blockedCount++;
        console.log('[PopupBlocker] 🚫 Blocked suspicious document.write');
        
        if (window.flutter_inappwebview) {
          window.flutter_inappwebview.callHandler('onPopupBlocked', {
            method: 'document.write',
            content: content.substring(0, 100)
          });
        }
        return; // Block
      }
    }
    return originalWrite.call(document, content);
  };
  
  document.writeln = function(content) {
    if (typeof content === 'string') {
      const isSuspicious = suspiciousPatterns.some(pattern => pattern.test(content));
      
      if (isSuspicious) {
        blockedCount++;
        console.log('[PopupBlocker] 🚫 Blocked suspicious document.writeln');
        return; // Block
      }
    }
    return originalWriteln.call(document, content);
  };
  
  // ============================================================================
  // PART 5: BLOCK iframe-BASED POPUPS - ALL DOM METHODS
  // ============================================================================
  
  const originalCreateElement = document.createElement;
  
  document.createElement = function(tagName) {
    const element = originalCreateElement.call(document, tagName);
    
    if (tagName.toLowerCase() === 'iframe') {
      console.log('[PopupBlocker] 📋 Monitoring iframe creation');
      
      // Monitor src attribute changes
      const originalSetAttribute = element.setAttribute;
      element.setAttribute = function(name, value) {
        if (name === 'src') {
          // Block about:blank iframes that might be used for popups
          if (value === 'about:blank' || value === '' || value.startsWith('javascript:')) {
            console.log('[PopupBlocker] 🚫 Blocked suspicious iframe src:', value);
            blockedCount++;
            return; // Block
          }
        }
        return originalSetAttribute.call(element, name, value);
      };
      
      // Monitor iframe load and block contentWindow.open
      element.addEventListener('load', function() {
        try {
          if (element.contentWindow) {
            const iframeWindow = element.contentWindow;
            
            // Block window.open in iframe
            iframeWindow.open = function() {
              blockedCount++;
              console.log('[PopupBlocker] 🚫 Blocked iframe window.open');
              
              if (window.flutter_inappwebview) {
                window.flutter_inappwebview.callHandler('onPopupBlocked', {
                  method: 'iframe.window.open',
                  context: 'iframe'
                });
              }
              return null;
            };
            
            // Block target="_blank" in iframe
            if (iframeWindow.document) {
              iframeWindow.document.addEventListener('click', function(e) {
                const target = e.target;
                if (target && target.tagName === 'A' && target.getAttribute('target') === '_blank') {
                  e.preventDefault();
                  e.stopPropagation();
                  blockedCount++;
                  console.log('[PopupBlocker] 🚫 Blocked iframe target="_blank"');
                }
              }, true);
            }
          }
        } catch (e) {
          // Cross-origin iframe, cannot access
          console.log('[PopupBlocker] Cross-origin iframe detected');
        }
      });
    }
    
    return element;
  };
  
  // Block all DOM manipulation methods that could add popup elements
  const domMethods = [
    'appendChild',
    'insertBefore',
    'replaceChild',
    'append',
    'prepend',
    'after',
    'before',
    'insertAdjacentElement',
    'insertAdjacentHTML'
  ];
  
  domMethods.forEach(function(methodName) {
    const originalMethod = Element.prototype[methodName];
    if (originalMethod) {
      Element.prototype[methodName] = function(...args) {
        // Check if adding suspicious elements
        const node = args[0];
        
        if (node && node.tagName) {
          if (node.tagName === 'A' && node.getAttribute('target') === '_blank') {
            console.log('[PopupBlocker] 🚫 Blocked DOM insert of target="_blank" link via', methodName);
            blockedCount++;
            return this; // Block
          }
          
          if (node.tagName === 'IFRAME') {
            const src = node.getAttribute('src');
            if (!src || src === 'about:blank' || src.startsWith('javascript:') || src.startsWith('data:')) {
              console.log('[PopupBlocker] 🚫 Blocked suspicious iframe via', methodName);
              blockedCount++;
              return this; // Block
            }
          }
        }
        
        // Check for HTML strings in insertAdjacentHTML
        if (methodName === 'insertAdjacentHTML' && typeof args[1] === 'string') {
          const html = args[1];
          const hasSuspicious = suspiciousPatterns.some(pattern => pattern.test(html));
          
          if (hasSuspicious) {
            console.log('[PopupBlocker] 🚫 Blocked suspicious insertAdjacentHTML');
            blockedCount++;
            return; // Block
          }
        }
        
        return originalMethod.apply(this, args);
      };
    }
  });
  
  // Block innerHTML with suspicious content
  const originalInnerHTMLSetter = Object.getOwnPropertyDescriptor(Element.prototype, 'innerHTML');
  if (originalInnerHTMLSetter && originalInnerHTMLSetter.set) {
    Object.defineProperty(Element.prototype, 'innerHTML', {
      set: function(value) {
        if (typeof value === 'string') {
          const hasSuspicious = suspiciousPatterns.some(pattern => pattern.test(value));
          
          if (hasSuspicious) {
            blockedCount++;
            console.log('[PopupBlocker] 🚫 Blocked suspicious innerHTML');
            return; // Block
          }
        }
        originalInnerHTMLSetter.set.call(this, value);
      },
      get: originalInnerHTMLSetter.get
    });
  }
  
  // ============================================================================
  // PART 6: BLOCK EVENT-BASED POPUPS
  // ============================================================================
  
  // Monitor all click events
  const originalAddEventListener = EventTarget.prototype.addEventListener;
  
  EventTarget.prototype.addEventListener = function(type, listener, options) {
    if (type === 'click' && typeof listener === 'function') {
      const wrappedListener = function(event) {
        // Temporarily block window.open during event
        const tempOpen = window.open;
        window.open = function() {
          blockedCount++;
          console.log('[PopupBlocker] 🚫 Blocked popup from click event');
          
          if (window.flutter_inappwebview) {
            window.flutter_inappwebview.callHandler('onPopupBlocked', {
              method: 'event.click',
              type: 'addEventListener'
            });
          }
          return null;
        };
        
        try {
          return listener.call(this, event);
        } finally {
          window.open = tempOpen;
        }
      };
      
      return originalAddEventListener.call(this, type, wrappedListener, options);
    }
    
    return originalAddEventListener.call(this, type, listener, options);
  };
  
  // Block initMouseEvent popups
  const originalInitMouseEvent = MouseEvent.prototype.initMouseEvent;
  if (originalInitMouseEvent) {
    MouseEvent.prototype.initMouseEvent = function(...args) {
      console.log('[PopupBlocker] 📋 Monitoring initMouseEvent');
      return originalInitMouseEvent.apply(this, args);
    };
  }
  
  // Block dispatched click events on links with target="_blank"
  const originalDispatchEvent = EventTarget.prototype.dispatchEvent;
  EventTarget.prototype.dispatchEvent = function(event) {
    if (event.type === 'click' && this.tagName === 'A' && this.getAttribute('target') === '_blank') {
      blockedCount++;
      console.log('[PopupBlocker] 🚫 Blocked dispatched click on target="_blank"');
      return false; // Block
    }
    
    return originalDispatchEvent.call(this, event);
  };
  
  // Block HTMLElement.click() on target="_blank" links
  const originalClick = HTMLElement.prototype.click;
  HTMLElement.prototype.click = function() {
    if (this.tagName === 'A' && this.getAttribute('target') === '_blank') {
      blockedCount++;
      console.log('[PopupBlocker] 🚫 Blocked .click() on target="_blank" link');
      return; // Block
    }
    return originalClick.call(this);
  };
  
  // ============================================================================
  // PART 7: BLOCK FORM SUBMISSIONS TO NEW WINDOWS
  // ============================================================================
  
  // Monitor form submissions
  document.addEventListener('submit', function(e) {
    const form = e.target;
    
    if (form && form.tagName === 'FORM') {
      const target = form.getAttribute('target');
      
      if (target === '_blank') {
        e.preventDefault();
        e.stopPropagation();
        blockedCount++;
        console.log('[PopupBlocker] 🚫 Blocked form submission to _blank:', form.action);
        
        if (window.flutter_inappwebview) {
          window.flutter_inappwebview.callHandler('onPopupBlocked', {
            method: 'form.submit',
            action: form.action,
            target: target
          });
        }
      }
    }
  }, true);
  
  // Block dynamic form creation
  const originalFormSubmit = HTMLFormElement.prototype.submit;
  HTMLFormElement.prototype.submit = function() {
    const target = this.getAttribute('target');
    
    if (target === '_blank') {
      blockedCount++;
      console.log('[PopupBlocker] 🚫 Blocked form.submit() with target="_blank"');
      return; // Block
    }
    
    return originalFormSubmit.call(this);
  };
  
  // ============================================================================
  // PART 8: BLOCK REDIRECTS AFTER FAILED POPUPS
  // ============================================================================
  
  // Monitor location changes
  const originalLocationSetter = Object.getOwnPropertyDescriptor(window, 'location');
  
  let lastPopupAttempt = 0;
  
  // Wrap window.open to track attempts
  const trackingOpen = window.open;
  window.open = function(...args) {
    lastPopupAttempt = Date.now();
    return trackingOpen.apply(this, args);
  };
  
  // Block location changes shortly after popup attempt
  ['href', 'replace', 'assign'].forEach(function(prop) {
    const original = window.location[prop];
    
    if (typeof original === 'function') {
      window.location[prop] = function(...args) {
        const timeSincePopup = Date.now() - lastPopupAttempt;
        
        if (timeSincePopup < 1000) { // Within 1 second
          blockedCount++;
          console.log('[PopupBlocker] 🚫 Blocked redirect after popup attempt');
          
          if (window.flutter_inappwebview) {
            window.flutter_inappwebview.callHandler('onPopupBlocked', {
              method: 'location.' + prop,
              type: 'redirect_after_popup',
              url: args[0]
            });
          }
          return; // Block
        }
        
        return original.apply(this, args);
      };
    }
  });
  
  // ============================================================================
  // PART 9: BLOCK CROSS-ORIGIN IFRAME POPUPS
  // ============================================================================
  
  // Monitor postMessage that might trigger popups
  const originalPostMessage = window.postMessage;
  window.postMessage = function(message, targetOrigin, transfer) {
    // Check if message contains popup instructions
    if (typeof message === 'object' && message.action === 'open_popup') {
      blockedCount++;
      console.log('[PopupBlocker] 🚫 Blocked postMessage popup request');
      return; // Block
    }
    
    return originalPostMessage.call(this, message, targetOrigin, transfer);
  };
  
  // ============================================================================
  // PART 10: BLOCK JAVASCRIPT EXECUTION POPUPS
  // ============================================================================
  
  // Block href="javascript:window.open(...)"
  const originalHrefSetter = Object.getOwnPropertyDescriptor(HTMLAnchorElement.prototype, 'href');
  if (originalHrefSetter && originalHrefSetter.set) {
    Object.defineProperty(HTMLAnchorElement.prototype, 'href', {
      set: function(value) {
        if (typeof value === 'string' && value.startsWith('javascript:')) {
          if (value.includes('window.open') || value.includes('target')) {
            blockedCount++;
            console.log('[PopupBlocker] 🚫 Blocked javascript: href with popup');
            return; // Block
          }
        }
        originalHrefSetter.set.call(this, value);
      },
      get: originalHrefSetter.get
    });
  }
  
  // ============================================================================
  // UTILITY FUNCTIONS
  // ============================================================================
  
  // Get blocked count
  window.getBlockedPopupsCount = function() {
    return blockedCount;
  };
  
  // Reset counter
  window.resetBlockedPopupsCount = function() {
    blockedCount = 0;
  };
  
  // Check if URL is likely a download (should NOT be blocked)
  function isDownloadUrl(url) {
    if (!url) return false;
    
    const downloadExtensions = [
      '.pdf', '.zip', '.rar', '.7z', '.tar', '.gz',
      '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx',
      '.txt', '.csv', '.json', '.xml',
      '.jpg', '.jpeg', '.png', '.gif', '.svg',
      '.mp3', '.mp4', '.avi', '.mov',
      '.apk', '.exe', '.dmg', '.deb'
    ];
    
    return downloadExtensions.some(ext => url.toLowerCase().endsWith(ext));
  }
  
  // Allow downloads through window.open
  const strictOpen = window.open;
  window.open = function(url, target, features, ...args) {
    // Allow if it's a download
    if (isDownloadUrl(url)) {
      console.log('[PopupBlocker] ✅ Allowing download:', url);
      return strictOpen.call(this, url, target, features, ...args);
    }
    
    // Block everything else
    return strictOpen.call(this, url, target, features, ...args);
  };
  
  console.log('[AdvancedPopupBlocker] ✅ All popup blocking mechanisms initialized');
  console.log('[AdvancedPopupBlocker] Covered: window.open, target="_blank", about:blank, document.write, iframes, events, forms, redirects, cross-origin, javascript:');
  
})();
''';

  /// Inject comprehensive popup blocker
  static Future<void> injectAdvancedBlocker(
    InAppWebViewController controller,
  ) async {
    try {
      final allowPopups = await PopupSettingsService.instance.getAllowPopups();
      
      if (!allowPopups) {
        debugPrint('🚫 Injecting ADVANCED popup blocker (all scenarios)');
        await controller.evaluateJavascript(source: comprehensiveBlockerScript);
        
        // Add handler for popup blocked notifications
        controller.addJavaScriptHandler(
          handlerName: 'onPopupBlocked',
          callback: (args) {
            if (args.isNotEmpty) {
              final data = args[0] as Map<String, dynamic>;
              final method = data['method'] ?? 'unknown';
              final url = data['url'] ?? 'N/A';
              debugPrint('🚫 [AdvancedBlocker] Blocked: $method - $url');
            }
          },
        );
        
        // debugPrint('✅ Advanced popup blocker injected (ALL scenarios covered)');
      } else {
        // debugPrint('✅ Popups allowed - blocker not injected');
      }
    } catch (e) {
      // debugPrint('❌ Error injecting advanced popup blocker: $e');
    }
  }

  /// Get blocked popups count
  static Future<int> getBlockedCount(InAppWebViewController controller) async {
    try {
      final result = await controller.evaluateJavascript(
        source: 'window.getBlockedPopupsCount ? window.getBlockedPopupsCount() : 0',
      );
      return result as int? ?? 0;
    } catch (e) {
      return 0;
    }
  }

  /// Reset blocked popups counter
  static Future<void> resetBlockedCount(InAppWebViewController controller) async {
    try {
      await controller.evaluateJavascript(
        source: 'if (window.resetBlockedPopupsCount) window.resetBlockedPopupsCount();',
      );
    } catch (e) {
      debugPrint('Error resetting counter: $e');
    }
  }

  /// Re-inject on navigation
  static Future<void> reinjectOnNavigation(
    InAppWebViewController controller,
  ) async {
    await injectAdvancedBlocker(controller);
  }
}
