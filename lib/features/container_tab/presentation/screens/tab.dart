import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/features/browser/browser.dart';
import 'package:browser_web_project/features/container_tab/container_tab.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TabContainer extends StatefulWidget {
  const TabContainer({super.key});

  @override
  State<TabContainer> createState() => _TabContainerState();
}

class _TabContainerState extends State<TabContainer> {
  int selectedGrid = 2; // 2 = 2x2, 3 = 3x3, 4 = 4x4

  static const String _gridPrefKey = 'tab_grid_size';

  @override
  void initState() {
    super.initState();
    // Khởi tạo tabs và load tab đang chọn từ bộ nhớ để giữ nguyên khi quay lại
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final tabCubit = context.read<TabCubit>();
      await _loadSavedGrid();
      await tabCubit.initTabs(selectedGrid);
      await tabCubit.loadSavedTabId();
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    // Initialize SizeConfig for responsive sizing
    SizeConfig.init(context);

    // Responsive values
    final gridPadding = SizeConfig.padding;
    final gridSpacing = SizeConfig.widthPercent(2);
    final closeButtonSize = SizeConfig.scaledIconSize(40);
    final closeIconSize = SizeConfig.scaledIconSize(40);
    final borderRadiusValue = SizeConfig.borderRadius;
    final bottomPadding = SizeConfig.heightPercent(1.2);
    final buttonFontSize = SizeConfig.fontSize('body');
    final titleFontSize = SizeConfig.fontSize('caption');

    final themeProvider = Provider.of<AppThemeProvider>(context);
    final themeColor = themeProvider.selectedColor;
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final backgroundColor = themeProvider.getZoomControlColor(isDarkMode);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Grid hiển thị các tab
            Expanded(
              child: BlocBuilder<TabCubit, TabState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    loading:
                        () => const Center(child: CircularProgressIndicator()),
                    success: (tabs) {
                      final maxCells = selectedGrid * selectedGrid;

                      // Dùng map theo id để lấy đúng ô theo id = index+1
                      final Map<int, TabEntity> mapById = {
                        for (final t in tabs) t.id: t,
                      };

                      return GridView.count(
                        crossAxisCount: selectedGrid,
                        padding: EdgeInsets.all(gridPadding),
                        mainAxisSpacing: gridSpacing,
                        crossAxisSpacing: gridSpacing,
                        childAspectRatio: 7 / 12,
                        children: List.generate(maxCells, (index) {
                          final expectedId = index + 1;
                          final tab = mapById[expectedId];

                          if (tab == null) {
                            return buildEmptyCell(); // chưa có tab -> trắng
                          }

                          final bool isEmptyTab =
                              tab.url.isEmpty &&
                              tab.title.isEmpty &&
                              tab.thumbnail.isEmpty;

                          // Get current tab ID from TabCubit to determine if this tab is selected
                          final currentTabId =
                              context.read<TabCubit>().currentTabId;
                          final bool isSelected = tab.id == currentTabId;

                          return Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (!isEmptyTab) {
                                    context.read<TabCubit>().switchToTab(
                                      tab.id,
                                    ); // Thay đổi ở đây
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                HomeScreen(url: tab.url.trim()),
                                      ),
                                    );
                                  } else {
                                    context.read<TabCubit>().switchToTab(
                                      tab.id,
                                    );
                                    final String urlLoad =
                                        "https://www.google.com";
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                HomeScreen(url: urlLoad.trim()),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  decoration: BrowserTheme.getTabContainerDecoration(
                                    backgroundColor:
                                        isDarkMode
                                            ? BrowserColors.darkCard
                                            : AppColors.lightBlue100,
                                    selectedColor:
                                        isDarkMode
                                            ? const Color.fromARGB(
                                              255,
                                              172,
                                              173,
                                              174,
                                            )
                                            : AppColors.white,
                                    // Đánh dấu tab đang chọn để border/đổ bóng
                                    isSelected: isSelected,
                                  ).copyWith(
                                    border: Border.all(
                                      color:
                                          isSelected
                                              ? (themeProvider.isSolidTheme
                                                  ? themeProvider.getTextColor(
                                                    isDarkMode,
                                                  )
                                                  : themeColor)
                                              : isDarkMode
                                              ? BrowserColors.getPrimaryTextColor(
                                                isDarkMode,
                                              )
                                              : AppColors.white,
                                      width:
                                          isSelected
                                              ? AppConstants
                                                  .borderWidthExtraThick
                                              : AppConstants.borderWidthThick,
                                    ),
                                  ),
                                  child: Center(
                                    child:
                                        isEmptyTab
                                            ? const SizedBox.shrink()
                                            : Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    isDarkMode
                                                        ? BrowserColors.darkCard
                                                        : AppColors.white,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      borderRadiusValue,
                                                    ),
                                              ),
                                              child: Stack(
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          borderRadiusValue,
                                                        ),
                                                    child: Image.memory(
                                                      tab.thumbnail,
                                                      fit: BoxFit.cover,
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                    ),
                                                  ),
                                                  if (isSelected && !isEmptyTab)
                                                    Positioned.fill(
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                          color: themeColor
                                                              .withOpacity(0.2),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                borderRadiusValue,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  Positioned(
                                                    bottom: 0,
                                                    left: 0,
                                                    right: 0,
                                                    child: Container(
                                                      padding: EdgeInsets.all(
                                                        SizeConfig.widthPercent(
                                                          2.5,
                                                        ),
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors.black
                                                            .withOpacity(0.54),
                                                        borderRadius: BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                borderRadiusValue,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                borderRadiusValue,
                                                              ),
                                                        ),
                                                      ),
                                                      child: Text(
                                                        tab.title,
                                                        textAlign:
                                                            TextAlign.center,
                                                        style:
                                                            BrowserTheme.getTabTitleStyle(
                                                              color:
                                                                  AppColors
                                                                      .white,
                                                            ).copyWith(
                                                              fontSize:
                                                                  titleFontSize,
                                                            ),
                                                        overflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                  ),
                                ),
                              ),

                              // ID ở góc trên bên trái
                              // Positioned(
                              //   top: 6,
                              //   left: 6,
                              //   child: Container(
                              //     padding: const EdgeInsets.symmetric(
                              //       horizontal: 6,
                              //       vertical: 2,
                              //     ),
                              //     decoration: BoxDecoration(
                              //       color: Colors.black54,
                              //       borderRadius: BorderRadius.circular(8),
                              //     ),
                              //     child: Text(
                              //       '${tab.id}',
                              //       style: const TextStyle(
                              //         color: Colors.white,
                              //         fontSize: 12,
                              //       ),
                              //     ),
                              //   ),
                              // ),

                              // nút đóng (dấu trừ) ở góc trên phải
                              if (!isEmptyTab)
                                Positioned(
                                  top: SizeConfig.heightPercent(0.7),
                                  right: SizeConfig.widthPercent(1.5),
                                  child: GestureDetector(
                                    onTap: () async {
                                      await context.read<TabCubit>().closeTab(
                                        tab.id,
                                      );
                                      await context.read<TabCubit>().initTabs(
                                        selectedGrid,
                                      );
                                    },
                                    child: Container(
                                      width: closeButtonSize,
                                      height: closeButtonSize,
                                      decoration: BoxDecoration(
                                        color:
                                            isDarkMode
                                                ? BrowserColors.darkError
                                                : Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.remove,
                                        color: Colors.white,
                                        size: closeIconSize,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }),
                      );
                    },
                    failure: (msg) => Center(child: Text("Error: $msg")),
                    orElse: () => const SizedBox(),
                  );
                },
              ),
            ),

            // Thanh điều khiển dưới
            Container(
              padding: EdgeInsets.symmetric(
                vertical: bottomPadding,
                horizontal: SizeConfig.widthPercent(3),
              ),
              color: backgroundColor,
              child: Row(
                children: [
                  // Cancel - Fixed width
                  SizedBox(
                    width: SizeConfig.widthPercent(18),
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthPercent(1),
                        ),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.cancel,
                          style: TextStyle(
                            color: iconColor,
                            fontSize: buttonFontSize,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Các nút 2x2, 3x3, 4x4 - Giữa màn hình
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        buildGridButton("2 × 2", 2),
                        SizedBox(width: SizeConfig.widthPercent(1.5)),
                        buildGridButton("3 × 3", 3),
                        SizedBox(width: SizeConfig.widthPercent(1.5)),
                        buildGridButton("4 × 4", 4),
                      ],
                    ),
                  ),

                  // Close All - Fixed width
                  SizedBox(
                    width: SizeConfig.widthPercent(18),
                    child: TextButton(
                      onPressed: () async {
                        await context.read<TabCubit>().closeAllTabs();
                        await context.read<TabCubit>().initTabs(selectedGrid);
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.widthPercent(1),
                        ),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          context.l10n.closeAllTabs,
                          style: TextStyle(
                            color: iconColor,
                            fontSize: buttonFontSize,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Hàm tạo button grid
  Widget buildGridButton(String label, int grid) {
    final bool isSelected = selectedGrid == grid;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final buttonPaddingH = SizeConfig.widthPercent(2.5);
    final buttonPaddingV = SizeConfig.heightPercent(0.8);
    final buttonRadius = SizeConfig.borderRadius * 0.6;
    final gridButtonFontSize = SizeConfig.fontSize('body');

    return GestureDetector(
      onTap: () async {
        setState(() => selectedGrid = grid);
        await _persistGrid(grid);
        await context.read<TabCubit>().initTabs(grid);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: buttonPaddingH,
          vertical: buttonPaddingV,
        ),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? (isDarkMode ? BrowserColors.darkCard : Colors.white)
                  : (isDarkMode
                      ? BrowserColors.darkSurface
                      : const Color.fromARGB(255, 225, 225, 227)),
          borderRadius: BorderRadius.circular(buttonRadius),
          border:
              isSelected
                  ? Border.all(
                    color:
                        isDarkMode
                            ? BrowserColors.getPrimaryTextColor(isDarkMode)
                            : Colors.black.withOpacity(0.2),
                    width: 1.5,
                  )
                  : null,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              color:
                  isDarkMode
                      ? BrowserColors.getPrimaryTextColor(isDarkMode)
                      : Colors.black,
              fontSize: gridButtonFontSize,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildEmptyCell() {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final emptyBorderRadius = SizeConfig.borderRadius;
    final emptyBorderWidth = SizeConfig.widthPercent(0.5);

    return Container(
      decoration: BoxDecoration(
        color:
            isDarkMode
                ? BrowserColors.darkCard
                : Colors.white, // ô trống màu trắng
        borderRadius: BorderRadius.circular(emptyBorderRadius),
        border: Border.all(
          color: isDarkMode ? BrowserColors.darkBorder : Colors.white,
          width: emptyBorderWidth,
        ),
      ),
    );
  }

  Future<void> _persistGrid(int grid) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_gridPrefKey, grid);
    } catch (e) {
      debugPrint('⚠️ Failed to save grid size: $e');
    }
  }

  Future<void> _loadSavedGrid() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getInt(_gridPrefKey);
      if (saved != null && mounted) {
        setState(() => selectedGrid = saved);
      }
    } catch (e) {
      debugPrint('⚠️ Failed to load grid size: $e');
    }
  }
}
