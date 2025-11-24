import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return localizations ?? AppLocalizations(const Locale('en'));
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
      'baidu': 'Baidu',
      'ecosia': 'Ecosia',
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
      
      // App Icon Names
      'icon_default': 'Default',
      'icon_grey': 'Grey',
      'icon_blue': 'Blue',
      'icon_green': 'Green',
      'icon_green_blue': 'GreenBlue',
      'icon_pink_purple': 'PinkPurple',
      'icon_red_orange': 'Red-Orange',
      'icon_yellow_green': 'YellowGreen',
      'icon_yellow_white': 'YellowWhite',
      
      // Select App Icon Screen
      'error_prefix': 'Error',
    },
    'vi': {
      // Cài đặt
'setting': 'Cài đặt',
'themes': 'Chủ đề',
'theme_description': 'Chọn chế độ chủ đề và cài đặt chế độ tối tự động.',
'app_icon': 'Biểu tượng ứng dụng',
'search_engine': 'Công cụ tìm kiếm',
'request_desktop_website': 'Yêu cầu trang web máy tính',
'custom_bar_button': 'Tùy chỉnh thanh và nút',
'language_settings': 'Cài đặt ngôn ngữ',
'delete_all_data': 'Xóa tất cả dữ liệu',
'share_app': 'Chia sẻ ứng dụng',
'other_settings': 'Cài đặt khác',
'upgrade_to_pro': 'Nâng cấp lên Pro',
'our_other_apps': 'Các ứng dụng khác của chúng tôi',
'restore_tabs_startup': 'Khôi phục các tab khi khởi động',
'restore_tabs_description': 'Tự động lưu tất cả các tab đang mở và khôi phục chúng khi khởi động ứng dụng.',
'allow_popups': 'Cho phép cửa sổ bật lên',
'popups_allowed_description': 'Trang web có thể mở cửa sổ và tab mới',
'popups_blocked_description': 'Cửa sổ bật lên bị chặn. Biểu mẫu đăng nhập và thanh toán có thể không hoạt động',
'privacy_settings': 'Cài đặt quyền riêng tư',
'edit_homepage_url': 'Chỉnh sửa URL trang chủ',

// Màn hình ngôn ngữ
'select_language': 'Chọn ngôn ngữ',
'language_description': 'Chọn ngôn ngữ ưa thích của bạn cho ứng dụng.',
'english': 'Tiếng Anh',
'vietnamese': 'Tiếng Việt',
'current_language': 'Ngôn ngữ hiện tại',

// Chung
'close': 'Đóng',
'cancel': 'Hủy',
'ok': 'OK',
'save': 'Lưu',
'delete': 'Xóa',
'confirm': 'Xác nhận',
'search': 'Tìm kiếm',
'clear': 'Xóa',
'done': 'Xong',
'edit': 'Sửa',
'add': 'Thêm',
'remove': 'Xóa',
'share': 'Chia sẻ',
'copy': 'Sao chép',
'paste': 'Dán',
'cut': 'Cắt',
'select_all': 'Chọn tất cả',

// Trang chủ
'homepage': 'Trang chủ',
'bookmarks': 'Dấu trang',
'history': 'Lịch sử',
'downloads': 'Tải xuống',
'tabs': 'Các tab',
'set_as_homepage': 'Đặt làm trang chủ',
'remove_homepage': 'Xóa trang chủ',

// Trình duyệt
'new_tab': 'Tab mới',
'close_tab': 'Đóng tab',
'refresh': 'Làm mới',
'forward': 'Chuyển tiếp',
'back': 'Quay lại',
'stop': 'Dừng',
'reload': 'Tải lại',
'go_to': 'Đi đến',
'search_or_url': 'Tìm kiếm hoặc nhập URL',
'desktop_site': 'Trang web máy tính để bàn',
'mobile_site': 'Trang web di động',
'go_to_homepage': 'Đi đến trang chủ',
'view_bookmarks': 'Xem dấu trang',
'view_history': 'Xem lịch sử',
'reload_page': 'Tải lại trang',
'toggle_fullscreen': 'Chuyển đổi toàn màn hình',
'switch_to_desktop': 'Chuyển sang trang web máy tính',
'switch_to_mobile': 'Chuyển sang trang web di động',
'share_this_page': 'Chia sẻ trang này',
'add_to_bookmarks': 'Thêm vào dấu trang',
'open_in_chrome': 'Mở bằng Chrome',
'open_in_safari': 'Mở bằng Safari',
'open_in_edge': 'Mở bằng Edge',
'open_in_browser': 'Mở bằng trình duyệt',
'bookmarked_title': 'Đã đánh dấu trang',
'cannot_save_empty_url': 'Không thể lưu: URL trống',
'set_homepage_success': 'Đặt làm trang chủ thành công',
'error_saving_homepage': 'Lỗi khi lưu trang chủ',
'cannot_open_url': 'Không thể mở',
// Dấu trang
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

// Lịch sử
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
'history_tip': 'MẸO: Nút lịch sử có thể được thêm vào thanh điều hướng trong phần cài đặt',
'history_max_tip': 'Số lượng mục lịch sử tối đa là 100. Các mục cũ hơn sẽ bắt đầu tự động bị xóa khi đạt tối đa',
'days_ago': 'ngày trước',
'hours_ago': 'giờ trước',
'minutes_ago': 'phút trước',
'just_now': 'Vừa xong',

// Tải xuống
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
'clear_all_downloads_confirm': 'Bạn có chắc chắn muốn xóa tất cả các tệp đã tải xuống không? Hành động này không thể hoàn tác.',
'files_download_appear': 'Tệp bạn tải xuống sẽ xuất hiện ở đây',
'loading_downloads': 'Đang tải các tệp đã tải xuống...',
'error_loading_downloads': 'Lỗi khi tải các tệp đã tải xuống',
'retry': 'Thử lại',
'pending': 'Đang chờ',
'completed': 'Đã hoàn tất',
'failed': 'Thất bại',
'paused': 'Đã tạm dừng',
'pause': 'Tạm dừng',
'resume': 'Tiếp tục',
'options': 'Tùy chọn',
'clear_all_downloads_tooltip': 'Xóa tất cả tải xuống',

// Các tab
'locked_tab': 'Tab đã khóa',
'unlock_tab': 'Mở khóa tab',
'lock_tab': 'Khóa tab',
'close_all_tabs': 'Đóng tất cả',
'no_tabs': 'Không có tab nào đang mở',

// Chủ đề
'light_mode': 'Chế độ sáng',
'dark_mode': 'Chế độ tối',
'auto_mode': 'Chế độ tự động',
'system_default': 'Mặc định hệ thống',
'theme_color': 'Màu chủ đề',
'solid_theme': 'Chủ đề màu trơn',

// Công cụ tìm kiếm
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Chọn công cụ tìm kiếm',

// Tin nhắn & Cảnh báo
'error': 'Lỗi',
'success': 'Thành công',
'warning': 'Cảnh báo',
'info': 'Thông tin',
'no_internet': 'Không có kết nối internet',
'loading': 'Đang tải...',
'please_wait': 'Vui lòng chờ...',
'are_you_sure': 'Bạn có chắc chắn không?',
'cannot_undo': 'Hành động này không thể hoàn tác.',
'delete_all_confirmation': 'Bạn có chắc chắn muốn xóa tất cả dữ liệu không?',
'language_changed': 'Đã đổi ngôn ngữ thành công',

// Quyền riêng tư & Bảo mật
'clear_cache': 'Xóa bộ nhớ đệm',
'clear_cookies': 'Xóa cookie',
'clear_browsing_data': 'Xóa dữ liệu duyệt web',
'cache_cleared': 'Đã xóa bộ nhớ đệm',
'cookies_cleared': 'Đã xóa cookie',

// Chia sẻ
'share_url': 'Chia sẻ URL',
'share_via': 'Chia sẻ qua',
'copied_to_clipboard': 'Đã sao chép vào bảng nhớ tạm',

// Khác
'version': 'Phiên bản',
'about': 'Giới thiệu',
'help': 'Trợ giúp',
'feedback': 'Phản hồi',
'rate_app': 'Đánh giá ứng dụng',
'privacy_policy': 'Chính sách quyền riêng tư',
'terms_of_service': 'Điều khoản dịch vụ',

// Khóa bổ sung trang Cài đặt
'search_engine_description': 'Được sử dụng cho các cụm từ tìm kiếm được nhập trong thanh địa chỉ',
'request_desktop_description': 'Các trang web video như YouTube thường hoạt động tốt hơn ở chế độ máy tính để bàn về tính năng Ảnh trong ảnh và phát nhạc khi thiết bị bị khóa. Tuy nhiên, không phải tất cả các trang web đều hoạt động giống nhau, bạn có thể thử bật và tắt công tắc này để có kết quả tốt nhất.',
'delete_all_data_description': 'Xóa tất cả dữ liệu đã lưu ngoại trừ dấu trang và cài đặt.',
'delete_all_data_question': 'Xóa tất cả dữ liệu?',
'delete_all_data_confirm': 'Bạn có chắc chắn muốn xóa tất cả dữ liệu đã lưu không?',
'no': 'Không',
'yes': 'Có',
'all_data_deleted': 'Tất cả dữ liệu đã bị xóa',
'delete_failed': 'Xóa thất bại',
'share_this_app': 'Chia sẻ ứng dụng này',
'rate_this_app': 'Đánh giá ứng dụng này',
'send_feedback': 'Gửi phản hồi',
'find_us_on_twitter': 'Tìm chúng tôi trên Twitter',
'find_us_on_reddit': 'Tìm chúng tôi trên Reddit',
'could_not_open_app_store': 'Không thể mở cửa hàng ứng dụng',
'no_email_app': 'Không tìm thấy ứng dụng email. Vui lòng cài đặt một ứng dụng email.',
'could_not_open_email': 'Không thể mở ứng dụng email',
'could_not_open_twitter': 'Không thể mở Twitter',
'could_not_open_reddit': 'Không thể mở Reddit',
'support_code': 'Mã hỗ trợ',
'support_code_copied': 'Đã sao chép mã hỗ trợ vào bảng nhớ tạm',
'home_page': 'Trang chủ',
'tap_to_set_homepage': 'Chạm để đặt URL trang chủ',
'reset_to_default': 'Đặt lại về mặc định',
'set_to_google': 'Đặt thành Google',
'homepage_reset': 'Đã đặt lại trang chủ thành Google',
'homepage_updated': 'Đã cập nhật trang chủ thành công!',
'no_bookmarks_count': 'Không có dấu trang nào',
'bookmark_singular': 'dấu trang',
'bookmarks_plural': 'dấu trang',
'history_disabled': 'Lịch sử đã tắt',
'no_history_count': 'Không có lịch sử',
'history_singular': 'mục lịch sử',
'history_plural': 'mục lịch sử',
'error_loading_bookmarks': 'Lỗi khi tải dấu trang',
'error_loading_history': 'Lỗi khi tải lịch sử',
// Màn hình thanh nút tùy chỉnh
'customize_bars_buttons': 'Tùy chỉnh thanh & nút',
'navigation_bar_buttons': 'NÚT TRÊN THANH ĐIỀU HƯỚNG',
'show_home_button': 'Hiện nút trang chủ',
'show_bookmarks_button': 'Hiện nút dấu trang',
'show_history_button': 'Hiện nút lịch sử',
'show_reload_button': 'Hiện nút tải lại',
'show_desktop_website_button': 'Hiện nút trang web máy tính',
'show_share_button': 'Hiện nút chia sẻ',
'show_downloads_button': 'Hiện nút tải xuống',
'buttons_in_options_menu': 'Khi bị ẩn, các nút này sẽ xuất hiện trong menu tùy chọn.',
'full_screen_button': 'NÚT TOÀN MÀN HÌNH',
'hide_full_screen_button': 'Ẩn nút toàn màn hình',
'smaller_full_screen_button': 'Nút toàn màn hình nhỏ hơn',
'place_at_the_top': 'Đặt ở trên cùng',
'place_on_the_left': 'Đặt ở bên trái',
'portrait_mode': 'CHẾ ĐỘ DỌC',
'swap_bar_positions': 'Hoán đổi vị trí thanh',
'show_address_bar': 'Hiện thanh địa chỉ',
'show_zoom_bar': 'Hiện thanh thu phóng',

// Màn hình tùy chỉnh chủ đề
'dynamic_themes': 'Chủ đề động',
'theme_auto_change_description': 'Độ sáng chủ đề tự động thay đổi theo cài đặt sáng / tối của hệ thống.',
'solid_themes': 'Chủ đề màu trơn',
'auto_dark_mode': 'Chế độ tối tự động',
'auto_dark_mode_description': 'Chế độ tối dựa trên thời gian mặt trời lặn',
'current_mode': 'Hiện tại',
'mode': 'chế độ',
'sunrise': 'Mặt trời mọc',
'sunset': 'Mặt trời lặn',
'next_switch_in': 'Chuyển đổi tiếp theo sau',
'manual_theme_selection': 'Chọn chủ đề thủ công',
'follow_system_setting': 'Theo cài đặt hệ thống',
'always_light_theme': 'Luôn sử dụng chủ đề sáng',
'always_dark_theme': 'Luôn sử dụng chủ đề tối',
'theme_blue': 'Xanh lam',
'theme_orange': 'Cam',
'theme_green': 'Xanh lục',
'theme_purple': 'Tím',
'theme_red': 'Đỏ',
'theme_teal': 'Xanh mòng két',
'theme_indigo': 'Chàm',
'theme_yellow': 'Vàng',
'solid_blue': 'Xanh lam trơn',
'solid_orange': 'Cam trơn',
'solid_green': 'Xanh lục trơn',
'solid_purple': 'Tím trơn',
'solid_pink': 'Hồng trơn',
'solid_spring': 'Xanh lá mạ trơn',
'solid_theme_changed': 'Đã đổi chủ đề màu trơn thành',

// Tên biểu tượng ứng dụng
'icon_default': 'Mặc định',
'icon_grey': 'Xám',
'icon_blue': 'Xanh lam',
'icon_green': 'Xanh lục',
'icon_green_blue': 'Xanh lục-lam',
'icon_pink_purple': 'Hồng-Tím',
'icon_red_orange': 'Đỏ-Cam',
'icon_yellow_green': 'Vàng-Xanh lục',
'icon_yellow_white': 'Vàng-Trắng',

// Chọn màn hình biểu tượng ứng dụng
'error_prefix': 'Lỗi'




    },
    'zh': {
      // 设置
'setting': '设置',
'themes': '主题',
'theme_description': '选择主题模式和自动深色模式设置。',
'app_icon': '应用图标',
'search_engine': '搜索引擎',
'request_desktop_website': '请求桌面网站',
'custom_bar_button': '自定义栏和按钮',
'language_settings': '语言设置',
'delete_all_data': '删除所有数据',
'share_app': '分享应用',
'other_settings': '其他设置',
'upgrade_to_pro': '升级到专业版',
'our_other_apps': '我们的其他应用',
'restore_tabs_startup': '启动时恢复标签页',
'restore_tabs_description': '自动保存所有打开的标签页，并在应用启动时恢复。',
'allow_popups': '允许弹窗',
'popups_allowed_description': '网站可以打开新窗口和标签页',
'popups_blocked_description': '弹窗已被阻止。登录和支付表单可能无法正常工作',
'privacy_settings': '隐私设置',
'edit_homepage_url': '编辑主页URL',

// 语言屏幕
'select_language': '选择语言',
'language_description': '为应用选择您喜欢的语言。',
'english': '英语',
'vietnamese': '越南语',
'current_language': '当前语言',

// 通用
'close': '关闭',
'cancel': '取消',
'ok': '确定',
'save': '保存',
'delete': '删除',
'confirm': '确认',
'search': '搜索',
'clear': '清除',
'done': '完成',
'edit': '编辑',
'add': '添加',
'remove': '移除',
'share': '分享',
'copy': '复制',
'paste': '粘贴',
'cut': '剪切',
'select_all': '全选',

// 主页
'homepage': '主页',
'bookmarks': '书签',
'history': '历史记录',
'downloads': '下载',
'tabs': '标签页',
'set_as_homepage': '设为主页',
'remove_homepage': '移除主页',

// 浏览器
'new_tab': '新标签页',
'close_tab': '关闭标签页',
'refresh': '刷新',
'forward': '前进',
'back': '后退',
'stop': '停止',
'reload': '重新加载',
'go_to': '前往',
'search_or_url': '搜索或输入网址',
'desktop_site': '桌面网站',
'mobile_site': '移动网站',
'go_to_homepage': '前往主页',
'view_bookmarks': '查看书签',
'view_history': '查看历史记录',
'reload_page': '重新加载页面',
'toggle_fullscreen': '切换全屏',
'switch_to_desktop': '切换到桌面网站',
'switch_to_mobile': '切换到移动网站',
'share_this_page': '分享此页面',
'add_to_bookmarks': '添加到书签',
'open_in_chrome': '在 Chrome 中打开',
'open_in_safari': '在 Safari 中打开',
'open_in_edge': '在 Edge 中打开',
'open_in_browser': '在浏览器中打开',
'bookmarked_title': '已添加书签',
'cannot_save_empty_url': '无法保存：URL为空',
'set_homepage_success': '成功设为主页',
'error_saving_homepage': '保存主页出错',
'cannot_open_url': '无法打开',

// 书签
'add_bookmark': '添加书签',
'edit_bookmark': '编辑书签',
'delete_bookmark': '删除书签',
'bookmark_added': '书签已添加',
'bookmark_removed': '书签已移除',
'no_bookmarks': '暂无书签',
'bookmark_title': '标题',
'bookmark_url': 'URL',
'all_bookmarks': '所有书签',
'clear_all_bookmarks': '清除所有书签',
'add_current_page': '添加当前页面',
'delete_all_bookmarks': '删除所有书签',
'please_enter_title': '请输入标题',
'please_enter_url': '请输入URL',
'drag_to_reorder': '拖动以重新排序',
'delete_bookmark_confirm': '您确定要删除吗',
'bookmark_deleted': '书签已删除',
'undo': '撤销',

// 历史记录
'clear_history': '清除历史记录',
'no_history': '暂无历史记录',
'today': '今天',
'yesterday': '昨天',
'this_week': '本周',
'this_month': '本月',
'older': '更早',
'search_history': '搜索历史记录',
'delete_history_item': '删除历史记录项',
'history_cleared': '历史记录已清除',
'enable_history': '启用历史记录',
'delete_history': '删除历史记录',
'delete_history_confirm': '您确定要删除吗',
'history_deleted': '历史记录已删除',
'history_tip': '提示：可以在设置中将历史记录按钮添加到导航栏',
'history_max_tip': '历史记录项的最大数量为100。达到最大值后，较旧的项将开始自动删除',
'days_ago': '天前',
'hours_ago': '小时前',
'minutes_ago': '分钟前',
'just_now': '刚刚',

// 下载
'download': '下载',
'downloading': '下载中',
'download_complete': '下载完成',
'download_failed': '下载失败',
'download_cancelled': '下载已取消',
'pause_download': '暂停下载',
'resume_download': '恢复下载',
'cancel_download': '取消下载',
'open_file': '打开文件',
'delete_download': '删除下载',
'no_downloads': '暂无下载',
'clear_all_downloads': '清除所有下载',
'clear_all_downloads_confirm': '您确定要移除所有下载吗？此操作无法撤销。',
'files_download_appear': '您下载的文件将显示在此处',
'loading_downloads': '正在加载下载...',
'error_loading_downloads': '加载下载出错',
'retry': '重试',
'pending': '待处理',
'completed': '已完成',
'failed': '失败',
'paused': '已暂停',
'pause': '暂停',
'resume': '恢复',
'options': '选项',
'clear_all_downloads_tooltip': '清除所有下载',

// 标签页
'locked_tab': '锁定的标签页',
'unlock_tab': '解锁标签页',
'lock_tab': '锁定标签页',
'close_all_tabs': '关闭所有',
'no_tabs': '没有打开的标签页',
// 主题
'light_mode': '浅色模式',
'dark_mode': '深色模式',
'auto_mode': '自动模式',
'system_default': '系统默认',
'theme_color': '主题颜色',
'solid_theme': '纯色主题',

// 搜索引擎
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': '百度',
'ecosia': 'Ecosia',
'select_search_engine': '选择搜索引擎',

// 消息和提醒
'error': '错误',
'success': '成功',
'warning': '警告',
'info': '信息',
'no_internet': '无网络连接',
'loading': '正在加载...',
'please_wait': '请稍候...',
'are_you_sure': '您确定吗？',
'cannot_undo': '此操作无法撤销。',
'delete_all_confirmation': '您确定要删除所有数据吗？',
'language_changed': '语言已成功更改',

// 隐私和安全
'clear_cache': '清除缓存',
'clear_cookies': '清除Cookie',
'clear_browsing_data': '清除浏览数据',
'cache_cleared': '缓存已清除',
'cookies_cleared': 'Cookie已清除',

// 分享
'share_url': '分享URL',
'share_via': '分享通过',
'copied_to_clipboard': '已复制到剪贴板',

// 其他
'version': '版本',
'about': '关于',
'help': '帮助',
'feedback': '反馈',
'rate_app': '评价应用',
'privacy_policy': '隐私政策',
'terms_of_service': '服务条款',

// 设置页面附加键
'search_engine_description': '用于地址栏中输入的搜索词',
'request_desktop_description': '像YouTube这样的视频网站在桌面模式下的画中画和锁屏播放音乐方面通常效果更好。但是，并非所有网站都以相同的方式工作，您可以尝试打开和关闭此开关以获得最佳结果。',
'delete_all_data_description': '删除除书签和设置外的所有已保存数据。',
'delete_all_data_question': '删除所有数据？',
'delete_all_data_confirm': '您确定要删除所有已保存数据吗？',
'no': '否',
'yes': '是',
'all_data_deleted': '所有数据已删除',
'delete_failed': '删除失败',
'share_this_app': '分享此应用',
'rate_this_app': '评价此应用',
'send_feedback': '发送反馈',
'find_us_on_twitter': '在 Twitter 上找到我们',
'find_us_on_reddit': '在 Reddit 上找到我们',
'could_not_open_app_store': '无法打开应用商店',
'no_email_app': '未找到电子邮件应用。请安装一个电子邮件客户端。',
'could_not_open_email': '无法打开电子邮件应用',
'could_not_open_twitter': '无法打开 Twitter',
'could_not_open_reddit': '无法打开 Reddit',
'support_code': '支持代码',
'support_code_copied': '支持代码已复制到剪贴板',
'home_page': '主页',
'tap_to_set_homepage': '点击设置主页URL',
'reset_to_default': '重置为默认',
'set_to_google': '设置为 Google',
'homepage_reset': '主页已重置为 Google',
'homepage_updated': '主页更新成功！',
'no_bookmarks_count': '无书签',
'bookmark_singular': '个书签',
'bookmarks_plural': '个书签',
'history_disabled': '历史记录已禁用',
'no_history_count': '无历史记录',
'history_singular': '条历史记录',
'history_plural': '条历史记录',
'error_loading_bookmarks': '加载书签出错',
'error_loading_history': '加载历史记录出错',

// 自定义按钮栏屏幕
'customize_bars_buttons': '自定义栏和按钮',
'navigation_bar_buttons': '导航栏按钮',
'show_home_button': '显示主页按钮',
'show_bookmarks_button': '显示书签按钮',
'show_history_button': '显示历史记录按钮',
'show_reload_button': '显示重新加载按钮',
'show_desktop_website_button': '显示桌面网站按钮',
'show_share_button': '显示分享按钮',
'show_downloads_button': '显示下载按钮',
'buttons_in_options_menu': '隐藏时，按钮会出现在选项菜单中。',
'full_screen_button': '全屏按钮',
'hide_full_screen_button': '隐藏全屏按钮',
'smaller_full_screen_button': '更小的全屏按钮',
'place_at_the_top': '放置在顶部',
'place_on_the_left': '放置在左侧',
'portrait_mode': '纵向模式',
'swap_bar_positions': '交换栏位置',
'show_address_bar': '显示地址栏',
'show_zoom_bar': '显示缩放栏',

// 主题自定义屏幕
'dynamic_themes': '动态主题',
'theme_auto_change_description': '主题亮度根据系统浅色/深色设置自动更改。',
'solid_themes': '纯色主题',
'auto_dark_mode': '自动深色模式',
'auto_dark_mode_description': '基于日落时间的深色模式',
'current_mode': '当前',
'mode': '模式',
'sunrise': '日出',
'sunset': '日落',
'next_switch_in': '下一次切换时间',
'manual_theme_selection': '手动选择主题',
'follow_system_setting': '遵循系统设置',
'always_light_theme': '始终使用浅色主题',
'always_dark_theme': '始终使用深色主题',
'theme_blue': '蓝色',
'theme_orange': '橙色',
'theme_green': '绿色',
'theme_purple': '紫色',
'theme_red': '红色',
'theme_teal': '青色',
'theme_indigo': '靛蓝色',
'theme_yellow': '黄色',
'solid_blue': '纯蓝',
'solid_orange': '纯橙',
'solid_green': '纯绿',
'solid_purple': '纯紫',
'solid_pink': '纯粉',
'solid_spring': '纯春绿',
'solid_theme_changed': '纯色主题已更改为',

// 应用图标名称
'icon_default': '默认',
'icon_grey': '灰色',
'icon_blue': '蓝色',
'icon_green': '绿色',
'icon_green_blue': '绿蓝',
'icon_pink_purple': '粉紫',
'icon_red_orange': '红橙',
'icon_yellow_green': '黄绿',
'icon_yellow_white': '黄白',

// 选择应用图标屏幕
'error_prefix': '错误'




    },
    'zh_TW': {
      // 设置
'setting': '设置',
'themes': '主题',
'theme_description': '选择主题模式和自动深色模式设置。',
'app_icon': '应用图标',
'search_engine': '搜索引擎',
'request_desktop_website': '请求电脑版网站',
'custom_bar_button': '自定义底部栏和按钮',
'language_settings': '语言设置',
'delete_all_data': '删除所有数据',
'share_app': '分享应用',
'other_settings': '其他设置',
'upgrade_to_pro': '升级专业版',
'our_other_apps': '我们的其他应用',
'restore_tabs_startup': '启动时恢复标签页',
'restore_tabs_description': '自动保存所有打开的标签页，并在应用启动时恢复。',
'allow_popups': '允许弹窗',
'popups_allowed_description': '网站可以打开新窗口和标签页',
'popups_blocked_description': '弹窗已被阻止。登录和支付表单可能无法正常工作',
'privacy_settings': '隐私设置',
'edit_homepage_url': '编辑主页URL',

// 语言屏幕
'select_language': '选择语言',
'language_description': '为应用选择您喜欢的语言。',
'english': '英文',
'vietnamese': '越南文',
'current_language': '当前语言',

// 通用
'close': '关闭',
'cancel': '取消',
'ok': '确定',
'save': '保存',
'delete': '删除',
'confirm': '确认',
'search': '搜索',
'clear': '清除',
'done': '完成',
'edit': '编辑',
'add': '添加',
'remove': '移除',
'share': '分享',
'copy': '复制',
'paste': '粘贴',
'cut': '剪切',
'select_all': '全选',

// 主页
'homepage': '主页',
'bookmarks': '书签',
'history': '历史记录',
'downloads': '下载',
'tabs': '标签页',
'set_as_homepage': '设为主页',
'remove_homepage': '移除主页',

// 浏览器
'new_tab': '新标签页',
'close_tab': '关闭标签页',
'refresh': '刷新',
'forward': '前进',
'back': '后退',
'stop': '停止',
'reload': '重新加载',
'go_to': '前往',
'search_or_url': '搜索或输入网址',
'desktop_site': '电脑版网站',
'mobile_site': '手机版网站',
'go_to_homepage': '前往主页',
'view_bookmarks': '查看书签',
'view_history': '查看历史记录',
'reload_page': '重新加载页面',
'toggle_fullscreen': '切换全屏',
'switch_to_desktop': '切换至电脑版网站',
'switch_to_mobile': '切换至手机版网站',
'share_this_page': '分享此页面',
'add_to_bookmarks': '添加到书签',
'open_in_chrome': '在 Chrome 中打开',
'open_in_safari': '在 Safari 中打开',
'open_in_edge': '在 Edge 中打开',
'open_in_browser': '在浏览器中打开',
'bookmarked_title': '已收藏',
'cannot_save_empty_url': '无法保存：URL为空',
'set_homepage_success': '成功设为主页',
'error_saving_homepage': '保存主页出错',
'cannot_open_url': '无法打开',

// 书签
'add_bookmark': '添加书签',
'edit_bookmark': '编辑书签',
'delete_bookmark': '删除书签',
'bookmark_added': '书签已添加',
'bookmark_removed': '书签已移除',
'no_bookmarks': '暂无书签',
'bookmark_title': '标题',
'bookmark_url': 'URL',
'all_bookmarks': '所有书签',
'clear_all_bookmarks': '清除所有书签',
'add_current_page': '添加当前页面',
'delete_all_bookmarks': '删除所有书签',
'please_enter_title': '请输入标题',
'please_enter_url': '请输入URL',
'drag_to_reorder': '拖动以重新排序',
'delete_bookmark_confirm': '您确定要删除吗',
'bookmark_deleted': '书签已删除',
'undo': '撤销',

// 历史记录
'clear_history': '清除历史记录',
'no_history': '暂无历史记录',
'today': '今天',
'yesterday': '昨天',
'this_week': '本周',
'this_month': '本月',
'older': '更早',
'search_history': '搜索历史记录',
'delete_history_item': '删除历史记录项',
'history_cleared': '历史记录已清除',
'enable_history': '启用历史记录',
'delete_history': '删除历史记录',
'delete_history_confirm': '您确定要删除吗',
'history_deleted': '历史记录已删除',
'history_tip': '提示：可以在设置中将历史记录按钮添加到导航栏',
'history_max_tip': '历史记录项的最大数量为100。达到最大值后，较旧的项将开始自动删除',
'days_ago': '天前',
'hours_ago': '小时前',
'minutes_ago': '分钟前',
'just_now': '刚刚',

// 下载
'download': '下载',
'downloading': '下载中',
'download_complete': '下载完成',
'download_failed': '下载失败',
'download_cancelled': '下载已取消',
'pause_download': '暂停下载',
'resume_download': '恢复下载',
'cancel_download': '取消下载',
'open_file': '打开文件',
'delete_download': '删除下载',
'no_downloads': '暂无下载',
'clear_all_downloads': '清除所有下载',
'clear_all_downloads_confirm': '您确定要移除所有下载吗？此操作无法撤销。',
'files_download_appear': '您下载的文件将显示在此处',
'loading_downloads': '正在加载下载...',
'error_loading_downloads': '加载下载出错',
'retry': '重试',
'pending': '待处理',
'completed': '已完成',
'failed': '失败',
'paused': '已暂停',
'pause': '暂停',
'resume': '恢复',
'options': '选项',
'clear_all_downloads_tooltip': '清除所有下载',

// 标签页
'locked_tab': '锁定的标签页',
'unlock_tab': '解锁标签页',
'lock_tab': '锁定标签页',
'close_all_tabs': '关闭所有',
'no_tabs': '没有打开的标签页',
// 主题
'light_mode': '浅色模式',
'dark_mode': '深色模式',
'auto_mode': '自动模式',
'system_default': '系统默认',
'theme_color': '主题颜色',
'solid_theme': '纯色主题',

// 搜索引擎
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': '百度',
'ecosia': 'Ecosia',
'select_search_engine': '选择搜索引擎',

// 消息和提醒
'error': '错误',
'success': '成功',
'warning': '警告',
'info': '信息',
'no_internet': '无网络连接',
'loading': '正在加载...',
'please_wait': '请稍候...',
'are_you_sure': '您确定吗？',
'cannot_undo': '此操作无法撤销。',
'delete_all_confirmation': '您确定要删除所有数据吗？',
'language_changed': '语言已成功更改',

// 隐私和安全
'clear_cache': '清除缓存',
'clear_cookies': '清除Cookie',
'clear_browsing_data': '清除浏览数据',
'cache_cleared': '缓存已清除',
'cookies_cleared': 'Cookie已清除',

// 分享
'share_url': '分享URL',
'share_via': '分享通过',
'copied_to_clipboard': '已复制到剪贴板',

// 其他
'version': '版本',
'about': '关于',
'help': '帮助',
'feedback': '反馈',
'rate_app': '评价应用',
'privacy_policy': '隐私政策',
'terms_of_service': '服务条款',

// 设置页面附加键
'search_engine_description': '用于地址栏中输入的搜索词',
'request_desktop_description': '像YouTube这样的视频网站在电脑版模式下的画中画和锁屏播放音乐方面通常效果更好。但是，并非所有网站都以相同的方式工作，您可以尝试打开和关闭此开关以获得最佳结果。',
'delete_all_data_description': '删除除书签和设置外的所有已保存数据。',
'delete_all_data_question': '删除所有数据？',
'delete_all_data_confirm': '您确定要删除所有已保存数据吗？',
'no': '否',
'yes': '是',
'all_data_deleted': '所有数据已删除',
'delete_failed': '删除失败',
'share_this_app': '分享此应用',
'rate_this_app': '评价此应用',
'send_feedback': '发送反馈',
'find_us_on_twitter': '在 Twitter 上找到我们',
'find_us_on_reddit': '在 Reddit 上找到我们',
'could_not_open_app_store': '无法打开应用商店',
'no_email_app': '未找到电子邮件应用。请安装一个电子邮件客户端。',
'could_not_open_email': '无法打开电子邮件应用',
'could_not_open_twitter': '无法打开 Twitter',
'could_not_open_reddit': '无法打开 Reddit',
'support_code': '支持代码',
'support_code_copied': '支持代码已复制到剪贴板',
'home_page': '主页',
'tap_to_set_homepage': '点击设置主页URL',
'reset_to_default': '重置为默认',
'set_to_google': '设置为 Google',
'homepage_reset': '主页已重置为 Google',
'homepage_updated': '主页更新成功！',
'no_bookmarks_count': '无书签',
'bookmark_singular': '个书签',
'bookmarks_plural': '个书签',
'history_disabled': '历史记录已禁用',
'no_history_count': '无历史记录',
'history_singular': '条历史记录',
'history_plural': '条历史记录',
'error_loading_bookmarks': '加载书签出错',
'error_loading_history': '加载历史记录出错',

// 自定义底部栏屏幕
'customize_bars_buttons': '自定义底部栏和按钮',
'navigation_bar_buttons': '导航栏按钮',
'show_home_button': '显示主页按钮',
'show_bookmarks_button': '显示书签按钮',
'show_history_button': '显示历史记录按钮',
'show_reload_button': '显示重新加载按钮',
'show_desktop_website_button': '显示电脑版网站按钮',
'show_share_button': '显示分享按钮',
'show_downloads_button': '显示下载按钮',
'buttons_in_options_menu': '隐藏时，按钮会出现在选项菜单中。',
'full_screen_button': '全屏按钮',
'hide_full_screen_button': '隐藏全屏按钮',
'smaller_full_screen_button': '更小的全屏按钮',
'place_at_the_top': '放置在顶部',
'place_on_the_left': '放置在左侧',
'portrait_mode': '纵向模式',
'swap_bar_positions': '交换栏位置',
'show_address_bar': '显示地址栏',
'show_zoom_bar': '显示缩放栏',

// 主题自定义屏幕
'dynamic_themes': '动态主题',
'theme_auto_change_description': '主题亮度根据系统浅色/深色设置自动更改。',
'solid_themes': '纯色主题',
'auto_dark_mode': '自动深色模式',
'auto_dark_mode_description': '基于日落时间的深色模式',
'current_mode': '当前',
'mode': '模式',
'sunrise': '日出',
'sunset': '日落',
'next_switch_in': '下一次切换时间',
'manual_theme_selection': '手动选择主题',
'follow_system_setting': '遵循系统设置',
'always_light_theme': '始终使用浅色主题',
'always_dark_theme': '始终使用深色主题',
'theme_blue': '蓝色',
'theme_orange': '橙色',
'theme_green': '绿色',
'theme_purple': '紫色',
'theme_red': '红色',
'theme_teal': '青色',
'theme_indigo': '靛蓝色',
'theme_yellow': '黄色',
'solid_blue': '纯蓝',
'solid_orange': '纯橙',
'solid_green': '纯绿',
'solid_purple': '纯紫',
'solid_pink': '纯粉',
'solid_spring': '纯春绿',
'solid_theme_changed': '纯色主题已更改为',

// 应用图标名称
'icon_default': '默认',
'icon_grey': '灰色',
'icon_blue': '蓝色',
'icon_green': '绿色',
'icon_green_blue': '绿蓝',
'icon_pink_purple': '粉紫',
'icon_red_orange': '红橙',
'icon_yellow_green': '黄绿',
'icon_yellow_white': '黄白',

// 选择应用图标屏幕
'error_prefix': '错误'




    },
    'ko': {
      // Settings
      'setting': '설정',
'themes': '테마',
'theme_description': '테마 모드 및 자동 다크 모드 설정을 선택하세요.',
'app_icon': '앱 아이콘',
'search_engine': '검색 엔진',
'request_desktop_website': '데스크톱 웹사이트 요청',
'custom_bar_button': '바 및 버튼 사용자 지정',
'language_settings': '언어 설정',
'delete_all_data': '모든 데이터 삭제',
'share_app': '앱 공유',
'other_settings': '기타 설정',
'upgrade_to_pro': 'Pro로 업그레이드',
'our_other_apps': '다른 앱',
'restore_tabs_startup': '시작 시 탭 복원',
'restore_tabs_description': '열려 있는 모든 탭을 자동으로 저장하고 앱 시작 시 복원합니다.',
'allow_popups': '팝업 허용',
'popups_allowed_description': '웹사이트에서 새 창과 탭을 열 수 있습니다',
'popups_blocked_description': '팝업이 차단되었습니다. 로그인 및 결제 양식이 작동하지 않을 수 있습니다',
'privacy_settings': '개인 정보 설정',
'edit_homepage_url': '홈페이지 URL 수정',
      
      // 언어 화면
'select_language': '언어 선택',
'language_description': '앱에서 선호하는 언어를 선택하세요.',
'english': '영어',
'vietnamese': '베트남어',
'current_language': '현재 언어',

// 공통
'close': '닫기',
'cancel': '취소',
'ok': '확인',
'save': '저장',
'delete': '삭제',
'confirm': '확인',
'search': '검색',
'clear': '지우기',
'done': '완료',
'edit': '편집',
'add': '추가',
'remove': '제거',
'share': '공유',
'copy': '복사',
'paste': '붙여넣기',
'cut': '잘라내기',
'select_all': '모두 선택',

// 홈페이지
'homepage': '홈페이지',
'bookmarks': '즐겨찾기',
'history': '기록',
'downloads': '다운로드',
'tabs': '탭',
'set_as_homepage': '홈페이지로 설정',
'remove_homepage': '홈페이지 제거',

// 브라우저
'new_tab': '새 탭',
'close_tab': '탭 닫기',
'refresh': '새로고침',
'forward': '앞으로',
'back': '뒤로',
'stop': '중지',
'reload': '새로고침',
'go_to': '이동',
'search_or_url': '검색 또는 URL 입력',
'desktop_site': '데스크톱 사이트',
'mobile_site': '모바일 사이트',
'go_to_homepage': '홈페이지로 이동',
'view_bookmarks': '즐겨찾기 보기',
'view_history': '기록 보기',
'reload_page': '페이지 새로고침',
'toggle_fullscreen': '전체 화면 전환',
'switch_to_desktop': '데스크톱 웹사이트로 전환',
'switch_to_mobile': '모바일 웹사이트로 전환',
'share_this_page': '이 페이지 공유',
'add_to_bookmarks': '즐겨찾기에 추가',
'open_in_chrome': 'Chrome에서 열기',
'open_in_safari': 'Safari에서 열기',
'open_in_edge': 'Edge에서 열기',
'open_in_browser': '브라우저에서 열기',
'bookmarked_title': '즐겨찾기에 추가됨',
'cannot_save_empty_url': '저장할 수 없습니다: URL이 비어 있습니다',
'set_homepage_success': '홈페이지로 성공적으로 설정되었습니다',
'error_saving_homepage': '홈페이지 저장 오류',
'cannot_open_url': '열 수 없습니다',
// 즐겨찾기
'add_bookmark': '즐겨찾기 추가',
'edit_bookmark': '즐겨찾기 편집',
'delete_bookmark': '즐겨찾기 삭제',
'bookmark_added': '즐겨찾기가 추가되었습니다',
'bookmark_removed': '즐겨찾기가 제거되었습니다',
'no_bookmarks': '아직 즐겨찾기가 없습니다',
'bookmark_title': '제목',
'bookmark_url': 'URL',
'all_bookmarks': '모든 즐겨찾기',
'clear_all_bookmarks': '모든 즐겨찾기 지우기',
'add_current_page': '현재 페이지 추가',
'delete_all_bookmarks': '모든 즐겨찾기 삭제',
'please_enter_title': '제목을 입력해 주세요',
'please_enter_url': 'URL을 입력해 주세요',
'drag_to_reorder': '드래그하여 순서 변경',
'delete_bookmark_confirm': '삭제하시겠습니까?',
'bookmark_deleted': '즐겨찾기가 삭제되었습니다',
'undo': '실행 취소',

// 기록
'clear_history': '기록 지우기',
'no_history': '아직 기록이 없습니다',
'today': '오늘',
'yesterday': '어제',
'this_week': '이번 주',
'this_month': '이번 달',
'older': '이전',
'search_history': '검색 기록',
'delete_history_item': '기록 항목 삭제',
'history_cleared': '기록이 지워졌습니다',
'enable_history': '기록 사용',
'delete_history': '기록 삭제',
'delete_history_confirm': '삭제하시겠습니까?',
'history_deleted': '기록이 삭제되었습니다',
'history_tip': '팁: 설정에서 탐색 모음에 기록 버튼을 추가할 수 있습니다',
'history_max_tip': '기록 항목의 최대 개수는 100개입니다. 최대치에 도달하면 오래된 항목부터 자동으로 삭제되기 시작합니다',
'days_ago': '일 전',
'hours_ago': '시간 전',
'minutes_ago': '분 전',
'just_now': '방금 전',

// 다운로드
'download': '다운로드',
'downloading': '다운로드 중',
'download_complete': '다운로드 완료',
'download_failed': '다운로드 실패',
'download_cancelled': '다운로드 취소됨',
'pause_download': '다운로드 일시 중지',
'resume_download': '다운로드 다시 시작',
'cancel_download': '다운로드 취소',
'open_file': '파일 열기',
'delete_download': '다운로드 삭제',
'no_downloads': '아직 다운로드가 없습니다',
'clear_all_downloads': '모든 다운로드 지우기',
'clear_all_downloads_confirm': '모든 다운로드를 제거하시겠습니까? 이 작업은 되돌릴 수 없습니다.',
'files_download_appear': '다운로드한 파일이 여기에 나타납니다',
'loading_downloads': '다운로드 불러오는 중...',
'error_loading_downloads': '다운로드 불러오기 오류',
'retry': '다시 시도',
'pending': '대기 중',
'completed': '완료됨',
'failed': '실패',
'paused': '일시 중지됨',
'pause': '일시 중지',
'resume': '다시 시작',
'options': '옵션',
'clear_all_downloads_tooltip': '모든 다운로드 지우기',

// 탭
'locked_tab': '잠긴 탭',
'unlock_tab': '탭 잠금 해제',
'lock_tab': '탭 잠금',
'close_all_tabs': '모두 닫기',
'no_tabs': '열린 탭 없음',

// 테마
'light_mode': '라이트 모드',
'dark_mode': '다크 모드',
'auto_mode': '자동 모드',
'system_default': '시스템 기본값',
'theme_color': '테마 색상',
'solid_theme': '솔리드 테마',

// 검색 엔진
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': '검색 엔진 선택',

// 메시지 및 알림
'error': '오류',
'success': '성공',
'warning': '경고',
'info': '정보',
'no_internet': '인터넷 연결 없음',
'loading': '불러오는 중...',
'please_wait': '기다려 주세요...',
'are_you_sure': '확실합니까?',
'cannot_undo': '이 작업은 되돌릴 수 없습니다.',
'delete_all_confirmation': '모든 데이터를 삭제하시겠습니까?',
'language_changed': '언어가 성공적으로 변경되었습니다',

// 개인 정보 및 보안
'clear_cache': '캐시 지우기',
'clear_cookies': '쿠키 지우기',
'clear_browsing_data': '검색 데이터 지우기',
'cache_cleared': '캐시가 지워졌습니다',
'cookies_cleared': '쿠키가 지워졌습니다',
// 공유
'share_url': 'URL 공유',
'share_via': '공유 방식 선택',
'copied_to_clipboard': '클립보드에 복사되었습니다',

// 기타
'version': '버전',
'about': '정보',
'help': '도움말',
'feedback': '피드백',
'rate_app': '앱 평가하기',
'privacy_policy': '개인정보처리방침',
'terms_of_service': '서비스 약관',

// 설정 페이지 추가 키
'search_engine_description': '주소 표시줄에 입력한 검색어에 사용됩니다',
'request_desktop_description': 'YouTube와 같은 동영상 웹사이트는 PIP(Picture in Picture) 및 기기 잠금 시 음악 재생 측면에서 데스크톱 모드에서 더 잘 작동합니다. 하지만 모든 웹사이트가 동일하게 작동하는 것은 아니므로, 최상의 결과를 얻으려면 이 스위치를 켜고 끌 수 있습니다.',
'delete_all_data_description': '즐겨찾기 및 설정 외의 모든 저장된 데이터를 삭제합니다.',
'delete_all_data_question': '모든 데이터를 삭제하시겠습니까?',
'delete_all_data_confirm': '모든 저장된 데이터를 삭제하시겠습니까?',
'no': '아니요',
'yes': '예',
'all_data_deleted': '모든 데이터가 삭제되었습니다',
'delete_failed': '삭제 실패',
'share_this_app': '앱 공유하기',
'rate_this_app': '앱 평가하기',
'send_feedback': '피드백 보내기',
'find_us_on_twitter': 'Twitter에서 찾기',
'find_us_on_reddit': 'Reddit에서 찾기',
'could_not_open_app_store': '앱 스토어를 열 수 없습니다',
'no_email_app': '이메일 앱을 찾을 수 없습니다. 이메일 클라이언트를 설치해 주세요.',
'could_not_open_email': '이메일 앱을 열 수 없습니다',
'could_not_open_twitter': 'Twitter를 열 수 없습니다',
'could_not_open_reddit': 'Reddit을 열 수 없습니다',
'support_code': '지원 코드',
'support_code_copied': '지원 코드가 클립보드에 복사되었습니다',
'home_page': '홈페이지',
'tap_to_set_homepage': '탭하여 홈페이지 URL 설정',
'reset_to_default': '기본값으로 재설정',
'set_to_google': 'Google로 설정',
'homepage_reset': '홈페이지가 Google로 재설정되었습니다',
'homepage_updated': '홈페이지가 성공적으로 업데이트되었습니다!',
'no_bookmarks_count': '즐겨찾기 없음',
'bookmark_singular': '즐겨찾기 항목',
'bookmarks_plural': '즐겨찾기 항목',
'history_disabled': '기록 비활성화됨',
'no_history_count': '기록 없음',
'history_singular': '기록 항목',
'history_plural': '기록 항목',
'error_loading_bookmarks': '즐겨찾기 불러오기 오류',
'error_loading_history': '기록 불러오기 오류',

// 사용자 지정 버튼 모음 화면
'customize_bars_buttons': '바 및 버튼 사용자 지정',
'navigation_bar_buttons': '탐색 모음 버튼',
'show_home_button': '홈 버튼 표시',
'show_bookmarks_button': '즐겨찾기 버튼 표시',
'show_history_button': '기록 버튼 표시',
'show_reload_button': '새로고침 버튼 표시',
'show_desktop_website_button': '데스크톱 웹사이트 버튼 표시',
'show_share_button': '공유 버튼 표시',
'show_downloads_button': '다운로드 버튼 표시',
'buttons_in_options_menu': '숨김 처리 시 버튼은 옵션 메뉴에 대신 나타납니다.',
'full_screen_button': '전체 화면 버튼',
'hide_full_screen_button': '전체 화면 버튼 숨기기',
'smaller_full_screen_button': '더 작은 전체 화면 버튼',
'place_at_the_top': '상단에 배치',
'place_on_the_left': '왼쪽에 배치',
'portrait_mode': '세로 모드',
'swap_bar_positions': '바 위치 바꾸기',
'show_address_bar': '주소 표시줄 표시',
'show_zoom_bar': '확대/축소 표시줄 표시',

// 테마 사용자 지정 화면
'dynamic_themes': '동적 테마',
'theme_auto_change_description': '시스템 밝음/어둠 설정에 따라 테마 밝기가 자동으로 변경됩니다.',
'solid_themes': '솔리드 테마',
'auto_dark_mode': '자동 다크 모드',
'auto_dark_mode_description': '일몰 시간을 기준으로 한 다크 모드',
'current_mode': '현재',
'mode': '모드',
'sunrise': '일출',
'sunset': '일몰',
'next_switch_in': '다음 전환까지 남은 시간',
'manual_theme_selection': '수동 테마 선택',
'follow_system_setting': '시스템 설정 따르기',
'always_light_theme': '항상 라이트 테마 사용',
'always_dark_theme': '항상 다크 테마 사용',
'theme_blue': '파란색',
'theme_orange': '주황색',
'theme_green': '녹색',
'theme_purple': '보라색',
'theme_red': '빨간색',
'theme_teal': '청록색',
'theme_indigo': '남색',
'theme_yellow': '노란색',
'solid_blue': '솔리드 블루',
'solid_orange': '솔리드 오렌지',
'solid_green': '솔리드 그린',
'solid_purple': '솔리드 퍼플',
'solid_pink': '솔리드 핑크',
'solid_spring': '솔리드 스프링',
'solid_theme_changed': '솔리드 테마가 다음으로 변경되었습니다',

// 앱 아이콘 이름
'icon_default': '기본값',
'icon_grey': '회색',
'icon_blue': '파란색',
'icon_green': '녹색',
'icon_green_blue': '녹청색',
'icon_pink_purple': '핑크 보라',
'icon_red_orange': '빨강 주황',
'icon_yellow_green': '노랑 초록',
'icon_yellow_white': '노랑 흰색',

// 앱 아이콘 선택 화면
'error_prefix': '오류'
    },
    'es': {
      // Ajustes
'setting': 'Ajustes',
'themes': 'Temas',
'theme_description': 'Elige el modo de tema y la configuración del modo oscuro automático.',
'app_icon': 'Icono de la aplicación',
'search_engine': 'Motor de búsqueda',
'request_desktop_website': 'Solicitar sitio web de escritorio',
'custom_bar_button': 'Personalizar barras y botones',
'language_settings': 'Configuración de idioma',
'delete_all_data': 'Eliminar todos los datos',
'share_app': 'Compartir aplicación',
'other_settings': 'Otros ajustes',
'upgrade_to_pro': 'Actualizar a Pro',
'our_other_apps': 'Nuestras otras aplicaciones',
'restore_tabs_startup': 'Restaurar pestañas al iniciar',
'restore_tabs_description': 'Guarda automáticamente todas las pestañas abiertas y las restaura al iniciar la aplicación.',
'allow_popups': 'Permitir ventanas emergentes',
'popups_allowed_description': 'Los sitios web pueden abrir nuevas ventanas y pestañas',
'popups_blocked_description': 'Las ventanas emergentes están bloqueadas. Es posible que los formularios de inicio de sesión y pago no funcionen',
'privacy_settings': 'Configuración de privacidad',
'edit_homepage_url': 'Editar URL de la página de inicio',

// Pantalla de idioma
'select_language': 'Seleccionar idioma',
'language_description': 'Elige tu idioma preferido para la aplicación.',
'english': 'Inglés',
'vietnamese': 'Vietnamita',
'current_language': 'Idioma actual',

// Común
'close': 'Cerrar',
'cancel': 'Cancelar',
'ok': 'Aceptar',
'save': 'Guardar',
'delete': 'Eliminar',
'confirm': 'Confirmar',
'search': 'Buscar',
'clear': 'Borrar',
'done': 'Hecho',
'edit': 'Editar',
'add': 'Añadir',
'remove': 'Quitar',
'share': 'Compartir',
'copy': 'Copiar',
'paste': 'Pegar',
'cut': 'Cortar',
'select_all': 'Seleccionar todo',

// Página de inicio
'homepage': 'Página de inicio',
'bookmarks': 'Marcadores',
'history': 'Historial',
'downloads': 'Descargas',
'tabs': 'Pestañas',
'set_as_homepage': 'Establecer como página de inicio',
'remove_homepage': 'Quitar página de inicio',

// Navegador
'new_tab': 'Nueva pestaña',
'close_tab': 'Cerrar pestaña',
'refresh': 'Actualizar',
'forward': 'Adelante',
'back': 'Atrás',
'stop': 'Detener',
'reload': 'Recargar',
'go_to': 'Ir a',
'search_or_url': 'Buscar o introducir URL',
'desktop_site': 'Sitio de escritorio',
'mobile_site': 'Sitio móvil',
'go_to_homepage': 'Ir a la página de inicio',
'view_bookmarks': 'Ver marcadores',
'view_history': 'Ver historial',
'reload_page': 'Recargar página',
'toggle_fullscreen': 'Alternar pantalla completa',
'switch_to_desktop': 'Cambiar a sitio web de escritorio',
'switch_to_mobile': 'Cambiar a sitio web móvil',
'share_this_page': 'Compartir esta página',
'add_to_bookmarks': 'Añadir a marcadores',
'open_in_chrome': 'Abrir en Chrome',
'open_in_safari': 'Abrir en Safari',
'open_in_edge': 'Abrir en Edge',
'open_in_browser': 'Abrir en el navegador',
'bookmarked_title': 'Añadido a marcadores',
'cannot_save_empty_url': 'No se puede guardar: la URL está vacía',
'set_homepage_success': 'Establecido como página de inicio correctamente',
'error_saving_homepage': 'Error al guardar la página de inicio',
'cannot_open_url': 'No se puede abrir',

// Marcadores
'add_bookmark': 'Añadir marcador',
'edit_bookmark': 'Editar marcador',
'delete_bookmark': 'Eliminar marcador',
'bookmark_added': 'Marcador añadido',
'bookmark_removed': 'Marcador eliminado',
'no_bookmarks': 'Aún no hay marcadores',
'bookmark_title': 'Título',
'bookmark_url': 'URL',
'all_bookmarks': 'Todos los marcadores',
'clear_all_bookmarks': 'Borrar todos los marcadores',
'add_current_page': 'Añadir página actual',
'delete_all_bookmarks': 'Eliminar todos los marcadores',
'please_enter_title': 'Por favor, introduce un título',
'please_enter_url': 'Por favor, introduce una URL',
'drag_to_reorder': 'Arrastrar para reordenar',
'delete_bookmark_confirm': '¿Estás seguro de que quieres eliminar?',
'bookmark_deleted': 'Marcador eliminado',
'undo': 'Deshacer',

// Historial
'clear_history': 'Borrar historial',
'no_history': 'Aún no hay historial',
'today': 'Hoy',
'yesterday': 'Ayer',
'this_week': 'Esta semana',
'this_month': 'Este mes',
'older': 'Anterior',
'search_history': 'Buscar historial',
'delete_history_item': 'Eliminar elemento del historial',
'history_cleared': 'Historial borrado',
'enable_history': 'Habilitar historial',
'delete_history': 'Eliminar historial',
'delete_history_confirm': '¿Estás seguro de que quieres eliminar?',
'history_deleted': 'Historial eliminado',
'history_tip': 'CONSEJO: El botón de historial se puede añadir a la barra de navegación en los ajustes',
'history_max_tip': 'El número máximo de elementos del historial es 100. Los elementos más antiguos comenzarán a eliminarse automáticamente cuando se alcance el máximo',
'days_ago': 'd hace',
'hours_ago': 'h hace',
'minutes_ago': 'm hace',
'just_now': 'Justo ahora',

// Descargas
'download': 'Descargar',
'downloading': 'Descargando',
'download_complete': 'Descarga completa',
'download_failed': 'Descarga fallida',
'download_cancelled': 'Descarga cancelada',
'pause_download': 'Pausar descarga',
'resume_download': 'Reanudar descarga',
'cancel_download': 'Cancelar descarga',
'open_file': 'Abrir archivo',
'delete_download': 'Eliminar descarga',
'no_downloads': 'Aún no hay descargas',
'clear_all_downloads': 'Borrar todas las descargas',
'clear_all_downloads_confirm': '¿Estás seguro de que quieres eliminar todas las descargas? Esta acción no se puede deshacer.',
'files_download_appear': 'Los archivos que descargues aparecerán aquí',
'loading_downloads': 'Cargando descargas...',
'error_loading_downloads': 'Error al cargar las descargas',
'retry': 'Reintentar',
'pending': 'Pendiente',
'completed': 'Completado',
'failed': 'Fallido',
'paused': 'Pausado',
'pause': 'Pausar',
'resume': 'Reanudar',
'options': 'Opciones',
'clear_all_downloads_tooltip': 'Borrar todas las descargas',

// Pestañas
'locked_tab': 'Pestaña bloqueada',
'unlock_tab': 'Desbloquear pestaña',
'lock_tab': 'Bloquear pestaña',
'close_all_tabs': 'Cerrar todas',
'no_tabs': 'No hay pestañas abiertas',
// Tema
'light_mode': 'Modo claro',
'dark_mode': 'Modo oscuro',
'auto_mode': 'Modo automático',
'system_default': 'Predeterminado del sistema',
'theme_color': 'Color del tema',
'solid_theme': 'Tema sólido',

// Motores de búsqueda
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Seleccionar motor de búsqueda',

// Mensajes y alertas
'error': 'Error',
'success': 'Éxito',
'warning': 'Advertencia',
'info': 'Información',
'no_internet': 'Sin conexión a internet',
'loading': 'Cargando...',
'please_wait': 'Por favor, espera...',
'are_you_sure': '¿Estás seguro?',
'cannot_undo': 'Esta acción no se puede deshacer.',
'delete_all_confirmation': '¿Estás seguro de que quieres eliminar todos los datos?',
'language_changed': 'Idioma cambiado correctamente',

// Privacidad y seguridad
'clear_cache': 'Borrar caché',
'clear_cookies': 'Borrar cookies',
'clear_browsing_data': 'Borrar datos de navegación',
'cache_cleared': 'Caché borrada',
'cookies_cleared': 'Cookies borradas',

// Compartir
'share_url': 'Compartir URL',
'share_via': 'Compartir mediante',
'copied_to_clipboard': 'Copiado al portapapeles',

// Otros
'version': 'Versión',
'about': 'Acerca de',
'help': 'Ayuda',
'feedback': 'Comentarios',
'rate_app': 'Calificar aplicación',
'privacy_policy': 'Política de privacidad',
'terms_of_service': 'Términos de servicio',

// Claves adicionales de la página de ajustes
'search_engine_description': 'Se utiliza para los términos de búsqueda introducidos en la barra de direcciones',
'request_desktop_description': 'Los sitios web de vídeo como YouTube suelen funcionar mejor en modo de escritorio en términos de Imagen en imagen y reproducción de música con el dispositivo bloqueado. Sin embargo, no todos los sitios web funcionan de la misma manera, puedes intentar activar y desactivar este interruptor para obtener los mejores resultados.',
'delete_all_data_description': 'Elimina todos los datos guardados excepto los marcadores y los ajustes.',
'delete_all_data_question': '¿Eliminar todos los datos?',
'delete_all_data_confirm': '¿Estás seguro de que quieres eliminar todos los datos guardados?',
'no': 'No',
'yes': 'Sí',
'all_data_deleted': 'Todos los datos han sido eliminados',
'delete_failed': 'Error al eliminar',
'share_this_app': 'Compartir esta aplicación',
'rate_this_app': 'Calificar esta aplicación',
'send_feedback': 'Enviar comentarios',
'find_us_on_twitter': 'Encuéntranos en Twitter',
'find_us_on_reddit': 'Encuéntranos en Reddit',
'could_not_open_app_store': 'No se pudo abrir la tienda de aplicaciones',
'no_email_app': 'No se encontró ninguna aplicación de correo electrónico. Instala un cliente de correo electrónico.',
'could_not_open_email': 'No se pudo abrir la aplicación de correo electrónico',
'could_not_open_twitter': 'No se pudo abrir Twitter',
'could_not_open_reddit': 'No se pudo abrir Reddit',
'support_code': 'Código de soporte',
'support_code_copied': 'Código de soporte copiado al portapapeles',
'home_page': 'Página de inicio',
'tap_to_set_homepage': 'Toca para establecer la URL de la página de inicio',
'reset_to_default': 'Restablecer a predeterminado',
'set_to_google': 'Establecer en Google',
'homepage_reset': 'Página de inicio restablecida a Google',
'homepage_updated': 'Página de inicio actualizada correctamente',
'no_bookmarks_count': 'Sin marcadores',
'bookmark_singular': 'marcador',
'bookmarks_plural': 'marcadores',
'history_disabled': 'Historial deshabilitado',
'no_history_count': 'Sin historial',
'history_singular': 'elemento de historial',
'history_plural': 'elementos de historial',
'error_loading_bookmarks': 'Error al cargar marcadores',
'error_loading_history': 'Error al cargar historial',

// Pantalla de barra de botones personalizada
'customize_bars_buttons': 'Personalizar barras y botones',
'navigation_bar_buttons': 'BOTONES DE LA BARRA DE NAVEGACIÓN',
'show_home_button': 'Mostrar botón de inicio',
'show_bookmarks_button': 'Mostrar botón de marcadores',
'show_history_button': 'Mostrar botón de historial',
'show_reload_button': 'Mostrar botón de recarga',
'show_desktop_website_button': 'Mostrar botón de sitio web de escritorio',
'show_share_button': 'Mostrar botón de compartir',
'show_downloads_button': 'Mostrar botón de descargas',
'buttons_in_options_menu': 'Cuando están ocultos, los botones aparecen en el menú de opciones.',
'full_screen_button': 'BOTÓN DE PANTALLA COMPLETA',
'hide_full_screen_button': 'Ocultar botón de pantalla completa',
'smaller_full_screen_button': 'Botón de pantalla completa más pequeño',
'place_at_the_top': 'Colocar en la parte superior',
'place_on_the_left': 'Colocar a la izquierda',
'portrait_mode': 'MODO VERTICAL',
'swap_bar_positions': 'Intercambiar posiciones de las barras',
'show_address_bar': 'Mostrar barra de direcciones',
'show_zoom_bar': 'Mostrar barra de zoom',

// Pantalla de tema personalizado
'dynamic_themes': 'Temas dinámicos',
'theme_auto_change_description': 'El brillo del tema cambia automáticamente según la configuración de luz/oscuridad del sistema.',
'solid_themes': 'Temas sólidos',
'auto_dark_mode': 'Modo oscuro automático',
'auto_dark_mode_description': 'Modo oscuro basado en la hora del atardecer',
'current_mode': 'Actual',
'mode': 'modo',
'sunrise': 'Amanecer',
'sunset': 'Atardecer',
'next_switch_in': 'Próximo cambio en',
'manual_theme_selection': 'Selección manual del tema',
'follow_system_setting': 'Seguir la configuración del sistema',
'always_light_theme': 'Usar siempre tema claro',
'always_dark_theme': 'Usar siempre tema oscuro',
'theme_blue': 'Azul',
'theme_orange': 'Naranja',
'theme_green': 'Verde',
'theme_purple': 'Morado',
'theme_red': 'Rojo',
'theme_teal': 'Cerceta',
'theme_indigo': 'Índigo',
'theme_yellow': 'Amarillo',
'solid_blue': 'Azul sólido',
'solid_orange': 'Naranja sólido',
'solid_green': 'Verde sólido',
'solid_purple': 'Morado sólido',
'solid_pink': 'Rosa sólido',
'solid_spring': 'Verde primavera sólido',
'solid_theme_changed': 'Tema sólido cambiado a',

// Nombres de los iconos de la aplicación
'icon_default': 'Predeterminado',
'icon_grey': 'Gris',
'icon_blue': 'Azul',
'icon_green': 'Verde',
'icon_green_blue': 'VerdeAzul',
'icon_pink_purple': 'RosaMorado',
'icon_red_orange': 'Rojo-Naranja',
'icon_yellow_green': 'AmarilloVerde',
'icon_yellow_white': 'AmarilloBlanco',

// Seleccionar pantalla de icono de aplicación
'error_prefix': 'Error'







    },
    'fr': {
      // Paramètres
'setting': 'Paramètres',
'themes': 'Thèmes',
'theme_description': 'Choisissez le mode de thème et les paramètres du mode sombre automatique.',
'app_icon': 'Icône de l\'application',
'search_engine': 'Moteur de recherche',
'request_desktop_website': 'Demander le site web de bureau',
'custom_bar_button': 'Personnaliser les barres et les boutons',
'language_settings': 'Paramètres de langue',
'delete_all_data': 'Supprimer toutes les données',
'share_app': 'Partager l\'application',
'other_settings': 'Autres paramètres',
'upgrade_to_pro': 'Mettre à niveau vers Pro',
'our_other_apps': 'Nos autres applications',
'restore_tabs_startup': 'Restaurer les onglets au démarrage',
'restore_tabs_description': 'Sauvegarde automatiquement tous les onglets ouverts et les restaure au démarrage de l\'application.',
'allow_popups': 'Autoriser les fenêtres contextuelles',
'popups_allowed_description': 'Les sites web peuvent ouvrir de nouvelles fenêtres et de nouveaux onglets',
'popups_blocked_description': 'Les fenêtres contextuelles sont bloquées. Les formulaires de connexion et de paiement peuvent ne pas fonctionner',
'privacy_settings': 'Paramètres de confidentialité',
'edit_homepage_url': 'Modifier l\'URL de la page d\'accueil',

// Écran de langue
'select_language': 'Sélectionner la langue',
'language_description': 'Choisissez votre langue préférée pour l\'application.',
'english': 'Anglais',
'vietnamese': 'Vietnamien',
'current_language': 'Langue actuelle',

// Commun
'close': 'Fermer',
'cancel': 'Annuler',
'ok': 'OK',
'save': 'Sauvegarder',
'delete': 'Supprimer',
'confirm': 'Confirmer',
'search': 'Rechercher',
'clear': 'Effacer',
'done': 'Terminé',
'edit': 'Modifier',
'add': 'Ajouter',
'remove': 'Retirer',
'share': 'Partager',
'copy': 'Copier',
'paste': 'Coller',
'cut': 'Couper',
'select_all': 'Tout sélectionner',

// Page d'accueil
'homepage': 'Page d\'accueil',
'bookmarks': 'Marque-pages',
'history': 'Historique',
'downloads': 'Téléchargements',
'tabs': 'Onglets',
'set_as_homepage': 'Définir comme page d\'accueil',
'remove_homepage': 'Retirer la page d\'accueil',

// Navigateur
'new_tab': 'Nouvel onglet',
'close_tab': 'Fermer l\'onglet',
'refresh': 'Actualiser',
'forward': 'Suivant',
'back': 'Précédent',
'stop': 'Arrêter',
'reload': 'Recharger',
'go_to': 'Aller à',
'search_or_url': 'Rechercher ou saisir une URL',
'desktop_site': 'Site de bureau',
'mobile_site': 'Site mobile',
'go_to_homepage': 'Aller à la page d\'accueil',
'view_bookmarks': 'Voir les marque-pages',
'view_history': 'Voir l\'historique',
'reload_page': 'Recharger la page',
'toggle_fullscreen': 'Basculer en plein écran',
'switch_to_desktop': 'Passer au site web de bureau',
'switch_to_mobile': 'Passer au site web mobile',
'share_this_page': 'Partager cette page',
'add_to_bookmarks': 'Ajouter aux marque-pages',
'open_in_chrome': 'Ouvrir dans Chrome',
'open_in_safari': 'Ouvrir dans Safari',
'open_in_edge': 'Ouvrir dans Edge',
'open_in_browser': 'Ouvrir dans le navigateur',
'bookmarked_title': 'Marque-page ajouté',
'cannot_save_empty_url': 'Impossible de sauvegarder : l\'URL est vide',
'set_homepage_success': 'Défini comme page d\'accueil avec succès',
'error_saving_homepage': 'Erreur lors de la sauvegarde de la page d\'accueil',
'cannot_open_url': 'Impossible d\'ouvrir',

// Marque-pages
'add_bookmark': 'Ajouter un marque-page',
'edit_bookmark': 'Modifier le marque-page',
'delete_bookmark': 'Supprimer le marque-page',
'bookmark_added': 'Marque-page ajouté',
'bookmark_removed': 'Marque-page supprimé',
'no_bookmarks': 'Aucun marque-page pour le moment',
'bookmark_title': 'Titre',
'bookmark_url': 'URL',
'all_bookmarks': 'Tous les marque-pages',
'clear_all_bookmarks': 'Effacer tous les marque-pages',
'add_current_page': 'Ajouter la page actuelle',
'delete_all_bookmarks': 'Supprimer tous les marque-pages',
'please_enter_title': 'Veuillez saisir un titre',
'please_enter_url': 'Veuillez saisir une URL',
'drag_to_reorder': 'Faites glisser pour réorganiser',
'delete_bookmark_confirm': 'Êtes-vous sûr de vouloir supprimer',
'bookmark_deleted': 'Marque-page supprimé',
'undo': 'Annuler',

// Historique
'clear_history': 'Effacer l\'historique',
'no_history': 'Aucun historique pour le moment',
'today': 'Aujourd\'hui',
'yesterday': 'Hier',
'this_week': 'Cette semaine',
'this_month': 'Ce mois-ci',
'older': 'Plus ancien',
'search_history': 'Rechercher dans l\'historique',
'delete_history_item': 'Supprimer l\'élément d\'historique',
'history_cleared': 'Historique effacé',
'enable_history': 'Activer l\'historique',
'delete_history': 'Supprimer l\'historique',
'delete_history_confirm': 'Êtes-vous sûr de vouloir supprimer',
'history_deleted': 'Historique supprimé',
'history_tip': 'ASTUCE : Le bouton d\'historique peut être ajouté à la barre de navigation dans les paramètres',
'history_max_tip': 'Le nombre maximum d\'éléments d\'historique est de 100. Les éléments plus anciens commenceront à être supprimés automatiquement lorsque le maximum sera atteint',
'days_ago': 'j plus tôt',
'hours_ago': 'h plus tôt',
'minutes_ago': 'm plus tôt',
'just_now': 'À l\'instant',

// Téléchargements
'download': 'Télécharger',
'downloading': 'Téléchargement en cours',
'download_complete': 'Téléchargement terminé',
'download_failed': 'Échec du téléchargement',
'download_cancelled': 'Téléchargement annulé',
'pause_download': 'Mettre le téléchargement en pause',
'resume_download': 'Reprendre le téléchargement',
'cancel_download': 'Annuler le téléchargement',
'open_file': 'Ouvrir le fichier',
'delete_download': 'Supprimer le téléchargement',
'no_downloads': 'Aucun téléchargement pour le moment',
'clear_all_downloads': 'Effacer tous les téléchargements',
'clear_all_downloads_confirm': 'Êtes-vous sûr de vouloir supprimer tous les téléchargements ? Cette action est irréversible.',
'files_download_appear': 'Les fichiers que vous téléchargez apparaîtront ici',
'loading_downloads': 'Chargement des téléchargements...',
'error_loading_downloads': 'Erreur lors du chargement des téléchargements',
'retry': 'Réessayer',
'pending': 'En attente',
'completed': 'Terminé',
'failed': 'Échec',
'paused': 'En pause',
'pause': 'Pause',
'resume': 'Reprendre',
'options': 'Options',
'clear_all_downloads_tooltip': 'Effacer tous les téléchargements',

// Onglets
'locked_tab': 'Onglet verrouillé',
'unlock_tab': 'Déverrouiller l\'onglet',
'lock_tab': 'Verrouiller l\'onglet',
'close_all_tabs': 'Tout fermer',
'no_tabs': 'Aucun onglet ouvert',




      // Thème
'light_mode': 'Mode clair',
'dark_mode': 'Mode sombre',
'auto_mode': 'Mode automatique',
'system_default': 'Par défaut du système',
'theme_color': 'Couleur du thème',
'solid_theme': 'Thème uni',

// Moteurs de recherche
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Sélectionner le moteur de recherche',

// Messages & Alertes
'error': 'Erreur',
'success': 'Succès',
'warning': 'Avertissement',
'info': 'Information',
'no_internet': 'Aucune connexion Internet',
'loading': 'Chargement...',
'please_wait': 'Veuillez patienter...',
'are_you_sure': 'Êtes-vous sûr ?',
'cannot_undo': 'Cette action est irréversible.',
'delete_all_confirmation': 'Êtes-vous sûr de vouloir supprimer toutes les données ?',
'language_changed': 'Langue modifiée avec succès',

// Confidentialité & Sécurité
'clear_cache': 'Effacer le cache',
'clear_cookies': 'Effacer les cookies',
'clear_browsing_data': 'Effacer les données de navigation',
'cache_cleared': 'Cache effacé',
'cookies_cleared': 'Cookies effacés',

// Partager
'share_url': 'Partager l\'URL',
'share_via': 'Partager via',
'copied_to_clipboard': 'Copié dans le presse-papiers',

// Autre
'version': 'Version',
'about': 'À propos',
'help': 'Aide',
'feedback': 'Commentaires',
'rate_app': 'Noter l\'application',
'privacy_policy': 'Politique de confidentialité',
'terms_of_service': 'Conditions d\'utilisation',

// Clés supplémentaires de la page Paramètres
'search_engine_description': 'Utilisé pour les termes de recherche saisis dans la barre d\'adresse',
'request_desktop_description': 'Les sites Web de vidéo comme YouTube fonctionnent généralement mieux en mode bureau en termes d\'image dans l\'image et de lecture de musique avec l\'appareil verrouillé. Cependant, tous les sites Web ne fonctionnent pas de la même manière, vous pouvez essayer d\'activer et de désactiver ce commutateur pour obtenir les meilleurs résultats.',
'delete_all_data_description': 'Supprime toutes les données enregistrées, à l\'exception des marque-pages et des paramètres.',
'delete_all_data_question': 'Supprimer toutes les données ?',
'delete_all_data_confirm': 'Êtes-vous sûr de vouloir supprimer toutes les données enregistrées ?',
'no': 'Non',
'yes': 'Oui',
'all_data_deleted': 'Toutes les données ont été supprimées',
'delete_failed': 'Échec de la suppression',
'share_this_app': 'Partager cette application',
'rate_this_app': 'Noter cette application',
'send_feedback': 'Envoyer des commentaires',
'find_us_on_twitter': 'Retrouvez-nous sur Twitter',
'find_us_on_reddit': 'Retrouvez-nous sur Reddit',
'could_not_open_app_store': 'Impossible d\'ouvrir l\'App Store',
'no_email_app': 'Aucune application de messagerie trouvée. Veuillez installer un client de messagerie.',
'could_not_open_email': 'Impossible d\'ouvrir l\'application de messagerie',
'could_not_open_twitter': 'Impossible d\'ouvrir Twitter',
'could_not_open_reddit': 'Impossible d\'ouvrir Reddit',
'support_code': 'Code d\'assistance',
'support_code_copied': 'Code d\'assistance copié dans le presse-papiers',
'home_page': 'Page d\'accueil',
'tap_to_set_homepage': 'Appuyez pour définir l\'URL de la page d\'accueil',
'reset_to_default': 'Réinitialiser aux valeurs par défaut',
'set_to_google': 'Définir sur Google',
'homepage_reset': 'Page d\'accueil réinitialisée sur Google',
'homepage_updated': 'Page d\'accueil mise à jour avec succès !',
'no_bookmarks_count': 'Aucun marque-page',
'bookmark_singular': 'marque-page',
'bookmarks_plural': 'marque-pages',
'history_disabled': 'Historique désactivé',
'no_history_count': 'Aucun historique',
'history_singular': 'élément d\'historique',
'history_plural': 'éléments d\'historique',
'error_loading_bookmarks': 'Erreur lors du chargement des marque-pages',
'error_loading_history': 'Erreur lors du chargement de l\'historique',

// Écran de barre de boutons personnalisée
'customize_bars_buttons': 'Personnaliser les barres et les boutons',
'navigation_bar_buttons': 'BOUTONS DE LA BARRE DE NAVIGATION',
'show_home_button': 'Afficher le bouton d\'accueil',
'show_bookmarks_button': 'Afficher le bouton des marque-pages',
'show_history_button': 'Afficher le bouton d\'historique',
'show_reload_button': 'Afficher le bouton de rechargement',
'show_desktop_website_button': 'Afficher le bouton du site Web de bureau',
'show_share_button': 'Afficher le bouton de partage',
'show_downloads_button': 'Afficher le bouton de téléchargements',
'buttons_in_options_menu': 'Lorsqu\'ils sont masqués, les boutons apparaissent dans le menu des options à la place.',
'full_screen_button': 'BOUTON PLEIN ÉCRAN',
'hide_full_screen_button': 'Masquer le bouton plein écran',
'smaller_full_screen_button': 'Bouton plein écran plus petit',
'place_at_the_top': 'Placer en haut',
'place_on_the_left': 'Placer à gauche',
'portrait_mode': 'MODE PORTRAIT',
'swap_bar_positions': 'Inverser les positions des barres',
'show_address_bar': 'Afficher la barre d\'adresse',
'show_zoom_bar': 'Afficher la barre de zoom',

// Écran de thème personnalisé
'dynamic_themes': 'Thèmes dynamiques',
'theme_auto_change_description': 'La luminosité du thème change automatiquement en fonction des paramètres de lumière/obscurité du système.',
'solid_themes': 'Thèmes unis',
'auto_dark_mode': 'Mode sombre automatique',
'auto_dark_mode_description': 'Mode sombre basé sur l\'heure du coucher du soleil',
'current_mode': 'Actuel',
'mode': 'mode',
'sunrise': 'Lever du soleil',
'sunset': 'Coucher du soleil',
'next_switch_in': 'Prochain changement dans',
'manual_theme_selection': 'Sélection manuelle du thème',
'follow_system_setting': 'Suivre le paramètre système',
'always_light_theme': 'Toujours utiliser le thème clair',
'always_dark_theme': 'Toujours utiliser le thème sombre',
'theme_blue': 'Bleu',
'theme_orange': 'Orange',
'theme_green': 'Vert',
'theme_purple': 'Violet',
'theme_red': 'Rouge',
'theme_teal': 'Sarcelle',
'theme_indigo': 'Indigo',
'theme_yellow': 'Jaune',
'solid_blue': 'Bleu uni',
'solid_orange': 'Orange uni',
'solid_green': 'Vert uni',
'solid_purple': 'Violet uni',
'solid_pink': 'Rose uni',
'solid_spring': 'Vert printemps uni',
'solid_theme_changed': 'Thème uni changé en',

// Noms des icônes d'application
'icon_default': 'Par défaut',
'icon_grey': 'Gris',
'icon_blue': 'Bleu',
'icon_green': 'Vert',
'icon_green_blue': 'VertBleu',
'icon_pink_purple': 'RoseViolet',
'icon_red_orange': 'Rouge-Orange',
'icon_yellow_green': 'JauneVert',
'icon_yellow_white': 'JauneBlanc',

// Sélectionner l'écran d'icône d'application
'error_prefix': 'Erreur'




      
    },
    'de': {
      // Einstellungen
'setting': 'Einstellungen',
'themes': 'Designs',
'theme_description': 'Wählen Sie den Designmodus und die Einstellungen für den automatischen Dunkelmodus.',
'app_icon': 'App-Symbol',
'search_engine': 'Suchmaschine',
'request_desktop_website': 'Desktop-Website anfordern',
'custom_bar_button': 'Leisten und Schaltflächen anpassen',
'language_settings': 'Spracheinstellungen',
'delete_all_data': 'Alle Daten löschen',
'share_app': 'App teilen',
'other_settings': 'Weitere Einstellungen',
'upgrade_to_pro': 'Auf Pro upgraden',
'our_other_apps': 'Unsere anderen Apps',
'restore_tabs_startup': 'Tabs beim Start wiederherstellen',
'restore_tabs_description': 'Speichert automatisch alle geöffneten Tabs und stellt sie beim Start der App wieder her.',
'allow_popups': 'Pop-ups erlauben',
'popups_allowed_description': 'Websites können neue Fenster und Tabs öffnen',
'popups_blocked_description': 'Pop-ups sind blockiert. Anmelde- und Zahlungsformulare funktionieren möglicherweise nicht',
'privacy_settings': 'Datenschutzeinstellungen',
'edit_homepage_url': 'Startseiten-URL bearbeiten',

// Sprachbildschirm
'select_language': 'Sprache auswählen',
'language_description': 'Wählen Sie Ihre bevorzugte Sprache für die App.',
'english': 'Englisch',
'vietnamese': 'Vietnamesisch',
'current_language': 'Aktuelle Sprache',

// Allgemein
'close': 'Schließen',
'cancel': 'Abbrechen',
'ok': 'OK',
'save': 'Speichern',
'delete': 'Löschen',
'confirm': 'Bestätigen',
'search': 'Suchen',
'clear': 'Löschen',
'done': 'Fertig',
'edit': 'Bearbeiten',
'add': 'Hinzufügen',
'remove': 'Entfernen',
'share': 'Teilen',
'copy': 'Kopieren',
'paste': 'Einfügen',
'cut': 'Ausschneiden',
'select_all': 'Alle auswählen',

// Startseite
'homepage': 'Startseite',
'bookmarks': 'Lesezeichen',
'history': 'Verlauf',
'downloads': 'Downloads',
'tabs': 'Tabs',
'set_as_homepage': 'Als Startseite festlegen',
'remove_homepage': 'Startseite entfernen',

// Browser
'new_tab': 'Neuer Tab',
'close_tab': 'Tab schließen',
'refresh': 'Aktualisieren',
'forward': 'Vorwärts',
'back': 'Zurück',
'stop': 'Stopp',
'reload': 'Neu laden',
'go_to': 'Gehe zu',
'search_or_url': 'Suchen oder URL eingeben',
'desktop_site': 'Desktop-Website',
'mobile_site': 'Mobile Website',
'go_to_homepage': 'Zur Startseite',
'view_bookmarks': 'Lesezeichen anzeigen',
'view_history': 'Verlauf anzeigen',
'reload_page': 'Seite neu laden',
'toggle_fullscreen': 'Vollbild umschalten',
'switch_to_desktop': 'Zur Desktop-Website wechseln',
'switch_to_mobile': 'Zur mobilen Website wechseln',
'share_this_page': 'Diese Seite teilen',
'add_to_bookmarks': 'Zu Lesezeichen hinzufügen',
'open_in_chrome': 'In Chrome öffnen',
'open_in_safari': 'In Safari öffnen',
'open_in_edge': 'In Edge öffnen',
'open_in_browser': 'Im Browser öffnen',
'bookmarked_title': 'Als Lesezeichen hinzugefügt',
'cannot_save_empty_url': 'Kann nicht speichern: URL ist leer',
'set_homepage_success': 'Erfolgreich als Startseite festgelegt',
'error_saving_homepage': 'Fehler beim Speichern der Startseite',
'cannot_open_url': 'Kann nicht öffnen',

// Lesezeichen
'add_bookmark': 'Lesezeichen hinzufügen',
'edit_bookmark': 'Lesezeichen bearbeiten',
'delete_bookmark': 'Lesezeichen löschen',
'bookmark_added': 'Lesezeichen hinzugefügt',
'bookmark_removed': 'Lesezeichen entfernt',
'no_bookmarks': 'Noch keine Lesezeichen',
'bookmark_title': 'Titel',
'bookmark_url': 'URL',
'all_bookmarks': 'Alle Lesezeichen',
'clear_all_bookmarks': 'Alle Lesezeichen löschen',
'add_current_page': 'Aktuelle Seite hinzufügen',
'delete_all_bookmarks': 'Alle Lesezeichen löschen',
'please_enter_title': 'Bitte geben Sie einen Titel ein',
'please_enter_url': 'Bitte geben Sie eine URL ein',
'drag_to_reorder': 'Zum Neuanordnen ziehen',
'delete_bookmark_confirm': 'Sind Sie sicher, dass Sie löschen möchten?',
'bookmark_deleted': 'Lesezeichen gelöscht',
'undo': 'Rückgängig machen',

// Verlauf
'clear_history': 'Verlauf löschen',
'no_history': 'Noch kein Verlauf',
'today': 'Heute',
'yesterday': 'Gestern',
'this_week': 'Diese Woche',
'this_month': 'Diesen Monat',
'older': 'Älter',
'search_history': 'Verlauf durchsuchen',
'delete_history_item': 'Verlaufselement löschen',
'history_cleared': 'Verlauf gelöscht',
'enable_history': 'Verlauf aktivieren',
'delete_history': 'Verlauf löschen',
'delete_history_confirm': 'Sind Sie sicher, dass Sie löschen möchten?',
'history_deleted': 'Verlauf gelöscht',
'history_tip': 'TIPP: Die Verlaufsschaltfläche kann in den Einstellungen zur Navigationsleiste hinzugefügt werden',
'history_max_tip': 'Die maximale Anzahl an Verlaufselementen beträgt 100. Ältere Elemente werden automatisch gelöscht, wenn das Maximum erreicht ist',
'days_ago': 'Tagen',
'hours_ago': 'Stunden',
'minutes_ago': 'Minuten',
'just_now': 'Gerade eben',

// Downloads
'download': 'Herunterladen',
'downloading': 'Wird heruntergeladen',
'download_complete': 'Download abgeschlossen',
'download_failed': 'Download fehlgeschlagen',
'download_cancelled': 'Download abgebrochen',
'pause_download': 'Download pausieren',
'resume_download': 'Download fortsetzen',
'cancel_download': 'Download abbrechen',
'open_file': 'Datei öffnen',
'delete_download': 'Download löschen',
'no_downloads': 'Noch keine Downloads',
'clear_all_downloads': 'Alle Downloads löschen',
'clear_all_downloads_confirm': 'Sind Sie sicher, dass Sie alle Downloads entfernen möchten? Diese Aktion kann nicht rückgängig gemacht werden.',
'files_download_appear': 'Dateien, die Sie herunterladen, werden hier angezeigt',
'loading_downloads': 'Downloads werden geladen...',
'error_loading_downloads': 'Fehler beim Laden der Downloads',
'retry': 'Wiederholen',
'pending': 'Ausstehend',
'completed': 'Abgeschlossen',
'failed': 'Fehlgeschlagen',
'paused': 'Pausiert',
'pause': 'Pause',
'resume': 'Fortsetzen',
'options': 'Optionen',
'clear_all_downloads_tooltip': 'Alle Downloads löschen',

// Tabs
'locked_tab': 'Gesperrter Tab',
'unlock_tab': 'Tab entsperren',
'lock_tab': 'Tab sperren',
'close_all_tabs': 'Alle schließen',
'no_tabs': 'Keine Tabs geöffnet',
// Design
'light_mode': 'Heller Modus',
'dark_mode': 'Dunkler Modus',
'auto_mode': 'Automatischer Modus',
'system_default': 'Systemstandard',
'theme_color': 'Designfarbe',
'solid_theme': 'Einfarbiges Design',

// Suchmaschinen
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Suchmaschine auswählen',

// Nachrichten & Warnungen
'error': 'Fehler',
'success': 'Erfolg',
'warning': 'Warnung',
'info': 'Information',
'no_internet': 'Keine Internetverbindung',
'loading': 'Lädt...',
'please_wait': 'Bitte warten Sie...',
'are_you_sure': 'Sind Sie sicher?',
'cannot_undo': 'Diese Aktion kann nicht rückgängig gemacht werden.',
'delete_all_confirmation': 'Sind Sie sicher, dass Sie alle Daten löschen möchten?',
'language_changed': 'Sprache erfolgreich geändert',

// Datenschutz & Sicherheit
'clear_cache': 'Cache löschen',
'clear_cookies': 'Cookies löschen',
'clear_browsing_data': 'Browserdaten löschen',
'cache_cleared': 'Cache gelöscht',
'cookies_cleared': 'Cookies gelöscht',

// Teilen
'share_url': 'URL teilen',
'share_via': 'Teilen über',
'copied_to_clipboard': 'In die Zwischenablage kopiert',

// Sonstiges
'version': 'Version',
'about': 'Über',
'help': 'Hilfe',
'feedback': 'Feedback',
'rate_app': 'App bewerten',
'privacy_policy': 'Datenschutzbestimmungen',
'terms_of_service': 'Nutzungsbedingungen',

// Zusätzliche Schlüssel der Einstellungsseite
'search_engine_description': 'Wird für Suchbegriffe verwendet, die in die Adressleiste eingegeben werden',
'request_desktop_description': 'Video-Websites wie YouTube funktionieren im Desktop-Modus in Bezug auf Bild-in-Bild und das Abspielen von Musik bei gesperrtem Gerät normalerweise besser. Da jedoch nicht alle Websites gleich funktionieren, können Sie versuchen, diesen Schalter ein- und auszuschalten, um die besten Ergebnisse zu erzielen.',
'delete_all_data_description': 'Löscht alle gespeicherten Daten außer Lesezeichen und Einstellungen.',
'delete_all_data_question': 'Alle Daten löschen?',
'delete_all_data_confirm': 'Sind Sie sicher, dass Sie alle gespeicherten Daten löschen möchten?',
'no': 'Nein',
'yes': 'Ja',
'all_data_deleted': 'Alle Daten wurden gelöscht',
'delete_failed': 'Löschen fehlgeschlagen',
'share_this_app': 'Diese App teilen',
'rate_this_app': 'Diese App bewerten',
'send_feedback': 'Feedback senden',
'find_us_on_twitter': 'Finden Sie uns auf Twitter',
'find_us_on_reddit': 'Finden Sie uns auf Reddit',
'could_not_open_app_store': 'App Store konnte nicht geöffnet werden',
'no_email_app': 'Keine E-Mail-App gefunden. Bitte installieren Sie einen E-Mail-Client.',
'could_not_open_email': 'E-Mail-App konnte nicht geöffnet werden',
'could_not_open_twitter': 'Twitter konnte nicht geöffnet werden',
'could_not_open_reddit': 'Reddit konnte nicht geöffnet werden',
'support_code': 'Support-Code',
'support_code_copied': 'Support-Code in die Zwischenablage kopiert',
'home_page': 'Startseite',
'tap_to_set_homepage': 'Tippen, um die Startseiten-URL festzulegen',
'reset_to_default': 'Auf Standard zurücksetzen',
'set_to_google': 'Auf Google festlegen',
'homepage_reset': 'Startseite auf Google zurückgesetzt',
'homepage_updated': 'Startseite erfolgreich aktualisiert!',
'no_bookmarks_count': 'Keine Lesezeichen',
'bookmark_singular': 'Lesezeichen',
'bookmarks_plural': 'Lesezeichen',
'history_disabled': 'Verlauf deaktiviert',
'no_history_count': 'Kein Verlauf',
'history_singular': 'Verlaufselement',
'history_plural': 'Verlaufselemente',
'error_loading_bookmarks': 'Fehler beim Laden der Lesezeichen',
'error_loading_history': 'Fehler beim Laden des Verlaufs',

// Bildschirm für benutzerdefinierte Schaltflächenleiste
'customize_bars_buttons': 'Leisten & Schaltflächen anpassen',
'navigation_bar_buttons': 'NAVIGATIONSSCHALTFLÄCHEN',
'show_home_button': 'Startseiten-Schaltfläche anzeigen',
'show_bookmarks_button': 'Lesezeichen-Schaltfläche anzeigen',
'show_history_button': 'Verlaufs-Schaltfläche anzeigen',
'show_reload_button': 'Neu laden-Schaltfläche anzeigen',
'show_desktop_website_button': 'Desktop-Website-Schaltfläche anzeigen',
'show_share_button': 'Teilen-Schaltfläche anzeigen',
'show_downloads_button': 'Downloads-Schaltfläche anzeigen',
'buttons_in_options_menu': 'Wenn ausgeblendet, erscheinen die Schaltflächen stattdessen im Optionsmenü.',
'full_screen_button': 'VOLLBILD-SCHALTFLÄCHE',
'hide_full_screen_button': 'Vollbild-Schaltfläche ausblenden',
'smaller_full_screen_button': 'Kleinere Vollbild-Schaltfläche',
'place_at_the_top': 'Oben platzieren',
'place_on_the_left': 'Links platzieren',
'portrait_mode': 'PORTRAIT-MODUS',
'swap_bar_positions': 'Leistenpositionen tauschen',
'show_address_bar': 'Adressleiste anzeigen',
'show_zoom_bar': 'Zoomleiste anzeigen',

// Bildschirm für benutzerdefiniertes Design
'dynamic_themes': 'Dynamische Designs',
'theme_auto_change_description': 'Die Helligkeit des Designs ändert sich automatisch entsprechend den Systemhelligkeits- / Dunkelheitseinstellungen.',
'solid_themes': 'Einfarbige Designs',
'auto_dark_mode': 'Automatischer Dunkelmodus',
'auto_dark_mode_description': 'Dunkelmodus basierend auf der Sonnenuntergangszeit',
'current_mode': 'Aktuell',
'mode': 'Modus',
'sunrise': 'Sonnenaufgang',
'sunset': 'Sonnenuntergang',
'next_switch_in': 'Nächster Wechsel in',
'manual_theme_selection': 'Manuelle Designauswahl',
'follow_system_setting': 'Systemeinstellung folgen',
'always_light_theme': 'Immer helles Design verwenden',
'always_dark_theme': 'Immer dunkles Design verwenden',
'theme_blue': 'Blau',
'theme_orange': 'Orange',
'theme_green': 'Grün',
'theme_purple': 'Lila',
'theme_red': 'Rot',
'theme_teal': 'Türkis',
'theme_indigo': 'Indigo',
'theme_yellow': 'Gelb',
'solid_blue': 'Einfarbig Blau',
'solid_orange': 'Einfarbig Orange',
'solid_green': 'Einfarbig Grün',
'solid_purple': 'Einfarbig Lila',
'solid_pink': 'Einfarbig Pink',
'solid_spring': 'Einfarbig Frühjahrsgrün',
'solid_theme_changed': 'Einfarbiges Design geändert zu',

// App-Symbolnamen
'icon_default': 'Standard',
'icon_grey': 'Grau',
'icon_blue': 'Blau',
'icon_green': 'Grün',
'icon_green_blue': 'GrünBlau',
'icon_pink_purple': 'PinkLila',
'icon_red_orange': 'Rot-Orange',
'icon_yellow_green': 'GelbGrün',
'icon_yellow_white': 'GelbWeiß',

// Bildschirm zur Auswahl des App-Symbols
'error_prefix': 'Fehler'



      
    },
    'ru': {
      // Настройки
'setting': 'Настройки',
'themes': 'Темы',
'theme_description': 'Выберите режим темы и настройки автоматического темного режима.',
'app_icon': 'Значок приложения',
'search_engine': 'Поисковая система',
'request_desktop_website': 'Запросить версию сайта для ПК',
'custom_bar_button': 'Настроить панели и кнопки',
'language_settings': 'Настройки языка',
'delete_all_data': 'Удалить все данные',
'share_app': 'Поделиться приложением',
'other_settings': 'Другие настройки',
'upgrade_to_pro': 'Обновить до Pro',
'our_other_apps': 'Другие наши приложения',
'restore_tabs_startup': 'Восстанавливать вкладки при запуске',
'restore_tabs_description': 'Автоматически сохраняет все открытые вкладки и восстанавливает их при запуске приложения.',
'allow_popups': 'Разрешить всплывающие окна',
'popups_allowed_description': 'Веб-сайты могут открывать новые окна и вкладки',
'popups_blocked_description': 'Всплывающие окна заблокированы. Формы входа и оплаты могут не работать',
'privacy_settings': 'Настройки конфиденциальности',
'edit_homepage_url': 'Редактировать URL домашней страницы',

// Экран языка
'select_language': 'Выбрать язык',
'language_description': 'Выберите предпочитаемый язык для приложения.',
'english': 'Английский',
'vietnamese': 'Вьетнамский',
'current_language': 'Текущий язык',

// Общие
'close': 'Закрыть',
'cancel': 'Отмена',
'ok': 'ОК',
'save': 'Сохранить',
'delete': 'Удалить',
'confirm': 'Подтвердить',
'search': 'Поиск',
'clear': 'Очистить',
'done': 'Готово',
'edit': 'Редактировать',
'add': 'Добавить',
'remove': 'Удалить',
'share': 'Поделиться',
'copy': 'Копировать',
'paste': 'Вставить',
'cut': 'Вырезать',
'select_all': 'Выбрать все',

// Домашняя страница
'homepage': 'Домашняя страница',
'bookmarks': 'Закладки',
'history': 'История',
'downloads': 'Загрузки',
'tabs': 'Вкладки',
'set_as_homepage': 'Установить как домашнюю страницу',
'remove_homepage': 'Удалить домашнюю страницу',

// Браузер
'new_tab': 'Новая вкладка',
'close_tab': 'Закрыть вкладку',
'refresh': 'Обновить',
'forward': 'Вперед',
'back': 'Назад',
'stop': 'Стоп',
'reload': 'Перезагрузить',
'go_to': 'Перейти к',
'search_or_url': 'Поиск или ввод URL',
'desktop_site': 'Версия для ПК',
'mobile_site': 'Мобильная версия',
'go_to_homepage': 'Перейти на домашнюю страницу',
'view_bookmarks': 'Просмотреть закладки',
'view_history': 'Просмотреть историю',
'reload_page': 'Перезагрузить страницу',
'toggle_fullscreen': 'Переключить полноэкранный режим',
'switch_to_desktop': 'Переключиться на версию для ПК',
'switch_to_mobile': 'Переключиться на мобильную версию',
'share_this_page': 'Поделиться этой страницей',
'add_to_bookmarks': 'Добавить в закладки',
'open_in_chrome': 'Открыть в Chrome',
'open_in_safari': 'Открыть в Safari',
'open_in_edge': 'Открыть в Edge',
'open_in_browser': 'Открыть в браузере',
'bookmarked_title': 'В закладках',
'cannot_save_empty_url': 'Невозможно сохранить: URL пуст',
'set_homepage_success': 'Успешно установлено как домашняя страница',
'error_saving_homepage': 'Ошибка сохранения домашней страницы',
'cannot_open_url': 'Невозможно открыть',

// Закладки
'add_bookmark': 'Добавить закладку',
'edit_bookmark': 'Редактировать закладку',
'delete_bookmark': 'Удалить закладку',
'bookmark_added': 'Закладка добавлена',
'bookmark_removed': 'Закладка удалена',
'no_bookmarks': 'Пока нет закладок',
'bookmark_title': 'Название',
'bookmark_url': 'URL',
'all_bookmarks': 'Все закладки',
'clear_all_bookmarks': 'Очистить все закладки',
'add_current_page': 'Добавить текущую страницу',
'delete_all_bookmarks': 'Удалить все закладки',
'please_enter_title': 'Пожалуйста, введите название',
'please_enter_url': 'Пожалуйста, введите URL',
'drag_to_reorder': 'Перетащите для изменения порядка',
'delete_bookmark_confirm': 'Вы уверены, что хотите удалить',
'bookmark_deleted': 'Закладка удалена',
'undo': 'Отменить',

// История
'clear_history': 'Очистить историю',
'no_history': 'Пока нет истории',
'today': 'Сегодня',
'yesterday': 'Вчера',
'this_week': 'На этой неделе',
'this_month': 'В этом месяце',
'older': 'Старше',
'search_history': 'Поиск в истории',
'delete_history_item': 'Удалить элемент истории',
'history_cleared': 'История очищена',
'enable_history': 'Включить историю',
'delete_history': 'Удалить историю',
'delete_history_confirm': 'Вы уверены, что хотите удалить',
'history_deleted': 'История удалена',
'history_tip': 'СОВЕТ: Кнопку истории можно добавить на панель навигации в настройках',
'history_max_tip': 'Максимальное количество элементов истории — 100. При достижении максимума старые элементы начнут удаляться автоматически',
'days_ago': 'дн. назад',
'hours_ago': 'ч. назад',
'minutes_ago': 'мин. назад',
'just_now': 'Только что',

// Загрузки
'download': 'Загрузить',
'downloading': 'Загрузка',
'download_complete': 'Загрузка завершена',
'download_failed': 'Загрузка не удалась',
'download_cancelled': 'Загрузка отменена',
'pause_download': 'Приостановить загрузку',
'resume_download': 'Возобновить загрузку',
'cancel_download': 'Отменить загрузку',
'open_file': 'Открыть файл',
'delete_download': 'Удалить загрузку',
'no_downloads': 'Пока нет загрузок',
'clear_all_downloads': 'Очистить все загрузки',
'clear_all_downloads_confirm': 'Вы уверены, что хотите удалить все загрузки? Это действие нельзя отменить.',
'files_download_appear': 'Скачанные файлы появятся здесь',
'loading_downloads': 'Загрузка скачанных файлов...',
'error_loading_downloads': 'Ошибка загрузки скачанных файлов',
'retry': 'Повторить',
'pending': 'Ожидание',
'completed': 'Завершено',
'failed': 'Не удалось',
'paused': 'Приостановлено',
'pause': 'Пауза',
'resume': 'Возобновить',
'options': 'Параметры',
'clear_all_downloads_tooltip': 'Очистить все загрузки',

// Вкладки
'locked_tab': 'Заблокированная вкладка',
'unlock_tab': 'Разблокировать вкладку',
'lock_tab': 'Заблокировать вкладку',
'close_all_tabs': 'Закрыть все',
'no_tabs': 'Нет открытых вкладок',
// Тема
'light_mode': 'Светлый режим',
'dark_mode': 'Темный режим',
'auto_mode': 'Автоматический режим',
'system_default': 'Системный по умолчанию',
'theme_color': 'Цвет темы',
'solid_theme': 'Сплошная тема',

// Поисковые системы
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Выбрать поисковую систему',

// Сообщения и предупреждения
'error': 'Ошибка',
'success': 'Успех',
'warning': 'Предупреждение',
'info': 'Информация',
'no_internet': 'Нет подключения к интернету',
'loading': 'Загрузка...',
'please_wait': 'Пожалуйста, подождите...',
'are_you_sure': 'Вы уверены?',
'cannot_undo': 'Это действие нельзя отменить.',
'delete_all_confirmation': 'Вы уверены, что хотите удалить все данные?',
'language_changed': 'Язык успешно изменен',

// Конфиденциальность и безопасность
'clear_cache': 'Очистить кэш',
'clear_cookies': 'Очистить куки',
'clear_browsing_data': 'Очистить данные просмотра',
'cache_cleared': 'Кэш очищен',
'cookies_cleared': 'Куки очищены',

// Поделиться
'share_url': 'Поделиться URL',
'share_via': 'Поделиться через',
'copied_to_clipboard': 'Скопировано в буфер обмена',

// Прочее
'version': 'Версия',
'about': 'О приложении',
'help': 'Помощь',
'feedback': 'Обратная связь',
'rate_app': 'Оценить приложение',
'privacy_policy': 'Политика конфиденциальности',
'terms_of_service': 'Условия обслуживания',

// Дополнительные ключи страницы настроек
'search_engine_description': 'Используется для поисковых запросов, введенных в адресную строку',
'request_desktop_description': 'Видеосайты, такие как YouTube, обычно лучше работают в режиме ПК с точки зрения «картинка в картинке» и воспроизведения музыки при заблокированном устройстве. Однако не все сайты работают одинаково, вы можете попробовать включить и выключить этот переключатель, чтобы получить наилучшие результаты.',
'delete_all_data_description': 'Удаляет все сохраненные данные, кроме закладок и настроек.',
'delete_all_data_question': 'Удалить все данные?',
'delete_all_data_confirm': 'Вы уверены, что хотите удалить все сохраненные данные?',
'no': 'Нет',
'yes': 'Да',
'all_data_deleted': 'Все данные были удалены',
'delete_failed': 'Удаление не удалось',
'share_this_app': 'Поделиться этим приложением',
'rate_this_app': 'Оценить это приложение',
'send_feedback': 'Отправить отзыв',
'find_us_on_twitter': 'Найдите нас в Twitter',
'find_us_on_reddit': 'Найдите нас на Reddit',
'could_not_open_app_store': 'Не удалось открыть магазин приложений',
'no_email_app': 'Не найдено приложение электронной почты. Пожалуйста, установите почтовый клиент.',
'could_not_open_email': 'Не удалось открыть приложение электронной почты',
'could_not_open_twitter': 'Не удалось открыть Twitter',
'could_not_open_reddit': 'Не удалось открыть Reddit',
'support_code': 'Код поддержки',
'support_code_copied': 'Код поддержки скопирован в буфер обмена',
'home_page': 'Домашняя страница',
'tap_to_set_homepage': 'Нажмите, чтобы установить URL домашней страницы',
'reset_to_default': 'Сбросить до значений по умолчанию',
'set_to_google': 'Установить на Google',
'homepage_reset': 'Домашняя страница сброшена до Google',
'homepage_updated': 'Домашняя страница успешно обновлена!',
'no_bookmarks_count': 'Нет закладок',
'bookmark_singular': 'закладка',
'bookmarks_plural': 'закладки',
'history_disabled': 'История отключена',
'no_history_count': 'Нет истории',
'history_singular': 'элемент истории',
'history_plural': 'элементы истории',
'error_loading_bookmarks': 'Ошибка загрузки закладок',
'error_loading_history': 'Ошибка загрузки истории',

// Экран панели пользовательских кнопок
'customize_bars_buttons': 'Настроить панели и кнопки',
'navigation_bar_buttons': 'КНОПКИ ПАНЕЛИ НАВИГАЦИИ',
'show_home_button': 'Показать кнопку «Домой»',
'show_bookmarks_button': 'Показать кнопку «Закладки»',
'show_history_button': 'Показать кнопку «История»',
'show_reload_button': 'Показать кнопку «Перезагрузить»',
'show_desktop_website_button': 'Показать кнопку «Версия для ПК»',
'show_share_button': 'Показать кнопку «Поделиться»',
'show_downloads_button': 'Показать кнопку «Загрузки»',
'buttons_in_options_menu': 'Если скрыты, кнопки появляются в меню опций.',
'full_screen_button': 'КНОПКА ПОЛНОЭКРАННОГО РЕЖИМА',
'hide_full_screen_button': 'Скрыть кнопку полноэкранного режима',
'smaller_full_screen_button': 'Кнопка полноэкранного режима меньше',
'place_at_the_top': 'Разместить сверху',
'place_on_the_left': 'Разместить слева',
'portrait_mode': 'ПОРТРЕТНЫЙ РЕЖИМ',
'swap_bar_positions': 'Поменять панели местами',
'show_address_bar': 'Показать адресную строку',
'show_zoom_bar': 'Показать панель масштабирования',

// Экран настройки темы
'dynamic_themes': 'Динамические темы',
'theme_auto_change_description': 'Яркость темы автоматически меняется в соответствии с системными настройками света/темноты.',
'solid_themes': 'Сплошные темы',
'auto_dark_mode': 'Автоматический темный режим',
'auto_dark_mode_description': 'Темный режим на основе времени заката',
'current_mode': 'Текущий',
'mode': 'режим',
'sunrise': 'Восход',
'sunset': 'Закат',
'next_switch_in': 'Следующее переключение через',
'manual_theme_selection': 'Ручной выбор темы',
'follow_system_setting': 'Следовать системным настройкам',
'always_light_theme': 'Всегда использовать светлую тему',
'always_dark_theme': 'Всегда использовать темную тему',
'theme_blue': 'Синий',
'theme_orange': 'Оранжевый',
'theme_green': 'Зеленый',
'theme_purple': 'Фиолетовый',
'theme_red': 'Красный',
'theme_teal': 'Бирюзовый',
'theme_indigo': 'Индиго',
'theme_yellow': 'Желтый',
'solid_blue': 'Сплошной синий',
'solid_orange': 'Сплошной оранжевый',
'solid_green': 'Сплошной зеленый',
'solid_purple': 'Сплошной фиолетовый',
'solid_pink': 'Сплошной розовый',
'solid_spring': 'Сплошной весенний зеленый',
'solid_theme_changed': 'Сплошная тема изменена на',

// Названия значков приложений
'icon_default': 'По умолчанию',
'icon_grey': 'Серый',
'icon_blue': 'Синий',
'icon_green': 'Зеленый',
'icon_green_blue': 'Зелено-синий',
'icon_pink_purple': 'Розово-фиолетовый',
'icon_red_orange': 'Красно-оранжевый',
'icon_yellow_green': 'Желто-зеленый',
'icon_yellow_white': 'Желто-белый',

// Экран выбора значка приложения
'error_prefix': 'Ошибка'








    },
    'ja' : {
// 設定
'setting': '設定',
'themes': 'テーマ',
'theme_description': 'テーマモードと自動ダークモードの設定を選択します。',
'app_icon': 'アプリアイコン',
'search_engine': '検索エンジン',
'request_desktop_website': 'デスクトップサイトをリクエスト',
'custom_bar_button': 'バーとボタンのカスタマイズ',
'language_settings': '言語設定',
'delete_all_data': 'すべてのデータを削除',
'share_app': 'アプリを共有',
'other_settings': 'その他の設定',
'upgrade_to_pro': 'Proにアップグレード',
'our_other_apps': '他のアプリ',
'restore_tabs_startup': '起動時にタブを復元',
'restore_tabs_description': '開いているすべてのタブを自動的に保存し、アプリの起動時に復元します。',
'allow_popups': 'ポップアップを許可',
'popups_allowed_description': 'ウェブサイトが新しいウィンドウやタブを開くことを許可します',
'popups_blocked_description': 'ポップアップはブロックされています。ログインや支払いフォームが機能しない場合があります',
'privacy_settings': 'プライバシー設定',
'edit_homepage_url': 'ホームページURLを編集',

// 言語画面
'select_language': '言語を選択',
'language_description': 'アプリで使用する言語を選択してください。',
'english': '英語',
'vietnamese': 'ベトナム語',
'current_language': '現在の言語',

// 共通
'close': '閉じる',
'cancel': 'キャンセル',
'ok': 'OK',
'save': '保存',
'delete': '削除',
'confirm': '確認',
'search': '検索',
'clear': 'クリア',
'done': '完了',
'edit': '編集',
'add': '追加',
'remove': '削除',
'share': '共有',
'copy': 'コピー',
'paste': '貼り付け',
'cut': '切り取り',
'select_all': 'すべて選択',

// ホームページ
'homepage': 'ホームページ',
'bookmarks': 'ブックマーク',
'history': '履歴',
'downloads': 'ダウンロード',
'tabs': 'タブ',
'set_as_homepage': 'ホームページに設定',
'remove_homepage': 'ホームページを削除',

// ブラウザ
'new_tab': '新しいタブ',
'close_tab': 'タブを閉じる',
'refresh': '更新',
'forward': '進む',
'back': '戻る',
'stop': '停止',
'reload': '再読み込み',
'go_to': '移動',
'search_or_url': '検索またはURLを入力',
'desktop_site': 'デスクトップサイト',
'mobile_site': 'モバイルサイト',
'go_to_homepage': 'ホームページへ移動',
'view_bookmarks': 'ブックマークを表示',
'view_history': '履歴を表示',
'reload_page': 'ページを再読み込み',
'toggle_fullscreen': '全画面表示を切り替え',
'switch_to_desktop': 'デスクトップサイトに切り替え',
'switch_to_mobile': 'モバイルサイトに切り替え',
'share_this_page': 'このページを共有',
'add_to_bookmarks': 'ブックマークに追加',
'open_in_chrome': 'Chromeで開く',
'open_in_safari': 'Safariで開く',
'open_in_edge': 'Edgeで開く',
'open_in_browser': 'ブラウザで開く',
'bookmarked_title': 'ブックマーク済み',
'cannot_save_empty_url': '保存できません: URLが空です',
'set_homepage_success': 'ホームページに設定しました',
'error_saving_homepage': 'ホームページの保存エラー',
'cannot_open_url': '開けません',

// ブックマーク
'add_bookmark': 'ブックマークを追加',
'edit_bookmark': 'ブックマークを編集',
'delete_bookmark': 'ブックマークを削除',
'bookmark_added': 'ブックマークを追加しました',
'bookmark_removed': 'ブックマークを削除しました',
'no_bookmarks': 'ブックマークはまだありません',
'bookmark_title': 'タイトル',
'bookmark_url': 'URL',
'all_bookmarks': 'すべてのブックマーク',
'clear_all_bookmarks': 'すべてのブックマークを消去',
'add_current_page': '現在のページを追加',
'delete_all_bookmarks': 'すべてのブックマークを削除',
'please_enter_title': 'タイトルを入力してください',
'please_enter_url': 'URLを入力してください',
'drag_to_reorder': 'ドラッグして並べ替え',
'delete_bookmark_confirm': '削除してもよろしいですか？',
'bookmark_deleted': 'ブックマークを削除しました',
'undo': '元に戻す',

// 履歴
'clear_history': '履歴を消去',
'no_history': '履歴はまだありません',
'today': '今日',
'yesterday': '昨日',
'this_week': '今週',
'this_month': '今月',
'older': '以前',
'search_history': '履歴を検索',
'delete_history_item': '履歴項目を削除',
'history_cleared': '履歴を消去しました',
'enable_history': '履歴を有効にする',
'delete_history': '履歴を削除',
'delete_history_confirm': '削除してもよろしいですか？',
'history_deleted': '履歴を削除しました',
'history_tip': 'ヒント: 設定でナビゲーションバーに履歴ボタンを追加できます',
'history_max_tip': '履歴項目の最大数は100です。最大数に達すると、古い項目は自動的に削除され始めます',
'days_ago': '日前',
'hours_ago': '時間前',
'minutes_ago': '分前',
'just_now': 'たった今',

// ダウンロード
'download': 'ダウンロード',
'downloading': 'ダウンロード中',
'download_complete': 'ダウンロード完了',
'download_failed': 'ダウンロード失敗',
'download_cancelled': 'ダウンロードをキャンセルしました',
'pause_download': 'ダウンロードを一時停止',
'resume_download': 'ダウンロードを再開',
'cancel_download': 'ダウンロードをキャンセル',
'open_file': 'ファイルを開く',
'delete_download': 'ダウンロードを削除',
'no_downloads': 'ダウンロードはまだありません',
'clear_all_downloads': 'すべてのダウンロードを消去',
'clear_all_downloads_confirm': 'すべてのダウンロードを削除してもよろしいですか？この操作は元に戻せません。',
'files_download_appear': 'ダウンロードしたファイルがここに表示されます',
'loading_downloads': 'ダウンロードを読み込み中...',
'error_loading_downloads': 'ダウンロードの読み込みエラー',
'retry': '再試行',
'pending': '保留中',
'completed': '完了済み',
'failed': '失敗',
'paused': '一時停止中',
'pause': '一時停止',
'resume': '再開',
'options': 'オプション',
'clear_all_downloads_tooltip': 'すべてのダウンロードを消去',

// タブ
'locked_tab': 'ロックされたタブ',
'unlock_tab': 'タブのロックを解除',
'lock_tab': 'タブをロック',
'close_all_tabs': 'すべて閉じる',
'no_tabs': '開いているタブはありません',

// テーマ
'light_mode': 'ライトモード',
'dark_mode': 'ダークモード',
'auto_mode': '自動モード',
'system_default': 'システムのデフォルト',
'theme_color': 'テーマカラー',
'solid_theme': '単色テーマ',

// 検索エンジン
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': '検索エンジンを選択',

// メッセージとアラート
'error': 'エラー',
'success': '成功',
'warning': '警告',
'info': '情報',
'no_internet': 'インターネット接続がありません',
'loading': '読み込み中...',
'please_wait': 'お待ちください...',
'are_you_sure': 'よろしいですか？',
'cannot_undo': 'この操作は元に戻せません。',
'delete_all_confirmation': 'すべてのデータを削除してもよろしいですか？',
'language_changed': '言語が正常に変更されました',

// プライバシーとセキュリティ
'clear_cache': 'キャッシュをクリア',
'clear_cookies': 'Cookieをクリア',
'clear_browsing_data': '閲覧データをクリア',
'cache_cleared': 'キャッシュをクリアしました',
'cookies_cleared': 'Cookieをクリアしました',

// 共有
'share_url': 'URLを共有',
'share_via': '共有方法',
'copied_to_clipboard': 'クリップボードにコピーしました',

// その他
'version': 'バージョン',
'about': 'について',
'help': 'ヘルプ',
'feedback': 'フィードバック',
'rate_app': 'アプリを評価',
'privacy_policy': 'プライバシーポリシー',
'terms_of_service': '利用規約',

// 設定ページの追加キー
'search_engine_description': 'アドレスバーに入力された検索語に使用されます',
'request_desktop_description': 'YouTubeのような動画ウェブサイトは、PiP（ピクチャーインピクチャー）やデバイスロック中の音楽再生に関して、通常デスクトップモードの方がうまく機能します。ただし、すべてのウェブサイトが同じように機能するわけではないため、このスイッチをオン/オフして最良の結果を得ることをお勧めします。',
'delete_all_data_description': 'ブックマークと設定を除くすべての保存済みデータを削除します。',
'delete_all_data_question': 'すべてのデータを削除しますか？',
'delete_all_data_confirm': 'すべての保存済みデータを削除してもよろしいですか？',
'no': 'いいえ',
'yes': 'はい',
'all_data_deleted': 'すべてのデータが削除されました',
'delete_failed': '削除に失敗しました',
'share_this_app': 'このアプリを共有',
'rate_this_app': 'このアプリを評価',
'send_feedback': 'フィードバックを送信',
'find_us_on_twitter': 'Twitterで私たちを見つける',
'find_us_on_reddit': 'Redditで私たちを見つける',
'could_not_open_app_store': 'アプリストアを開けませんでした',
'no_email_app': 'メールアプリが見つかりませんでした。メールクライアントをインストールしてください。',
'could_not_open_email': 'メールアプリを開けませんでした',
'could_not_open_twitter': 'Twitterを開けませんでした',
'could_not_open_reddit': 'Redditを開けませんでした',
'support_code': 'サポートコード',
'support_code_copied': 'サポートコードをクリップボードにコピーしました',
'home_page': 'ホームページ',
'tap_to_set_homepage': 'タップしてホームページURLを設定',
'reset_to_default': 'デフォルトにリセット',
'set_to_google': 'Googleに設定',
'homepage_reset': 'ホームページがGoogleにリセットされました',
'homepage_updated': 'ホームページが正常に更新されました！',
'no_bookmarks_count': 'ブックマークなし',
'bookmark_singular': 'ブックマーク',
'bookmarks_plural': 'ブックマーク',
'history_disabled': '履歴は無効です',
'no_history_count': '履歴なし',
'history_singular': '履歴項目',
'history_plural': '履歴項目',
'error_loading_bookmarks': 'ブックマークの読み込みエラー',
'error_loading_history': '履歴の読み込みエラー',

// カスタムボタンバー画面
'customize_bars_buttons': 'バーとボタンのカスタマイズ',
'navigation_bar_buttons': 'ナビゲーションバーのボタン',
'show_home_button': 'ホームボタンを表示',
'show_bookmarks_button': 'ブックマークボタンを表示',
'show_history_button': '履歴ボタンを表示',
'show_reload_button': '再読み込みボタンを表示',
'show_desktop_website_button': 'デスクトップサイトボタンを表示',
'show_share_button': '共有ボタンを表示',
'show_downloads_button': 'ダウンロードボタンを表示',
'buttons_in_options_menu': '非表示の場合、ボタンは代わりにオプションメニューに表示されます。',
'full_screen_button': '全画面ボタン',
'hide_full_screen_button': '全画面ボタンを非表示',
'smaller_full_screen_button': 'より小さな全画面ボタン',
'place_at_the_top': '上部に配置',
'place_on_the_left': '左側に配置',
'portrait_mode': 'ポートレートモード',
'swap_bar_positions': 'バーの位置を入れ替え',
'show_address_bar': 'アドレスバーを表示',
'show_zoom_bar': 'ズームバーを表示',

// テーマカスタム画面
'dynamic_themes': '動的テーマ',
'theme_auto_change_description': 'システムの明暗設定に応じてテーマの明るさが自動的に変更されます。',
'solid_themes': '単色テーマ',
'auto_dark_mode': '自動ダークモード',
'auto_dark_mode_description': '日没時間に基づくダークモード',
'current_mode': '現在',
'mode': 'モード',
'sunrise': '日の出',
'sunset': '日没',
'next_switch_in': '次の切り替えまで',
'manual_theme_selection': '手動テーマ選択',
'follow_system_setting': 'システム設定に従う',
'always_light_theme': '常にライトテーマを使用',
'always_dark_theme': '常にダークテーマを使用',
'theme_blue': '青',
'theme_orange': 'オレンジ',
'theme_green': '緑',
'theme_purple': '紫',
'theme_red': '赤',
'theme_teal': '青緑',
'theme_indigo': '藍色',
'theme_yellow': '黄',
'solid_blue': '単色青',
'solid_orange': '単色オレンジ',
'solid_green': '単色緑',
'solid_purple': '単色紫',
'solid_pink': '単色ピンク',
'solid_spring': '単色スプリンググリーン',
'solid_theme_changed': '単色テーマが以下に変更されました',

// アプリアイコン名
'icon_default': 'デフォルト',
'icon_grey': 'グレー',
'icon_blue': '青',
'icon_green': '緑',
'icon_green_blue': '緑青',
'icon_pink_purple': 'ピンク紫',
'icon_red_orange': '赤橙',
'icon_yellow_green': '黄緑',
'icon_yellow_white': '黄白',

// アプリアイコン選択画面
'error_prefix': 'エラー'






    },
    'pt':{
      // Configurações
'setting': 'Configurações',
'themes': 'Temas',
'theme_description': 'Escolha o modo de tema e as configurações automáticas do modo escuro.',
'app_icon': 'Ícone do aplicativo',
'search_engine': 'Mecanismo de busca',
'request_desktop_website': 'Solicitar site para computador',
'custom_bar_button': 'Personalizar barras e botões',
'language_settings': 'Configurações de idioma',
'delete_all_data': 'Excluir todos os dados',
'share_app': 'Compartilhar aplicativo',
'other_settings': 'Outras configurações',
'upgrade_to_pro': 'Atualizar para Pro',
'our_other_apps': 'Nossos outros aplicativos',
'restore_tabs_startup': 'Restaurar abas na inicialização',
'restore_tabs_description': 'Salva automaticamente todas as abas abertas e as restaura na inicialização do aplicativo.',
'allow_popups': 'Permitir pop-ups',
'popups_allowed_description': 'Sites podem abrir novas janelas e abas',
'popups_blocked_description': 'Pop-ups bloqueados. Formulários de login e pagamento podem não funcionar',
'privacy_settings': 'Configurações de privacidade',
'edit_homepage_url': 'Editar URL da página inicial',

// Tela de idioma
'select_language': 'Selecionar idioma',
'language_description': 'Escolha o idioma de sua preferência para o aplicativo.',
'english': 'Inglês',
'vietnamese': 'Vietnamita',
'current_language': 'Idioma atual',

// Comum
'close': 'Fechar',
'cancel': 'Cancelar',
'ok': 'OK',
'save': 'Salvar',
'delete': 'Excluir',
'confirm': 'Confirmar',
'search': 'Buscar',
'clear': 'Limpar',
'done': 'Concluído',
'edit': 'Editar',
'add': 'Adicionar',
'remove': 'Remover',
'share': 'Compartilhar',
'copy': 'Copiar',
'paste': 'Colar',
'cut': 'Cortar',
'select_all': 'Selecionar tudo',

// Página inicial
'homepage': 'Página inicial',
'bookmarks': 'Marcadores',
'history': 'Histórico',
'downloads': 'Downloads',
'tabs': 'Abas',
'set_as_homepage': 'Definir como página inicial',
'remove_homepage': 'Remover página inicial',

// Navegador
'new_tab': 'Nova aba',
'close_tab': 'Fechar aba',
'refresh': 'Atualizar',
'forward': 'Avançar',
'back': 'Voltar',
'stop': 'Parar',
'reload': 'Recarregar',
'go_to': 'Ir para',
'search_or_url': 'Buscar ou inserir URL',
'desktop_site': 'Site para computador',
'mobile_site': 'Site móvel',
'go_to_homepage': 'Ir para a página inicial',
'view_bookmarks': 'Ver marcadores',
'view_history': 'Ver histórico',
'reload_page': 'Recarregar página',
'toggle_fullscreen': 'Alternar tela cheia',
'switch_to_desktop': 'Mudar para o site para computador',
'switch_to_mobile': 'Mudar para o site móvel',
'share_this_page': 'Compartilhar esta página',
'add_to_bookmarks': 'Adicionar aos marcadores',
'open_in_chrome': 'Abrir no Chrome',
'open_in_safari': 'Abrir no Safari',
'open_in_edge': 'Abrir no Edge',
'open_in_browser': 'Abrir no navegador',
'bookmarked_title': 'Adicionado aos marcadores',
'cannot_save_empty_url': 'Não é possível salvar: o URL está vazio',
'set_homepage_success': 'Definido como página inicial com sucesso',
'error_saving_homepage': 'Erro ao salvar a página inicial',
'cannot_open_url': 'Não é possível abrir',

// Marcadores
'add_bookmark': 'Adicionar marcador',
'edit_bookmark': 'Editar marcador',
'delete_bookmark': 'Excluir marcador',
'bookmark_added': 'Marcador adicionado',
'bookmark_removed': 'Marcador removido',
'no_bookmarks': 'Ainda sem marcadores',
'bookmark_title': 'Título',
'bookmark_url': 'URL',
'all_bookmarks': 'Todos os marcadores',
'clear_all_bookmarks': 'Limpar todos os marcadores',
'add_current_page': 'Adicionar página atual',
'delete_all_bookmarks': 'Excluir todos os marcadores',
'please_enter_title': 'Por favor, insira um título',
'please_enter_url': 'Por favor, insira um URL',
'drag_to_reorder': 'Arraste para reordenar',
'delete_bookmark_confirm': 'Tem certeza de que deseja excluir?',
'bookmark_deleted': 'Marcador excluído',
'undo': 'Desfazer',

// Histórico
'clear_history': 'Limpar histórico',
'no_history': 'Ainda sem histórico',
'today': 'Hoje',
'yesterday': 'Ontem',
'this_week': 'Esta semana',
'this_month': 'Este mês',
'older': 'Mais antigo',
'search_history': 'Buscar histórico',
'delete_history_item': 'Excluir item do histórico',
'history_cleared': 'Histórico limpo',
'enable_history': 'Habilitar histórico',
'delete_history': 'Excluir histórico',
'delete_history_confirm': 'Tem certeza de que deseja excluir?',
'history_deleted': 'Histórico excluído',
'history_tip': 'DICA: O botão de histórico pode ser adicionado à barra de navegação nas configurações',
'history_max_tip': 'O número máximo de itens do histórico é 100. Itens mais antigos começarão a ser excluídos automaticamente quando o máximo for atingido',
'days_ago': 'd atrás',
'hours_ago': 'h atrás',
'minutes_ago': 'm atrás',
'just_now': 'Agora mesmo',

// Downloads
'download': 'Download',
'downloading': 'Baixando',
'download_complete': 'Download concluído',
'download_failed': 'Download falhou',
'download_cancelled': 'Download cancelado',
'pause_download': 'Pausar download',
'resume_download': 'Retomar download',
'cancel_download': 'Cancelar download',
'open_file': 'Abrir arquivo',
'delete_download': 'Excluir download',
'no_downloads': 'Ainda sem downloads',
'clear_all_downloads': 'Limpar todos os downloads',
'clear_all_downloads_confirm': 'Tem certeza de que deseja remover todos os downloads? Esta ação não pode ser desfeita.',
'files_download_appear': 'Os arquivos que você baixar aparecerão aqui',
'loading_downloads': 'Carregando downloads...',
'error_loading_downloads': 'Erro ao carregar downloads',
'retry': 'Tentar novamente',
'pending': 'Pendente',
'completed': 'Concluído',
'failed': 'Falhou',
'paused': 'Pausado',
'pause': 'Pausar',
'resume': 'Retomar',
'options': 'Opções',
'clear_all_downloads_tooltip': 'Limpar todos os downloads',

// Abas
'locked_tab': 'Aba bloqueada',
'unlock_tab': 'Desbloquear aba',
'lock_tab': 'Bloquear aba',
'close_all_tabs': 'Fechar todas',
'no_tabs': 'Nenhuma aba aberta',

// Tema
'light_mode': 'Modo Claro',
'dark_mode': 'Modo Escuro',
'auto_mode': 'Modo Automático',
'system_default': 'Padrão do Sistema',
'theme_color': 'Cor do Tema',
'solid_theme': 'Tema Sólido',

// Motores de Busca
'google': 'Google',
'bing': 'Bing',
'yahoo': 'Yahoo',
'duckduckgo': 'DuckDuckGo',
'baidu': 'Baidu',
'ecosia': 'Ecosia',
'select_search_engine': 'Selecionar Motor de Busca',

// Mensagens & Alertas
'error': 'Erro',
'success': 'Sucesso',
'warning': 'Aviso',
'info': 'Informação',
'no_internet': 'Sem conexão com a internet',
'loading': 'Carregando...',
'please_wait': 'Por favor, aguarde...',
'are_you_sure': 'Tem certeza?',
'cannot_undo': 'Esta ação não pode ser desfeita.',
'delete_all_confirmation': 'Tem certeza de que deseja excluir todos os dados?',
'language_changed': 'Idioma alterado com sucesso',

// Privacidade & Segurança
'clear_cache': 'Limpar Cache',
'clear_cookies': 'Limpar Cookies',
'clear_browsing_data': 'Limpar Dados de Navegação',
'cache_cleared': 'Cache limpo',
'cookies_cleared': 'Cookies limpos',

// Compartilhar
'share_url': 'Compartilhar URL',
'share_via': 'Compartilhar via',
'copied_to_clipboard': 'Copiado para a área de transferência',

// Outros
'version': 'Versão',
'about': 'Sobre',
'help': 'Ajuda',
'feedback': 'Feedback',
'rate_app': 'Avaliar App',
'privacy_policy': 'Política de Privacidade',
'terms_of_service': 'Termos de Serviço',

// Chaves Adicionais da Página de Configurações
'search_engine_description': 'Usado para termos de busca inseridos na barra de endereço',
'request_desktop_description': 'Sites de vídeo como o YouTube geralmente funcionam melhor no modo de computador em termos de Picture in Picture e reprodução de música com o dispositivo bloqueado. No entanto, nem todos os sites funcionam da mesma maneira, você pode tentar ligar e desligar este interruptor para obter os melhores resultados.',
'delete_all_data_description': 'Exclui todos os dados salvos, exceto marcadores e configurações.',
'delete_all_data_question': 'Excluir todos os dados?',
'delete_all_data_confirm': 'Tem certeza de que deseja excluir todos os dados salvos?',
'no': 'Não',
'yes': 'Sim',
'all_data_deleted': 'Todos os dados foram excluídos',
'delete_failed': 'Falha ao excluir',
'share_this_app': 'Compartilhar este App',
'rate_this_app': 'Avaliar este App',
'send_feedback': 'Enviar Feedback',
'find_us_on_twitter': 'Encontre-nos no Twitter',
'find_us_on_reddit': 'Encontre-nos no Reddit',
'could_not_open_app_store': 'Não foi possível abrir a loja de aplicativos',
'no_email_app': 'Nenhum aplicativo de e-mail encontrado. Instale um cliente de e-mail.',
'could_not_open_email': 'Não foi possível abrir o aplicativo de e-mail',
'could_not_open_twitter': 'Não foi possível abrir o Twitter',
'could_not_open_reddit': 'Não foi possível abrir o Reddit',
'support_code': 'Código de Suporte',
'support_code_copied': 'Código de suporte copiado para a área de transferência',
'home_page': 'Página Inicial',
'tap_to_set_homepage': 'Toque para definir o URL da página inicial',
'reset_to_default': 'Redefinir para o padrão',
'set_to_google': 'Definir para Google',
'homepage_reset': 'Página inicial redefinida para Google',
'homepage_updated': 'Página inicial atualizada com sucesso!',
'no_bookmarks_count': 'Nenhum marcador',
'bookmark_singular': 'marcador',
'bookmarks_plural': 'marcadores',
'history_disabled': 'Histórico desativado',
'no_history_count': 'Sem histórico',
'history_singular': 'item de histórico',
'history_plural': 'itens de histórico',
'error_loading_bookmarks': 'Erro ao carregar marcadores',
'error_loading_history': 'Erro ao carregar histórico',

// Tela de Barra de Botões Personalizada
'customize_bars_buttons': 'Personalizar Barras & Botões',
'navigation_bar_buttons': 'BOTÕES DA BARRA DE NAVEGAÇÃO',
'show_home_button': 'Mostrar Botão de Início',
'show_bookmarks_button': 'Mostrar Botão de Marcadores',
'show_history_button': 'Mostrar Botão de Histórico',
'show_reload_button': 'Mostrar Botão de Recarregar',
'show_desktop_website_button': 'Mostrar Botão de Site para Computador',
'show_share_button': 'Mostrar Botão de Compartilhar',
'show_downloads_button': 'Mostrar Botão de Downloads',
'buttons_in_options_menu': 'Quando ocultos, os botões aparecem no menu de opções.',
'full_screen_button': 'BOTÃO DE TELA CHEIA',
'hide_full_screen_button': 'Ocultar Botão de Tela Cheia',
'smaller_full_screen_button': 'Botão de Tela Cheia Menor',
'place_at_the_top': 'Colocar no Topo',
'place_on_the_left': 'Colocar na Esquerda',
'portrait_mode': 'MODO RETRATO',
'swap_bar_positions': 'Trocar Posições das Barras',
'show_address_bar': 'Mostrar Barra de Endereço',
'show_zoom_bar': 'Mostrar Barra de Zoom',

// Tela de Tema Personalizado
'dynamic_themes': 'Temas Dinâmicos',
'theme_auto_change_description': 'O brilho do tema muda automaticamente de acordo com as configurações de luz/escuridão do sistema.',
'solid_themes': 'Temas Sólidos',
'auto_dark_mode': 'Modo Escuro Automático',
'auto_dark_mode_description': 'Modo escuro baseado na hora do pôr do sol',
'current_mode': 'Atual',
'mode': 'modo',
'sunrise': 'Nascer do sol',
'sunset': 'Pôr do sol',
'next_switch_in': 'Próxima mudança em',
'manual_theme_selection': 'Seleção Manual do Tema',
'follow_system_setting': 'Seguir configuração do sistema',
'always_light_theme': 'Sempre usar tema claro',
'always_dark_theme': 'Sempre usar tema escuro',
'theme_blue': 'Azul',
'theme_orange': 'Laranja',
'theme_green': 'Verde',
'theme_purple': 'Roxo',
'theme_red': 'Vermelho',
'theme_teal': 'Verde-azulado',
'theme_indigo': 'Índigo',
'theme_yellow': 'Amarelo',
'solid_blue': 'Azul Sólido',
'solid_orange': 'Laranja Sólido',
'solid_green': 'Verde Sólido',
'solid_purple': 'Roxo Sólido',
'solid_pink': 'Rosa Sólido',
'solid_spring': 'Verde Primavera Sólido',
'solid_theme_changed': 'Tema sólido alterado para',

// Nomes dos Ícones do App
'icon_default': 'Padrão',
'icon_grey': 'Cinza',
'icon_blue': 'Azul',
'icon_green': 'Verde',
'icon_green_blue': 'VerdeAzul',
'icon_pink_purple': 'RosaRoxo',
'icon_red_orange': 'Vermelho-Laranja',
'icon_yellow_green': 'AmareloVerde',
'icon_yellow_white': 'AmareloBranco',

// Selecionar Tela de Ícone do App
'error_prefix': 'Erro'






    },
  };

  String translate(String key) {
    // Try to get translation for current language
    String? translation;
    
    // First try full locale (e.g., zh_TW)
    if (locale.countryCode != null) {
      final fullLocale = '${locale.languageCode}_${locale.countryCode}';
      translation = _localizedValues[fullLocale]?[key];
    }
    
    // If not found, try just language code (e.g., zh)
    translation ??= _localizedValues[locale.languageCode]?[key];
    
    // If not found, try fallback to English if not English already
    if (translation == null && locale.languageCode != 'en') {
      translation = _localizedValues['en']?[key];
    }
    
    // If still not found, return the key itself
    translation ??= key;
    
    return translation;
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
  String get baidu => translate('baidu');
  String get ecosia => translate('ecosia');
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
  
  // Additional getters for missing translations
  String get privacySettingsDescription => translate('privacy_settings_description');
  String get homepageSetting => translate('homepage_setting');
  String get homepageDescription => translate('homepage_description');
  String get desktopSiteDescription => translate('desktop_site_description');
  String get deleteDataDescription => translate('delete_data_description');
  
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
  String get noTitle => translate('no_title');
  String get noUrl => translate('no_url');
  String get noBookmarksCount => translate('no_bookmarks_count');
  String get bookmarkSingular => translate('bookmark_singular');
  String get bookmarksPlural => translate('bookmarks_plural');
  String get historyDisabled => translate('history_disabled');
  String get noHistoryCount => translate('no_history_count');
  String get historySingular => translate('history_singular');
  String get historyPlural => translate('history_plural');
  String get errorLoadingBookmarks => translate('error_loading_bookmarks');
  String get errorLoadingHistory => translate('error_loading_history');
  
  // App Icon Names
  String get iconDefault => translate('icon_default');
  String get iconGrey => translate('icon_grey');
  String get iconBlue => translate('icon_blue');
  String get iconGreen => translate('icon_green');
  String get iconGreenBlue => translate('icon_green_blue');
  String get iconPinkPurple => translate('icon_pink_purple');
  String get iconRedOrange => translate('icon_red_orange');
  String get iconYellowGreen => translate('icon_yellow_green');
  String get iconYellowWhite => translate('icon_yellow_white');
  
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
    final supportedCodes = ['en', 'vi', 'zh', 'es', 'fr', 'de', 'ja', 'ko', 'ru', 'pt'];
    // Check if the language code is supported (ignore country codes for now)
    return supportedCodes.contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
