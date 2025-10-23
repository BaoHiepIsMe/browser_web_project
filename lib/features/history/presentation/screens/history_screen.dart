import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/features/history/history.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: BlocBuilder<HistoryCubit, HistoryState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loaded: (items, enabled) {
                      return ListView(
                        children: [
                          _buildEnableSwitch(context, enabled),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Text(
                              context.l10n.historyTip,
                              style: TextStyle(
                                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ...items.map(
                            (item) => _buildHistoryItem(item, context),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              context.l10n.historyMaxTip,
                              style: TextStyle(
                                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      );
                    },
                    orElse:
                        () => const Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.close, color: BrowserColors.getPrimaryTextColor(isDarkMode)),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              context.l10n.history,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              context.read<HistoryCubit>().clearAllHistory();
            },
            child: Text(
              context.l10n.clear,
              style: TextStyle(
                color: BrowserColors.darkError, 
                fontWeight: FontWeight.bold
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnableSwitch(BuildContext context, bool enabled) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: BrowserColors.getBorderColor(isDarkMode),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.history, 
            color: iconColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.enableHistory,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ),
          Switch(
            value: enabled,
            onChanged:
                (value) => context.read<HistoryCubit>().toggleEnable(value),
            activeColor: iconColor,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(HistoryEntity item, BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Dismissible(
        key: Key(item.url),
        direction: DismissDirection.endToStart,
        confirmDismiss: (direction) => _showDeleteConfirmation(context, item),
        background: _buildDismissBackground(context),
        onDismissed: (direction) => _onDismissed(context, item),
        child: Container(
          decoration: BoxDecoration(
            color: BrowserColors.getCardColor(isDarkMode),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: BrowserColors.getBorderColor(isDarkMode),
              width: 0.5,
            ),
            
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: GestureDetector(
              onTap: () {
                final url = item.url;
                if (url.isNotEmpty) {
                  // Instead of creating new HomeScreen, pop back with URL
                  Navigator.pop(context, url);
                }
              },
              child: Row(
                children: [
                  // History icon
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.history,
                      color: iconColor,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // History content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: BrowserColors.getPrimaryTextColor(isDarkMode),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                item.url,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: BrowserColors.getSecondaryTextColor(isDarkMode),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              ' • ${_formatTimestamp(context, item.timestamp)}',
                              style: TextStyle(
                                fontSize: 13,
                                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Delete button
                  
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDismissBackground(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: BrowserColors.darkError,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.delete,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context, HistoryEntity item) async {
    return await CommonDialog.showConfirmation(
      context: context,
      title: context.l10n.deleteHistory,
      message: '${context.l10n.deleteHistoryConfirm} "${item.title}"?',
      confirmText: context.l10n.delete,
      icon: Icons.history,
      isDestructive: true,
    );
  }

  void _onDismissed(BuildContext context, HistoryEntity item) {
    context.read<HistoryCubit>().remove(item.url);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${context.l10n.historyDeleted} "${item.title}"'),
        duration: const Duration(seconds: 3),
        backgroundColor: BrowserColors.darkError,
        action: SnackBarAction(
          label: context.l10n.undo,
          textColor: Colors.white,
          onPressed: () {
            context.read<HistoryCubit>().add(item);
          },
        ),
      ),
    );
  }

  String _formatTimestamp(BuildContext context, DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}${context.l10n.daysAgo}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}${context.l10n.hoursAgo}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}${context.l10n.minutesAgo}';
    } else {
      return context.l10n.justNow;
    }
  }
}
