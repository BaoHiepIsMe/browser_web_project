import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';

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
    debugPrint("💾 Restore tabs ENABLED - tabs will be saved on exit");
  } else {
    debugPrint("🗑️ Restore tabs DISABLED - tabs will be cleared on exit");
  }
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: BrowserColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: BrowserColors.getBorderColor(isDarkMode),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(
                    Icons.grid_view,
                    color: BrowserColors.getAccentColor(isDarkMode),
                    size: 20,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Restore Tabs on Start-up',
                    style: TextStyle(
                      fontSize: 20,
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                  ),
                ),
                Switch(
                  value: restoreTabs,
                  activeColor: BrowserColors.getAccentColor(isDarkMode),
                  onChanged: _togglePinnedMode, // ✅ gọi hàm save state
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Automatically saves all open tabs, and restores them at app start-up.',
              style: TextStyle(
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
