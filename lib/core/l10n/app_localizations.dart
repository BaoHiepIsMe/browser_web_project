import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  // Translations map
  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Settings
      'setting': 'Settings',
      'themes': 'Themes',
      'theme_description': 'Choose theme mode and auto dark mode settings.',
      'app_icon': 'App Icon',
      'search_engine': 'Search Engine',
      'request_desktop_website': 'Request Desktop Website',
      'custom_bar_button': 'Customize Bars and Buttons',
      'language_settings': 'Language Settings',
      'delete_all_data': 'Delete All Data',
      'share_app': 'Share App',
      'other_settings': 'Other Settings',
      'upgrade_to_pro': 'Upgrade to Pro',
      'our_other_apps': 'Our Other Apps',
      'restore_tabs_startup': 'Restore Tabs on Start-up',
      'restore_tabs_description': 'Automatically saves all open tabs, and restores them at app start-up.',
      'allow_popups': 'Allow Pop-ups',
      'popups_allowed_description': 'Websites can open new windows and tabs',
      'popups_blocked_description': 'Pop-ups are blocked. Login and payment forms may not work',
      'privacy_settings': 'Privacy Settings',
      'edit_homepage_url': 'Edit Homepage URL',
      
      // Language Screen
      'select_language': 'Select Language',
      'language_description': 'Choose your preferred language for the app.',
      'english': 'English',
      'vietnamese': 'Vietnamese',
      'current_language': 'Current Language',
      
      // Common
      'close': 'Close',
      'cancel': 'Cancel',
      'ok': 'OK',
      'save': 'Save',
      'delete': 'Delete',
      'confirm': 'Confirm',
      'search': 'Search',
      'clear': 'Clear',
      'done': 'Done',
      'edit': 'Edit',
      'add': 'Add',
      'remove': 'Remove',
      'share': 'Share',
      'copy': 'Copy',
      'paste': 'Paste',
      'cut': 'Cut',
      'select_all': 'Select All',
      
      // Homepage
      'homepage': 'Homepage',
      'bookmarks': 'Bookmarks',
      'history': 'History',
      'downloads': 'Downloads',
      'tabs': 'Tabs',
      'set_as_homepage': 'Set as Homepage',
      'remove_homepage': 'Remove Homepage',
      
      // Browser
      'new_tab': 'New Tab',
      'close_tab': 'Close Tab',
      'refresh': 'Refresh',
      'forward': 'Forward',
      'back': 'Back',
      'stop': 'Stop',
      'reload': 'Reload',
      'go_to': 'Go to',
      'search_or_url': 'Search or enter URL',
      'desktop_site': 'Desktop Site',
      'mobile_site': 'Mobile Site',
      'go_to_homepage': 'Go to Home Page',
      'view_bookmarks': 'View Bookmarks',
      'view_history': 'View History',
      'reload_page': 'Reload Page',
      'toggle_fullscreen': 'Toggle Fullscreen',
      'switch_to_desktop': 'Switch to Desktop Website',
      'switch_to_mobile': 'Switch to Mobile Website',
      'share_this_page': 'Share this Page',
      'add_to_bookmarks': 'Add to Bookmarks',
      'open_in_chrome': 'Open in Chrome',
      'open_in_safari': 'Open in Safari',
      'open_in_edge': 'Open in Edge',
      'open_in_browser': 'Open in Browser',
      'bookmarked_title': 'Bookmarked',
      'cannot_save_empty_url': 'Cannot save: URL is empty',
      'set_homepage_success': 'Set as homepage successfully',
      'error_saving_homepage': 'Error saving homepage',
      'cannot_open_url': 'Cannot open',
      
      // Bookmarks
      'add_bookmark': 'Add Bookmark',
      'edit_bookmark': 'Edit Bookmark',
      'delete_bookmark': 'Delete Bookmark',
      'bookmark_added': 'Bookmark added',
      'bookmark_removed': 'Bookmark removed',
      'no_bookmarks': 'No bookmarks yet',
      'bookmark_title': 'Title',
      'bookmark_url': 'URL',
      'all_bookmarks': 'All Bookmarks',
      'clear_all_bookmarks': 'Clear All Bookmarks',
      'add_current_page': 'Add Current Page',
      'delete_all_bookmarks': 'Delete All Bookmarks',
      'please_enter_title': 'Please enter a title',
      'please_enter_url': 'Please enter a URL',
      'drag_to_reorder': 'Drag to reorder',
      'delete_bookmark_confirm': 'Are you sure you want to delete',
      'bookmark_deleted': 'Bookmark deleted',
      'undo': 'Undo',
      
      // History
      'clear_history': 'Clear History',
      'no_history': 'No history yet',
      'today': 'Today',
      'yesterday': 'Yesterday',
      'this_week': 'This Week',
      'this_month': 'This Month',
      'older': 'Older',
      'search_history': 'Search history',
      'delete_history_item': 'Delete history item',
      'history_cleared': 'History cleared',
      'enable_history': 'Enable History',
      'delete_history': 'Delete History',
      'delete_history_confirm': 'Are you sure you want to delete',
      'history_deleted': 'History deleted',
      'history_tip': 'TIP: The history button can be added to the navigation bar in settings',
      'history_max_tip': 'The maximum number of history items is 100. Older items will start to be deleted automatically when the max is reached',
      'days_ago': 'd ago',
      'hours_ago': 'h ago',
      'minutes_ago': 'm ago',
      'just_now': 'Just now',
      
      // Downloads
      'download': 'Download',
      'downloading': 'Downloading',
      'download_complete': 'Download complete',
      'download_failed': 'Download failed',
      'download_cancelled': 'Download cancelled',
      'pause_download': 'Pause download',
      'resume_download': 'Resume download',
      'cancel_download': 'Cancel download',
      'open_file': 'Open file',
      'delete_download': 'Delete download',
      'no_downloads': 'No downloads yet',
      'clear_all_downloads': 'Clear All Downloads',
      'clear_all_downloads_confirm': 'Are you sure you want to remove all downloads? This action cannot be undone.',
      'files_download_appear': 'Files you download will appear here',
      'loading_downloads': 'Loading downloads...',
      'error_loading_downloads': 'Error loading downloads',
      'retry': 'Retry',
      'pending': 'Pending',
      'completed': 'Completed',
      'failed': 'Failed',
      'paused': 'Paused',
      'pause': 'Pause',
      'resume': 'Resume',
      'options': 'Options',
      'clear_all_downloads_tooltip': 'Clear all downloads',
      
      // Tabs
      'locked_tab': 'Locked Tab',
      'unlock_tab': 'Unlock Tab',
      'lock_tab': 'Lock Tab',
      'close_all_tabs': 'Close All',
      'no_tabs': 'No tabs open',
      
      // Theme
      'light_mode': 'Light Mode',
      'dark_mode': 'Dark Mode',
      'auto_mode': 'Auto Mode',
      'system_default': 'System Default',
      'theme_color': 'Theme Color',
      'solid_theme': 'Solid Theme',
      
      // Search Engines
      'google': 'Google',
      'bing': 'Bing',
      'yahoo': 'Yahoo',
      'duckduckgo': 'DuckDuckGo',
      'select_search_engine': 'Select Search Engine',
      
      // Messages & Alerts
      'error': 'Error',
      'success': 'Success',
      'warning': 'Warning',
      'info': 'Information',
      'no_internet': 'No internet connection',
      'loading': 'Loading...',
      'please_wait': 'Please wait...',
      'are_you_sure': 'Are you sure?',
      'cannot_undo': 'This action cannot be undone.',
      'delete_all_confirmation': 'Are you sure you want to delete all data?',
      'language_changed': 'Language changed successfully',
      
      // Privacy & Security
      'clear_cache': 'Clear Cache',
      'clear_cookies': 'Clear Cookies',
      'clear_browsing_data': 'Clear Browsing Data',
      'cache_cleared': 'Cache cleared',
      'cookies_cleared': 'Cookies cleared',
      
      // Share
      'share_url': 'Share URL',
      'share_via': 'Share via',
      'copied_to_clipboard': 'Copied to clipboard',
      
      // Other
      'version': 'Version',
      'about': 'About',
      'help': 'Help',
      'feedback': 'Feedback',
      'rate_app': 'Rate App',
      'privacy_policy': 'Privacy Policy',
      'terms_of_service': 'Terms of Service',
      
      // Settings Page Additional Keys
      'search_engine_description': 'Used for search terms entered in the address bar',
      'request_desktop_description': 'Video websites like YouTube usually work better in desktop mode in terms of Picture in Picture and playing music with device locked. However, not all websites work the same way, you may try turning on and off this switch to get the best results.',
      'delete_all_data_description': 'Deletes all saved data except bookmarks and settings.',
      'delete_all_data_question': 'Delete all data?',
      'delete_all_data_confirm': 'Are you sure you want to delete all saved data?',
      'no': 'No',
      'yes': 'Yes',
      'all_data_deleted': 'All data has been deleted',
      'delete_failed': 'Delete failed',
      'share_this_app': 'Share this App',
      'rate_this_app': 'Rate this App',
      'send_feedback': 'Send Feedback',
      'find_us_on_twitter': 'Find Us on Twitter',
      'find_us_on_reddit': 'Find Us on Reddit',
      'could_not_open_app_store': 'Could not open app store',
      'no_email_app': 'No email app found. Please install an email client.',
      'could_not_open_email': 'Could not open email app',
      'could_not_open_twitter': 'Could not open Twitter',
      'could_not_open_reddit': 'Could not open Reddit',
      'support_code': 'Support Code',
      'support_code_copied': 'Support code copied to clipboard',
      'home_page': 'Home Page',
      'tap_to_set_homepage': 'Tap to set homepage URL',
      'reset_to_default': 'Reset to Default',
      'set_to_google': 'Set to Google',
      'homepage_reset': 'Homepage reset to Google',
      'homepage_updated': 'Homepage updated successfully!',
      'no_bookmarks_count': 'No bookmarks',
      'bookmark_singular': 'bookmark',
      'bookmarks_plural': 'bookmarks',
      'history_disabled': 'History disabled',
      'no_history_count': 'No history',
      'history_singular': 'history item',
      'history_plural': 'history items',
      'error_loading_bookmarks': 'Error loading bookmarks',
      'error_loading_history': 'Error loading history',
      
      // Custom Button Bar Screen
      'customize_bars_buttons': 'Customize Bars & Buttons',
      'navigation_bar_buttons': 'NAVIGATION BAR BUTTONS',
      'show_home_button': 'Show Home Button',
      'show_bookmarks_button': 'Show Bookmarks Button',
      'show_history_button': 'Show History Button',
      'show_reload_button': 'Show Reload Button',
      'show_desktop_website_button': 'Show Desktop Website Button',
      'show_share_button': 'Show Share Button',
      'show_downloads_button': 'Show Downloads Button',
      'buttons_in_options_menu': 'When hidden, the buttons appear in the options menu instead.',
      'full_screen_button': 'FULL SCREEN BUTTON',
      'hide_full_screen_button': 'Hide Full Screen Button',
      'smaller_full_screen_button': 'Smaller Full Screen Button',
      'place_at_the_top': 'Place At The Top',
      'place_on_the_left': 'Place On The Left',
      'portrait_mode': 'PORTRAIT MODE',
      'swap_bar_positions': 'Swap Bar Positions',
      'show_address_bar': 'Show Address Bar',
      'show_zoom_bar': 'Show Zoom Bar',
      
      // Theme Custom Screen
      'dynamic_themes': 'Dynamic Themes',
      'theme_auto_change_description': 'Theme brightness changes automatically according to system light / dark settings.',
      'solid_themes': 'Solid Themes',
      'auto_dark_mode': 'Auto Dark Mode',
      'auto_dark_mode_description': 'Dark mode based on sunset time',
      'current_mode': 'Current',
      'mode': 'mode',
      'sunrise': 'Sunrise',
      'sunset': 'Sunset',
      'next_switch_in': 'Next switch in',
      'manual_theme_selection': 'Manual Theme Selection',
      'follow_system_setting': 'Follow system setting',
      'always_light_theme': 'Always use light theme',
      'always_dark_theme': 'Always use dark theme',
      'theme_blue': 'Blue',
      'theme_orange': 'Orange',
      'theme_green': 'Green',
      'theme_purple': 'Purple',
      'theme_red': 'Red',
      'theme_teal': 'Teal',
      'theme_indigo': 'Indigo',
      'theme_yellow': 'Yellow',
      'solid_blue': 'Solid Blue',
      'solid_orange': 'Solid Orange',
      'solid_green': 'Solid Green',
      'solid_purple': 'Solid Purple',
      'solid_pink': 'Solid Pink',
      'solid_spring': 'Solid Spring',
      'solid_theme_changed': 'Solid theme changed to',
      
      // Select App Icon Screen
      'error_prefix': 'Error',
    },
    'vi': {
      // Settings
      'setting': 'Cài đặt',
      'themes': 'Giao diện',
      'theme_description': 'Chọn chế độ giao diện và cài đặt tự động chuyển sang chế độ tối.',
      'app_icon': 'Biểu tượng ứng dụng',
      'search_engine': 'Công cụ tìm kiếm',
      'request_desktop_website': 'Yêu cầu trang web máy tính',
      'custom_bar_button': 'Tùy chỉnh thanh công cụ và nút',
      'language_settings': 'Cài đặt ngôn ngữ',
      'delete_all_data': 'Xóa tất cả dữ liệu',
      'share_app': 'Chia sẻ ứng dụng',
      'other_settings': 'Cài đặt khác',
      'upgrade_to_pro': 'Nâng cấp lên Pro',
      'our_other_apps': 'Các ứng dụng khác',
      'restore_tabs_startup': 'Khôi phục tab khi khởi động',
      'restore_tabs_description': 'Tự động lưu tất cả các tab đang mở và khôi phục khi khởi động ứng dụng.',
      'allow_popups': 'Cho phép cửa sổ bật lên',
      'popups_allowed_description': 'Trang web có thể mở cửa sổ và tab mới',
      'popups_blocked_description': 'Cửa sổ bật lên bị chặn. Biểu mẫu đăng nhập và thanh toán có thể không hoạt động',
      'privacy_settings': 'Cài đặt riêng tư',
      'edit_homepage_url': 'Chỉnh sửa URL trang chủ',
      
      // Language Screen
      'select_language': 'Chọn ngôn ngữ',
      'language_description': 'Chọn ngôn ngữ ưa thích cho ứng dụng.',
      'english': 'Tiếng Anh',
      'vietnamese': 'Tiếng Việt',
      'current_language': 'Ngôn ngữ hiện tại',
      
      // Common
      'close': 'Đóng',
      'cancel': 'Hủy',
      'ok': 'Đồng ý',
      'save': 'Lưu',
      'delete': 'Xóa',
      'confirm': 'Xác nhận',
      'search': 'Tìm kiếm',
      'clear': 'Xóa',
      'done': 'Xong',
      'edit': 'Sửa',
      'add': 'Thêm',
      'remove': 'Gỡ bỏ',
      'share': 'Chia sẻ',
      'copy': 'Sao chép',
      'paste': 'Dán',
      'cut': 'Cắt',
      'select_all': 'Chọn tất cả',
      
      // Homepage
      'homepage': 'Trang chủ',
      'bookmarks': 'Dấu trang',
      'history': 'Lịch sử',
      'downloads': 'Tải xuống',
      'tabs': 'Các tab',
      'set_as_homepage': 'Đặt làm trang chủ',
      'remove_homepage': 'Gỡ trang chủ',
      
      // Browser
      'new_tab': 'Tab mới',
      'close_tab': 'Đóng tab',
      'refresh': 'Làm mới',
      'forward': 'Tiến',
      'back': 'Lùi',
      'stop': 'Dừng',
      'reload': 'Tải lại',
      'go_to': 'Đi tới',
      'search_or_url': 'Tìm kiếm hoặc nhập URL',
      'desktop_site': 'Trang web máy tính',
      'mobile_site': 'Trang web di động',
      'go_to_homepage': 'Về trang chủ',
      'view_bookmarks': 'Xem dấu trang',
      'view_history': 'Xem lịch sử',
      'reload_page': 'Tải lại trang',
      'toggle_fullscreen': 'Chuyển chế độ toàn màn hình',
      'switch_to_desktop': 'Chuyển sang trang web máy tính',
      'switch_to_mobile': 'Chuyển sang trang web di động',
      'share_this_page': 'Chia sẻ trang này',
      'add_to_bookmarks': 'Thêm vào dấu trang',
      'open_in_chrome': 'Mở trong Chrome',
      'open_in_safari': 'Mở trong Safari',
      'open_in_edge': 'Mở trong Edge',
      'open_in_browser': 'Mở trong trình duyệt',
      'bookmarked_title': 'Đã đánh dấu',
      'cannot_save_empty_url': 'Không thể lưu: URL rỗng',
      'set_homepage_success': 'Đã đặt làm trang chủ',
      'error_saving_homepage': 'Lỗi khi lưu trang chủ',
      'cannot_open_url': 'Không mở được',
      
      // Bookmarks
      'add_bookmark': 'Thêm dấu trang',
      'edit_bookmark': 'Sửa dấu trang',
      'delete_bookmark': 'Xóa dấu trang',
      'bookmark_added': 'Đã thêm dấu trang',
      'bookmark_removed': 'Đã xóa dấu trang',
      'no_bookmarks': 'Chưa có dấu trang nào',
      'bookmark_title': 'Tiêu đề',
      'bookmark_url': 'URL',
      'all_bookmarks': 'Tất cả dấu trang',
      'clear_all_bookmarks': 'Xóa tất cả dấu trang',
      'add_current_page': 'Thêm trang hiện tại',
      'delete_all_bookmarks': 'Xóa tất cả dấu trang',
      'please_enter_title': 'Vui lòng nhập tiêu đề',
      'please_enter_url': 'Vui lòng nhập URL',
      'drag_to_reorder': 'Kéo để sắp xếp lại',
      'delete_bookmark_confirm': 'Bạn có chắc chắn muốn xóa',
      'bookmark_deleted': 'Đã xóa dấu trang',
      'undo': 'Hoàn tác',
      
      // History
      'clear_history': 'Xóa lịch sử',
      'no_history': 'Chưa có lịch sử',
      'today': 'Hôm nay',
      'yesterday': 'Hôm qua',
      'this_week': 'Tuần này',
      'this_month': 'Tháng này',
      'older': 'Cũ hơn',
      'search_history': 'Tìm kiếm lịch sử',
      'delete_history_item': 'Xóa mục lịch sử',
      'history_cleared': 'Đã xóa lịch sử',
      'enable_history': 'Bật lịch sử',
      'delete_history': 'Xóa lịch sử',
      'delete_history_confirm': 'Bạn có chắc chắn muốn xóa',
      'history_deleted': 'Đã xóa lịch sử',
      'history_tip': 'MẸO: Nút lịch sử có thể được thêm vào thanh điều hướng trong cài đặt',
      'history_max_tip': 'Số lượng mục lịch sử tối đa là 100. Các mục cũ hơn sẽ tự động bị xóa khi đạt tới giới hạn',
      'days_ago': ' ngày trước',
      'hours_ago': ' giờ trước',
      'minutes_ago': ' phút trước',
      'just_now': 'Vừa xong',
      
      // Downloads
      'download': 'Tải xuống',
      'downloading': 'Đang tải xuống',
      'download_complete': 'Tải xuống hoàn tất',
      'download_failed': 'Tải xuống thất bại',
      'download_cancelled': 'Đã hủy tải xuống',
      'pause_download': 'Tạm dừng tải xuống',
      'resume_download': 'Tiếp tục tải xuống',
      'cancel_download': 'Hủy tải xuống',
      'open_file': 'Mở tệp',
      'delete_download': 'Xóa tải xuống',
      'no_downloads': 'Chưa có tải xuống nào',
      'clear_all_downloads': 'Xóa tất cả tải xuống',
      'clear_all_downloads_confirm': 'Bạn có chắc chắn muốn xóa tất cả tải xuống? Hành động này không thể hoàn tác.',
      'files_download_appear': 'Các tệp bạn tải xuống sẽ xuất hiện ở đây',
      'loading_downloads': 'Đang tải danh sách...',
      'error_loading_downloads': 'Lỗi khi tải danh sách',
      'retry': 'Thử lại',
      'pending': 'Chờ xử lý',
      'completed': 'Hoàn thành',
      'failed': 'Thất bại',
      'paused': 'Đã tạm dừng',
      'pause': 'Tạm dừng',
      'resume': 'Tiếp tục',
      'options': 'Tùy chọn',
      'clear_all_downloads_tooltip': 'Xóa tất cả tải xuống',
      
      // Tabs
      'locked_tab': 'Tab đã khóa',
      'unlock_tab': 'Mở khóa tab',
      'lock_tab': 'Khóa tab',
      'close_all_tabs': 'Đóng tất cả',
      'no_tabs': 'Không có tab nào',
      
      // Theme
      'light_mode': 'Chế độ sáng',
      'dark_mode': 'Chế độ tối',
      'auto_mode': 'Tự động',
      'system_default': 'Mặc định hệ thống',
      'theme_color': 'Màu giao diện',
      'solid_theme': 'Giao diện đặc',
      
      // Search Engines
      'google': 'Google',
      'bing': 'Bing',
      'yahoo': 'Yahoo',
      'duckduckgo': 'DuckDuckGo',
      'select_search_engine': 'Chọn công cụ tìm kiếm',
      
      // Messages & Alerts
      'error': 'Lỗi',
      'success': 'Thành công',
      'warning': 'Cảnh báo',
      'info': 'Thông tin',
      'no_internet': 'Không có kết nối internet',
      'loading': 'Đang tải...',
      'please_wait': 'Vui lòng đợi...',
      'are_you_sure': 'Bạn có chắc chắn?',
      'cannot_undo': 'Hành động này không thể hoàn tác.',
      'delete_all_confirmation': 'Bạn có chắc chắn muốn xóa tất cả dữ liệu?',
      'language_changed': 'Đã thay đổi ngôn ngữ thành công',
      
      // Privacy & Security
      'clear_cache': 'Xóa bộ nhớ đệm',
      'clear_cookies': 'Xóa cookies',
      'clear_browsing_data': 'Xóa dữ liệu duyệt web',
      'cache_cleared': 'Đã xóa bộ nhớ đệm',
      'cookies_cleared': 'Đã xóa cookies',
      
      // Share
      'share_url': 'Chia sẻ URL',
      'share_via': 'Chia sẻ qua',
      'copied_to_clipboard': 'Đã sao chép vào clipboard',
      
      // Other
      'version': 'Phiên bản',
      'about': 'Giới thiệu',
      'help': 'Trợ giúp',
      'feedback': 'Phản hồi',
      'rate_app': 'Đánh giá ứng dụng',
      'privacy_policy': 'Chính sách bảo mật',
      'terms_of_service': 'Điều khoản dịch vụ',
      
      // Settings Page Additional Keys
      'search_engine_description': 'Được sử dụng cho các từ khóa tìm kiếm nhập vào thanh địa chỉ',
      'request_desktop_description': 'Các trang web video như YouTube thường hoạt động tốt hơn ở chế độ máy tính về mặt Hình trong Hình và phát nhạc khi khóa thiết bị. Tuy nhiên, không phải tất cả các trang web đều hoạt động giống nhau, bạn có thể thử bật và tắt công tắc này để có kết quả tốt nhất.',
      'delete_all_data_description': 'Xóa tất cả dữ liệu đã lưu ngoại trừ dấu trang và cài đặt.',
      'delete_all_data_question': 'Xóa tất cả dữ liệu?',
      'delete_all_data_confirm': 'Bạn có chắc chắn muốn xóa tất cả dữ liệu đã lưu?',
      'no': 'Không',
      'yes': 'Có',
      'all_data_deleted': 'Đã xóa tất cả dữ liệu',
      'delete_failed': 'Xóa thất bại',
      'share_this_app': 'Chia sẻ ứng dụng này',
      'rate_this_app': 'Đánh giá ứng dụng này',
      'send_feedback': 'Gửi phản hồi',
      'find_us_on_twitter': 'Tìm chúng tôi trên Twitter',
      'find_us_on_reddit': 'Tìm chúng tôi trên Reddit',
      'could_not_open_app_store': 'Không thể mở cửa hàng ứng dụng',
      'no_email_app': 'Không tìm thấy ứng dụng email. Vui lòng cài đặt ứng dụng email.',
      'could_not_open_email': 'Không thể mở ứng dụng email',
      'could_not_open_twitter': 'Không thể mở Twitter',
      'could_not_open_reddit': 'Không thể mở Reddit',
      'support_code': 'Mã hỗ trợ',
      'support_code_copied': 'Đã sao chép mã hỗ trợ vào clipboard',
      'home_page': 'Trang chủ',
      'tap_to_set_homepage': 'Nhấn để đặt URL trang chủ',
      'reset_to_default': 'Đặt lại mặc định',
      'set_to_google': 'Đặt thành Google',
      'homepage_reset': 'Đã đặt lại trang chủ về Google',
      'homepage_updated': 'Đã cập nhật trang chủ thành công!',
      'no_bookmarks_count': 'Chưa có dấu trang',
      'bookmark_singular': 'dấu trang',
      'bookmarks_plural': 'dấu trang',
      'history_disabled': 'Lịch sử đã tắt',
      'no_history_count': 'Chưa có lịch sử',
      'history_singular': 'mục lịch sử',
      'history_plural': 'mục lịch sử',
      'error_loading_bookmarks': 'Lỗi khi tải dấu trang',
      'error_loading_history': 'Lỗi khi tải lịch sử',
      
      // Custom Button Bar Screen
      'customize_bars_buttons': 'Tùy chỉnh thanh công cụ và nút',
      'navigation_bar_buttons': 'NÚT THANH ĐIỀU HƯỚNG',
      'show_home_button': 'Hiển thị nút Trang chủ',
      'show_bookmarks_button': 'Hiển thị nút Dấu trang',
      'show_history_button': 'Hiển thị nút Lịch sử',
      'show_reload_button': 'Hiển thị nút Tải lại',
      'show_desktop_website_button': 'Hiển thị nút Trang web Máy tính',
      'show_share_button': 'Hiển thị nút Chia sẻ',
      'show_downloads_button': 'Hiển thị nút Tải xuống',
      'buttons_in_options_menu': 'Khi ẩn, các nút sẽ xuất hiện trong menu tùy chọn.',
      'full_screen_button': 'NÚT TOÀN MÀN HÌNH',
      'hide_full_screen_button': 'Ẩn nút Toàn màn hình',
      'smaller_full_screen_button': 'Nút Toàn màn hình nhỏ hơn',
      'place_at_the_top': 'Đặt ở trên cùng',
      'place_on_the_left': 'Đặt ở bên trái',
      'portrait_mode': 'CHẾ ĐỘ CHIỀU DỌC',
      'swap_bar_positions': 'Hoán đổi vị trí thanh công cụ',
      'show_address_bar': 'Hiển thị thanh địa chỉ',
      'show_zoom_bar': 'Hiển thị thanh zoom',
      
      // Theme Custom Screen
      'dynamic_themes': 'Giao diện động',
      'theme_auto_change_description': 'Độ sáng của giao diện tự động thay đổi theo cài đặt sáng/tối của hệ thống.',
      'solid_themes': 'Giao diện đơn sắc',
      'auto_dark_mode': 'Chế độ tối tự động',
      'auto_dark_mode_description': 'Chế độ tối theo thời gian mặt trời lặn',
      'current_mode': 'Hiện tại',
      'mode': 'chế độ',
      'sunrise': 'Bình minh',
      'sunset': 'Hoàng hôn',
      'next_switch_in': 'Chuyển đổi tiếp theo sau',
      'manual_theme_selection': 'Chọn giao diện thủ công',
      'follow_system_setting': 'Theo cài đặt hệ thống',
      'always_light_theme': 'Luôn dùng giao diện sáng',
      'always_dark_theme': 'Luôn dùng giao diện tối',
      'theme_blue': 'Xanh dương',
      'theme_orange': 'Cam',
      'theme_green': 'Xanh lá',
      'theme_purple': 'Tím',
      'theme_red': 'Đỏ',
      'theme_teal': 'Xanh ngọc',
      'theme_indigo': 'Chàm',
      'theme_yellow': 'Vàng',
      'solid_blue': 'Xanh dương đơn sắc',
      'solid_orange': 'Cam đơn sắc',
      'solid_green': 'Xanh lá đơn sắc',
      'solid_purple': 'Tím đơn sắc',
      'solid_pink': 'Hồng đơn sắc',
      'solid_spring': 'Xuân đơn sắc',
      'solid_theme_changed': 'Đã chuyển giao diện đơn sắc sang',
      
      // Select App Icon Screen
      'error_prefix': 'Lỗi',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Convenience getters for common translations
  // Settings
  String get setting => translate('setting');
  String get themes => translate('themes');
  String get themeDescription => translate('theme_description');
  String get appIcon => translate('app_icon');
  String get searchEngine => translate('search_engine');
  String get requestDesktopWebsite => translate('request_desktop_website');
  String get customBarButton => translate('custom_bar_button');
  String get languageSettings => translate('language_settings');
  String get deleteAllData => translate('delete_all_data');
  String get shareApp => translate('share_app');
  String get otherSettings => translate('other_settings');
  String get editHomepageUrl => translate('edit_homepage_url');
  String get restoreTabsStartup => translate('restore_tabs_startup');
  String get restoreTabsDescription => translate('restore_tabs_description');
  String get allowPopups => translate('allow_popups');
  String get popupsAllowedDescription => translate('popups_allowed_description');
  String get popupsBlockedDescription => translate('popups_blocked_description');
  
  // Language
  String get selectLanguage => translate('select_language');
  String get languageDescription => translate('language_description');
  String get english => translate('english');
  String get vietnamese => translate('vietnamese');
  String get currentLanguage => translate('current_language');
  
  // Common
  String get close => translate('close');
  String get cancel => translate('cancel');
  String get ok => translate('ok');
  String get save => translate('save');
  String get delete => translate('delete');
  String get confirm => translate('confirm');
  String get search => translate('search');
  String get clear => translate('clear');
  String get done => translate('done');
  String get edit => translate('edit');
  String get add => translate('add');
  String get remove => translate('remove');
  String get share => translate('share');
  String get copy => translate('copy');
  String get paste => translate('paste');
  String get cut => translate('cut');
  String get selectAll => translate('select_all');
  
  // Homepage
  String get homepage => translate('homepage');
  String get bookmarks => translate('bookmarks');
  String get history => translate('history');
  String get downloads => translate('downloads');
  String get tabs => translate('tabs');
  String get setAsHomepage => translate('set_as_homepage');
  String get removeHomepage => translate('remove_homepage');
  
  // Browser
  String get newTab => translate('new_tab');
  String get closeTab => translate('close_tab');
  String get refresh => translate('refresh');
  String get forward => translate('forward');
  String get back => translate('back');
  String get stop => translate('stop');
  String get reload => translate('reload');
  String get goTo => translate('go_to');
  String get searchOrUrl => translate('search_or_url');
  String get desktopSite => translate('desktop_site');
  String get mobileSite => translate('mobile_site');
  String get goToHomepage => translate('go_to_homepage');
  String get viewBookmarks => translate('view_bookmarks');
  String get viewHistory => translate('view_history');
  String get reloadPage => translate('reload_page');
  String get toggleFullscreen => translate('toggle_fullscreen');
  String get switchToDesktop => translate('switch_to_desktop');
  String get switchToMobile => translate('switch_to_mobile');
  String get shareThisPage => translate('share_this_page');
  String get addToBookmarks => translate('add_to_bookmarks');
  String get openInChrome => translate('open_in_chrome');
  String get openInSafari => translate('open_in_safari');
  String get openInEdge => translate('open_in_edge');
  String get openInBrowser => translate('open_in_browser');
  String get bookmarkedTitle => translate('bookmarked_title');
  String get cannotSaveEmptyUrl => translate('cannot_save_empty_url');
  String get setHomepageSuccess => translate('set_homepage_success');
  String get errorSavingHomepage => translate('error_saving_homepage');
  String get cannotOpenUrl => translate('cannot_open_url');
  
  // Bookmarks
  String get addBookmark => translate('add_bookmark');
  String get editBookmark => translate('edit_bookmark');
  String get deleteBookmark => translate('delete_bookmark');
  String get bookmarkAdded => translate('bookmark_added');
  String get bookmarkRemoved => translate('bookmark_removed');
  String get noBookmarks => translate('no_bookmarks');
  String get bookmarkTitle => translate('bookmark_title');
  String get bookmarkUrl => translate('bookmark_url');
  String get allBookmarks => translate('all_bookmarks');
  String get clearAllBookmarks => translate('clear_all_bookmarks');
  String get addCurrentPage => translate('add_current_page');
  String get deleteAllBookmarks => translate('delete_all_bookmarks');
  String get pleaseEnterTitle => translate('please_enter_title');
  String get pleaseEnterUrl => translate('please_enter_url');
  String get dragToReorder => translate('drag_to_reorder');
  String get deleteBookmarkConfirm => translate('delete_bookmark_confirm');
  String get bookmarkDeleted => translate('bookmark_deleted');
  String get undo => translate('undo');
  
  // History
  String get clearHistory => translate('clear_history');
  String get noHistory => translate('no_history');
  String get today => translate('today');
  String get yesterday => translate('yesterday');
  String get thisWeek => translate('this_week');
  String get thisMonth => translate('this_month');
  String get older => translate('older');
  String get searchHistory => translate('search_history');
  String get deleteHistoryItem => translate('delete_history_item');
  String get historyCleared => translate('history_cleared');
  String get enableHistory => translate('enable_history');
  String get deleteHistory => translate('delete_history');
  String get deleteHistoryConfirm => translate('delete_history_confirm');
  String get historyDeleted => translate('history_deleted');
  String get historyTip => translate('history_tip');
  String get historyMaxTip => translate('history_max_tip');
  String get daysAgo => translate('days_ago');
  String get hoursAgo => translate('hours_ago');
  String get minutesAgo => translate('minutes_ago');
  String get justNow => translate('just_now');
  
  // Downloads
  String get download => translate('download');
  String get downloading => translate('downloading');
  String get downloadComplete => translate('download_complete');
  String get downloadFailed => translate('download_failed');
  String get downloadCancelled => translate('download_cancelled');
  String get pauseDownload => translate('pause_download');
  String get resumeDownload => translate('resume_download');
  String get cancelDownload => translate('cancel_download');
  String get openFile => translate('open_file');
  String get deleteDownload => translate('delete_download');
  String get noDownloads => translate('no_downloads');
  String get clearAllDownloads => translate('clear_all_downloads');
  String get clearAllDownloadsConfirm => translate('clear_all_downloads_confirm');
  String get filesDownloadAppear => translate('files_download_appear');
  String get loadingDownloads => translate('loading_downloads');
  String get errorLoadingDownloads => translate('error_loading_downloads');
  String get retry => translate('retry');
  String get pending => translate('pending');
  String get completed => translate('completed');
  String get failed => translate('failed');
  String get paused => translate('paused');
  String get pause => translate('pause');
  String get resume => translate('resume');
  String get options => translate('options');
  String get clearAllDownloadsTooltip => translate('clear_all_downloads_tooltip');
  
  // Tabs
  String get lockedTab => translate('locked_tab');
  String get unlockTab => translate('unlock_tab');
  String get lockTab => translate('lock_tab');
  String get closeAllTabs => translate('close_all_tabs');
  String get noTabs => translate('no_tabs');
  
  // Theme
  String get lightMode => translate('light_mode');
  String get darkMode => translate('dark_mode');
  String get autoMode => translate('auto_mode');
  String get systemDefault => translate('system_default');
  String get themeColor => translate('theme_color');
  String get solidTheme => translate('solid_theme');
  
  // Search Engines
  String get google => translate('google');
  String get bing => translate('bing');
  String get yahoo => translate('yahoo');
  String get duckduckgo => translate('duckduckgo');
  String get selectSearchEngine => translate('select_search_engine');
  
  // Messages & Alerts
  String get error => translate('error');
  String get success => translate('success');
  String get warning => translate('warning');
  String get info => translate('info');
  String get noInternet => translate('no_internet');
  String get loading => translate('loading');
  String get pleaseWait => translate('please_wait');
  String get areYouSure => translate('are_you_sure');
  String get cannotUndo => translate('cannot_undo');
  String get deleteAllConfirmation => translate('delete_all_confirmation');
  String get languageChanged => translate('language_changed');
  
  // Privacy & Security
  String get clearCache => translate('clear_cache');
  String get clearCookies => translate('clear_cookies');
  String get clearBrowsingData => translate('clear_browsing_data');
  String get cacheCleared => translate('cache_cleared');
  String get cookiesCleared => translate('cookies_cleared');
  
  // Share
  String get shareUrl => translate('share_url');
  String get shareVia => translate('share_via');
  String get copiedToClipboard => translate('copied_to_clipboard');
  
  // Other
  String get version => translate('version');
  String get about => translate('about');
  String get help => translate('help');
  String get feedback => translate('feedback');
  String get rateApp => translate('rate_app');
  String get privacyPolicy => translate('privacy_policy');
  String get termsOfService => translate('terms_of_service');
  
  // Settings Page Additional Getters
  String get searchEngineDescription => translate('search_engine_description');
  String get requestDesktopDescription => translate('request_desktop_description');
  String get deleteAllDataDescription => translate('delete_all_data_description');
  String get deleteAllDataQuestion => translate('delete_all_data_question');
  String get deleteAllDataConfirm => translate('delete_all_data_confirm');
  String get no => translate('no');
  String get yes => translate('yes');
  String get allDataDeleted => translate('all_data_deleted');
  String get deleteFailed => translate('delete_failed');
  String get shareThisApp => translate('share_this_app');
  String get rateThisApp => translate('rate_this_app');
  String get sendFeedback => translate('send_feedback');
  String get findUsOnTwitter => translate('find_us_on_twitter');
  String get findUsOnReddit => translate('find_us_on_reddit');
  String get couldNotOpenAppStore => translate('could_not_open_app_store');
  String get noEmailApp => translate('no_email_app');
  String get couldNotOpenEmail => translate('could_not_open_email');
  String get couldNotOpenTwitter => translate('could_not_open_twitter');
  String get couldNotOpenReddit => translate('could_not_open_reddit');
  String get supportCode => translate('support_code');
  String get supportCodeCopied => translate('support_code_copied');
  String get homePage => translate('home_page');
  String get tapToSetHomepage => translate('tap_to_set_homepage');
  String get resetToDefault => translate('reset_to_default');
  String get setToGoogle => translate('set_to_google');
  String get homepageReset => translate('homepage_reset');
  String get homepageUpdated => translate('homepage_updated');
  String get noBookmarksCount => translate('no_bookmarks_count');
  String get bookmarkSingular => translate('bookmark_singular');
  String get bookmarksPlural => translate('bookmarks_plural');
  String get historyDisabled => translate('history_disabled');
  String get noHistoryCount => translate('no_history_count');
  String get historySingular => translate('history_singular');
  String get historyPlural => translate('history_plural');
  String get errorLoadingBookmarks => translate('error_loading_bookmarks');
  String get errorLoadingHistory => translate('error_loading_history');
  
  // Custom Button Bar Screen
  String get customizeBarsButtons => translate('customize_bars_buttons');
  String get navigationBarButtons => translate('navigation_bar_buttons');
  String get showHomeButton => translate('show_home_button');
  String get showBookmarksButton => translate('show_bookmarks_button');
  String get showHistoryButton => translate('show_history_button');
  String get showReloadButton => translate('show_reload_button');
  String get showDesktopWebsiteButton => translate('show_desktop_website_button');
  String get showShareButton => translate('show_share_button');
  String get showDownloadsButton => translate('show_downloads_button');
  String get buttonsInOptionsMenu => translate('buttons_in_options_menu');
  String get fullScreenButton => translate('full_screen_button');
  String get hideFullScreenButton => translate('hide_full_screen_button');
  String get smallerFullScreenButton => translate('smaller_full_screen_button');
  String get placeAtTheTop => translate('place_at_the_top');
  String get placeOnTheLeft => translate('place_on_the_left');
  String get portraitMode => translate('portrait_mode');
  String get swapBarPositions => translate('swap_bar_positions');
  String get showAddressBar => translate('show_address_bar');
  String get showZoomBar => translate('show_zoom_bar');
  
  // Theme Custom Screen
  String get dynamicThemes => translate('dynamic_themes');
  String get themeAutoChangeDescription => translate('theme_auto_change_description');
  String get solidThemes => translate('solid_themes');
  String get autoDarkMode => translate('auto_dark_mode');
  String get autoDarkModeDescription => translate('auto_dark_mode_description');
  String get currentMode => translate('current_mode');
  String get mode => translate('mode');
  String get sunrise => translate('sunrise');
  String get sunset => translate('sunset');
  String get nextSwitchIn => translate('next_switch_in');
  String get manualThemeSelection => translate('manual_theme_selection');
  String get followSystemSetting => translate('follow_system_setting');
  String get alwaysLightTheme => translate('always_light_theme');
  String get alwaysDarkTheme => translate('always_dark_theme');
  String get themeBlue => translate('theme_blue');
  String get themeOrange => translate('theme_orange');
  String get themeGreen => translate('theme_green');
  String get themePurple => translate('theme_purple');
  String get themeRed => translate('theme_red');
  String get themeTeal => translate('theme_teal');
  String get themeIndigo => translate('theme_indigo');
  String get themeYellow => translate('theme_yellow');
  String get solidBlue => translate('solid_blue');
  String get solidOrange => translate('solid_orange');
  String get solidGreen => translate('solid_green');
  String get solidPurple => translate('solid_purple');
  String get solidPink => translate('solid_pink');
  String get solidSpring => translate('solid_spring');
  String get solidThemeChanged => translate('solid_theme_changed');
  
  // Select App Icon Screen
  String get errorPrefix => translate('error_prefix');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'vi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
