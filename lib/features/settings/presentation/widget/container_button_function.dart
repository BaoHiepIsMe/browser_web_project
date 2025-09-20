import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/homepage/homepage.dart';
import 'package:browser_web_project/features/bookmark/bookmark.dart';
import 'package:browser_web_project/features/history/history.dart';

class Home_Book_History extends StatefulWidget {
  const Home_Book_History({super.key});

  @override
  State<Home_Book_History> createState() => _Home_Book_HistoryState();
}

class _Home_Book_HistoryState extends State<Home_Book_History> {

  @override
  void initState() {
    super.initState();
    // Load homepage, bookmarks and history when widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomepageCubit>().loadHomepage();
      context.read<BookmarkCubit>().loadBookmarks();
      context.read<HistoryCubit>().loadHistory();
    });
  }

  void _showHomepageOptions(BuildContext context, String currentUrl) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: BrowserColors.getSurfaceColor(isDarkMode),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (BuildContext context) {
        return Container(
          
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: BrowserColors.getBorderColor(isDarkMode),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 16),
              ListTile(
                leading: Icon(Icons.edit, color: BrowserColors.getAccentColor(isDarkMode)),
                title: Text(
                  'Edit Homepage URL',
                  style: TextStyle(color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showEditHomepageDialog(context, currentUrl);
                },
              ),
              ListTile(
                leading: Icon(Icons.refresh, color: BrowserColors.getAccentColor(isDarkMode)),
                title: Text(
                  'Reset to Default',
                  style: TextStyle(color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                ),
                subtitle: Text(
                  'Set to Google',
                  style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                ),
                onTap: () {
                  Navigator.pop(context);
                  context.read<HomepageCubit>().saveHomepage(
                    HomePageEntity(url: 'https://www.google.com')
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          Icon(Icons.refresh, color: Colors.white),
                          SizedBox(width: 8),
                          Text('Homepage reset to Google'),
                        ],
                      ),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showEditHomepageDialog(BuildContext context, String currentUrl) async {
    final result = await CommonDialog.showInput(
      context: context,
      title: 'Edit Homepage URL',
      label: 'Homepage URL',
      hintText: 'e.g., https://www.google.com',
      initialValue: currentUrl,
      icon: Icons.home,
      keyboardType: TextInputType.url,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter a URL';
        }
        return null;
      },
    );

    if (result != null && context.mounted) {
      // Validate and format URL
      String finalUrl = result;
      if (!result.startsWith('http://') && !result.startsWith('https://')) {
        if (RegExp(r'^[a-zA-Z0-9\-\.]+\.[a-z]{2,}$').hasMatch(result)) {
          finalUrl = 'https://$result';
        } else {
          finalUrl = 'https://www.google.com/search?q=${Uri.encodeComponent(result)}';
        }
      }
      
      context.read<HomepageCubit>().saveHomepage(
        HomePageEntity(url: finalUrl),
      );
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              const Expanded(
                child: Text('Homepage updated successfully!'),
              ),
            ],
          ),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: 25),
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            // Home Page with BlocBuilder to show current URL
            BlocBuilder<HomepageCubit, HomepageState>(
              builder: (context, state) {
                return state.when(
                  initial: () => ListTile(
                    leading: Icon(Icons.home, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Home Page', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Tap to set homepage URL', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    
                    onTap: () => _showEditHomepageDialog(context, 'https://www.google.com'),
                  ),
                  loading: () => ListTile(
                    leading: Icon(Icons.home, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Home Page', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Loading...', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    trailing: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          BrowserColors.getAccentColor(isDarkMode),
                        ),
                      ),
                    ),
                  ),
                  loaded: (url) => ListTile(
                    leading: Icon(Icons.home, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Home Page', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      url.length > 45 ? '${url.substring(0, 42)}...' : url,
                      style: TextStyle(
                        color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                        fontSize: 13,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        
                       
                        
                      ],
                    ),
                    onTap: () => _showEditHomepageDialog(context, url),
                    onLongPress: () => _showHomepageOptions(context, url),
                  ),
                  error: (message) => ListTile(
                    leading: Icon(Icons.home, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Home Page', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Tap to set homepage URL', 
                      style: TextStyle(color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError),
                    ),
                    
                    onTap: () => _showEditHomepageDialog(context, 'https://www.google.com'),
                  ),
                );
              },
            ),
            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),

            // Bookmarks
            BlocBuilder<BookmarkCubit, BookmarkState>(
              builder: (context, state) {
                return state.when(
                  initial: () => ListTile(
                    leading: Icon(Icons.bookmark_border_outlined, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Bookmarks', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Loading...', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios, 
                      color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                      size: 16,
                    ),
                    onTap: () => Navigator.pushNamed(context, '/bookmarks'),
                  ),
                  loading: () => ListTile(
                    leading: Icon(Icons.bookmark_border_outlined, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Bookmarks', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Loading...', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    trailing: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          BrowserColors.getAccentColor(isDarkMode),
                        ),
                      ),
                    ),
                  ),
                  loaded: (bookmarks) {
                    int bookmarkCount = bookmarks.length;
                    String subtitle = bookmarkCount == 0 
                      ? 'No bookmarks'
                      : '$bookmarkCount bookmark${bookmarkCount == 1 ? '' : 's'}';
                    
                    return ListTile(
                      leading: Icon(Icons.bookmark_border_outlined, color: BrowserColors.getAccentColor(isDarkMode)),
                      title: Text(
                        'Bookmarks', 
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                      subtitle: Text(
                        subtitle, 
                        style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios, 
                        color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                        size: 16,
                      ),
                      onTap: () => Navigator.pushNamed(context, '/bookmarks'),
                    );
                  },
                  error: (message) => ListTile(
                    leading: Icon(Icons.bookmark_border_outlined, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'Bookmarks', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Error loading bookmarks', 
                      style: TextStyle(color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios, 
                      color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                      size: 16,
                    ),
                    onTap: () => Navigator.pushNamed(context, '/bookmarks'),
                  ),
                );
              },
            ),

            Divider(
              height: 1, 
              indent: 56,
              color: BrowserColors.getBorderColor(isDarkMode),
            ),

            // History
            BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                return state.when(
                  initial: () => ListTile(
                    leading: Icon(Icons.history, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'History', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Loading...', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios, 
                      color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                      size: 16,
                    ),
                    onTap: () => Navigator.pushNamed(context, '/history'),
                  ),
                  loading: () => ListTile(
                    leading: Icon(Icons.history, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'History', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Loading...', 
                      style: TextStyle(color: BrowserColors.getSecondaryTextColor(isDarkMode)),
                    ),
                    trailing: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          BrowserColors.getAccentColor(isDarkMode),
                        ),
                      ),
                    ),
                  ),
                  loaded: (items, enabled) {
                    int historyCount = items.length;
                    String subtitle;
                    
                    if (!enabled) {
                      subtitle = 'History disabled';
                    } else if (historyCount == 0) {
                      subtitle = 'No history';
                    } else {
                      subtitle = '$historyCount history item${historyCount == 1 ? '' : 's'}';
                    }
                    
                    return ListTile(
                      leading: Icon(Icons.history, color: BrowserColors.getAccentColor(isDarkMode)),
                      title: Text(
                        'History', 
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: BrowserColors.getPrimaryTextColor(isDarkMode),
                        ),
                      ),
                      subtitle: Text(
                        subtitle, 
                        style: TextStyle(
                          color: !enabled 
                            ? (isDarkMode ? Colors.orange[300] : Colors.orange[600])
                            : BrowserColors.getSecondaryTextColor(isDarkMode)
                        )
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios, 
                        color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                        size: 16,
                      ),
                      onTap: () => Navigator.pushNamed(context, '/history'),
                    );
                  },
                  error: (message) => ListTile(
                    leading: Icon(Icons.history, color: BrowserColors.getAccentColor(isDarkMode)),
                    title: Text(
                      'History', 
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: BrowserColors.getPrimaryTextColor(isDarkMode),
                      ),
                    ),
                    subtitle: Text(
                      'Error loading history', 
                      style: TextStyle(color: isDarkMode ? BrowserColors.darkError : BrowserColors.lightError),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios, 
                      color: BrowserColors.getSecondaryTextColor(isDarkMode), 
                      size: 16,
                    ),
                    onTap: () => Navigator.pushNamed(context, '/history'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
