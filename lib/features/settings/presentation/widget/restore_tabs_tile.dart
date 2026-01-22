import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:provider/provider.dart';

class RestoreTabsTile extends StatefulWidget {
  const RestoreTabsTile({super.key});

  @override
  _RestoreTabsTileState createState() => _RestoreTabsTileState();
}

class _RestoreTabsTileState extends State<RestoreTabsTile> {
  bool restoreTabs = false;

  @override
  void initState() {
    super.initState();
    _loadPinnedMode(); // ⬅ lấy giá trị thật từ SharedPreferences
  }

  Future<void> _loadPinnedMode() async {
    final value = await context.read<TabCubit>().loadPinnedMode();
    print("value AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA $value");
    if (mounted) {
      setState(() => restoreTabs = value);
    }
  }

  Future<void> _togglePinnedMode(bool val) async {
    setState(() => restoreTabs = val);

    // ❌ KHÔNG XÓA tabs ở đây - để user tiếp tục dùng
    // Chỉ save trạng thái pinned
    await context.read<TabCubit>().togglePinnedMode(val);

    if (val) {
      debugPrint(" Restore tabs ENABLED - tabs will be saved on exit");
    } else {
      debugPrint(" Restore tabs DISABLED - tabs will be cleared on exit");
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); //  Initialize responsive
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        bottom: SizeConfig.padding * 1.56,
      ), //  Responsive padding (25dp equivalent)
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(
                SizeConfig.borderRadius * 0.83,
              ), //  Responsive border radius (10dp equivalent)
              border: Border.all(
                color: BrowserColors.getBorderColor(isDarkMode),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: SizeConfig.padding * 0.625,
                  ), //  Responsive padding (10dp equivalent)
                  child: Icon(
                    Icons.grid_view,
                    color: themeProvider.selectedColor,
                    size: SizeConfig.scaledIconSize(
                      20,
                    ), //  Responsive icon size
                  ),
                ),
                Expanded(
                  child: Text(
                    context.l10n.restoreTabsStartup,
                    style: TextStyle(
                      fontSize: SizeConfig.fontSize(
                        'h2',
                      ), //  Responsive font size
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                  ),
                ),
                Switch(
                  value: restoreTabs,
                  activeThumbColor: BrowserColors.getAccentColor(isDarkMode),
                  inactiveThumbColor: BrowserColors.getSecondaryTextColor(
                    isDarkMode,
                  ),
                  inactiveTrackColor: BrowserColors.getBorderColor(isDarkMode),
                  onChanged: _togglePinnedMode, //  gọi hàm save state
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.padding * 0.625,
            ), //  Responsive padding
            child: Text(
              context.l10n.restoreTabsDescription,
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                fontSize: SizeConfig.fontSize(
                  'caption',
                ), //  Responsive font size
              ),
            ),
          ),
        ],
      ),
    );
  }
}
