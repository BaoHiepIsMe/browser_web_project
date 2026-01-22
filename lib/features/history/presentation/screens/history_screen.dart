import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/features/history/history.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive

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
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.padding * 1.88,
                            ), // ✅ Responsive padding (30dp equivalent)
                            child: Text(
                              context.l10n.historyTip,
                              style: TextStyle(
                                color: BrowserColors.getSecondaryTextColor(
                                  isDarkMode,
                                ),
                                fontSize: SizeConfig.fontSize(
                                  'caption',
                                ), // ✅ Responsive font size
                              ),
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.padding,
                          ), // ✅ Responsive spacing
                          ...items.map(
                            (item) => _buildHistoryItem(item, context),
                          ),

                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.padding,
                            ), // ✅ Responsive padding
                            child: Text(
                              context.l10n.historyMaxTip,
                              style: TextStyle(
                                color: BrowserColors.getSecondaryTextColor(
                                  isDarkMode,
                                ),
                                fontSize: SizeConfig.fontSize(
                                  'caption',
                                ), // ✅ Responsive font size
                              ),
                            ),
                          ),
                          SizedBox(
                            height: SizeConfig.padding * 1.5,
                          ), // ✅ Responsive spacing (24dp equivalent)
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
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding, // ✅ Responsive horizontal padding
        vertical:
            SizeConfig.padding *
            0.75, // ✅ Responsive vertical padding (12dp equivalent)
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              Icons.close,
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
              size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
            ),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.l10n.history,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: SizeConfig.fontSize('h3'), // ✅ Responsive font size
                  fontWeight: FontWeight.bold,
                  color: BrowserColors.getPrimaryTextColor(isDarkMode),
                ),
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
                fontWeight: FontWeight.bold,
                fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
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
    final iconColor = themeProvider.selectedColor;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding, // ✅ Responsive horizontal margin
        vertical: SizeConfig.widthPercent(
          1.5,
        ), // ✅ Responsive vertical margin (6dp equivalent)
      ),
      padding: EdgeInsets.symmetric(
        horizontal:
            SizeConfig.padding *
            0.75, // ✅ Responsive horizontal padding (12dp equivalent)
        vertical:
            SizeConfig.padding *
            0.625, // ✅ Responsive vertical padding (10dp equivalent)
      ),
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(
          SizeConfig.borderRadius,
        ), // ✅ Responsive border radius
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
            size: SizeConfig.scaledIconSize(24), // ✅ Responsive icon size
          ),
          SizedBox(
            width: SizeConfig.widthPercent(2.5),
          ), // ✅ Responsive spacing (10dp equivalent)
          Expanded(
            child: Text(
              context.l10n.enableHistory,
              style: TextStyle(
                fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
                fontWeight: FontWeight.bold,
                color: BrowserColors.getPrimaryTextColor(isDarkMode),
              ),
            ),
          ),
          Switch(
            value: enabled,
            onChanged:
                (value) => context.read<HistoryCubit>().toggleEnable(value),
            activeThumbColor: iconColor,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(HistoryEntity item, BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding, // ✅ Responsive horizontal margin
        vertical: SizeConfig.widthPercent(
          1,
        ), // ✅ Responsive vertical margin (4dp equivalent)
      ),
      child: Dismissible(
        key: Key(item.url),
        direction: DismissDirection.endToStart,
        confirmDismiss: (direction) => _showDeleteConfirmation(context, item),
        background: _buildDismissBackground(context),
        onDismissed: (direction) => _onDismissed(context, item),
        child: Container(
          decoration: BoxDecoration(
            color: BrowserColors.getCardColor(isDarkMode),
            borderRadius: BorderRadius.circular(
              SizeConfig.borderRadius,
            ), // ✅ Responsive border radius
            border: Border.all(
              color: BrowserColors.getBorderColor(isDarkMode),
              width: 0.5,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.padding, // ✅ Responsive horizontal padding
              vertical:
                  SizeConfig.padding *
                  0.75, // ✅ Responsive vertical padding (12dp equivalent)
            ),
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
                    width:
                        SizeConfig.buttonHeight *
                        0.83, // ✅ Responsive width (40dp equivalent)
                    height:
                        SizeConfig.buttonHeight *
                        0.83, // ✅ Responsive height (40dp equivalent)
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(
                        SizeConfig.buttonHeight * 0.42,
                      ), // ✅ Responsive border radius (20dp equivalent)
                    ),
                    child: Icon(
                      Icons.history,
                      color: iconColor,
                      size: SizeConfig.scaledIconSize(
                        20,
                      ), // ✅ Responsive icon size
                    ),
                  ),
                  SizedBox(
                    width: SizeConfig.widthPercent(2),
                  ), // ✅ Responsive spacing (8dp equivalent)
                  // History content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: TextStyle(
                            fontSize: SizeConfig.fontSize(
                              'body',
                            ), // ✅ Responsive font size
                            fontWeight: FontWeight.w500,
                            color: BrowserColors.getPrimaryTextColor(
                              isDarkMode,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(
                          height: SizeConfig.widthPercent(0.5),
                        ), // ✅ Responsive spacing (2dp equivalent)
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                item.url,
                                style: TextStyle(
                                  fontSize: SizeConfig.fontSize(
                                    'caption',
                                  ), // ✅ Responsive font size
                                  color: BrowserColors.getSecondaryTextColor(
                                    isDarkMode,
                                  ),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              ' • ${_formatTimestamp(context, item.timestamp)}',
                              style: TextStyle(
                                fontSize: SizeConfig.fontSize(
                                  'caption',
                                ), // ✅ Responsive font size
                                color: BrowserColors.getSecondaryTextColor(
                                  isDarkMode,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: SizeConfig.padding * 0.75,
                  ), // ✅ Responsive spacing (12dp equivalent)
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
        borderRadius: BorderRadius.circular(
          SizeConfig.borderRadius,
        ), // ✅ Responsive border radius
      ),
      alignment: Alignment.centerRight,
      padding: EdgeInsets.only(
        right: SizeConfig.padding * 1.25,
      ), // ✅ Responsive padding (20dp equivalent)
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.delete,
            style: TextStyle(
              color: Colors.white,
              fontSize: SizeConfig.fontSize('h3'), // ✅ Responsive font size
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showDeleteConfirmation(
    BuildContext context,
    HistoryEntity item,
  ) async {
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
