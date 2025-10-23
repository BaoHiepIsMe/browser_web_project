import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/features/browser/browser.dart';
import 'package:browser_web_project/features/container_tab/container_tab.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class TabContainer extends StatefulWidget {
  const TabContainer({super.key});

  @override
  State<TabContainer> createState() => _TabContainerState();
}

class _TabContainerState extends State<TabContainer> {
  int selectedGrid = 2; // 2 = 2x2, 3 = 3x3, 4 = 4x4

  @override
  void initState() {
    super.initState();
    context.read<TabCubit>().initTabs(selectedGrid);
  }

  @override
  Widget build(BuildContext context) {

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
                        padding: EdgeInsets.all(AppConstants.spacing12),
                        mainAxisSpacing: AppConstants.tabMainAxisSpacing,
                        crossAxisSpacing: AppConstants.tabCrossAxisSpacing,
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
                                    final String urlLoad = "https://www.google.com";
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder:

                                            (context) => HomeScreen( 
                                              url: urlLoad.trim(),
                                            ),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  decoration:
                                      BrowserTheme.getTabContainerDecoration(
                                        backgroundColor:
                                            isDarkMode
                                                ? BrowserColors.darkCard
                                                : AppColors.lightBlue100,
                                        selectedColor:
                                            isDarkMode
                                                ? BrowserColors.darkSurface
                                                : AppColors.white,
                                        isSelected: isEmptyTab,
                                      ).copyWith(
                                        border: Border.all(
                                          color:
                                              isSelected
                                                  ? themeColor
                                                  : isDarkMode
                                                  ? BrowserColors.darkBorder
                                                  : AppColors.white,
                                          width:
                                              isSelected
                                                  ? AppConstants
                                                      .borderWidthExtraThick
                                                  : AppConstants
                                                      .borderWidthThick,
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
                                                      AppConstants.radius16,
                                                    ),
                                              ),
                                              child: Stack(
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          AppConstants.radius16,
                                                        ),
                                                    child: Image.memory(
                                                      tab.thumbnail,
                                                      fit: BoxFit.cover,
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 0,
                                                    left: 0,
                                                    right: 0,
                                                    child: Container(
                                                      padding: EdgeInsets.all(
                                                        AppConstants.spacing10,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: AppColors.black
                                                            .withOpacity(0.54),
                                                        borderRadius: BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                AppConstants
                                                                    .radius16,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                AppConstants
                                                                    .radius16,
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
                                                                  AppStyles
                                                                      .fontSize12,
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
                              Positioned(
                                top: 6,
                                right: 6,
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
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color:
                                          isDarkMode
                                              ? BrowserColors.darkError
                                              : Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 40,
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
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              color: backgroundColor,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Cancel
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      context.l10n.cancel,
                      style: TextStyle(
                        color: iconColor,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  // Các nút 2x2, 3x3, 4x4
                  Row(
                    children: [
                      buildGridButton("2 × 2", 2),
                      const SizedBox(width: 8),
                      buildGridButton("3 × 3", 3),
                      const SizedBox(width: 8),
                      buildGridButton("4 × 4", 4),
                    ],
                  ),

                  // Close All
                  TextButton(
                    onPressed: () async {
                      await context.read<TabCubit>().closeAllTabs();
                      await context.read<TabCubit>().initTabs(selectedGrid);
                    },
                    child: Text(
                      context.l10n.closeAllTabs,
                      style: TextStyle(
                        color: iconColor,
                        fontSize: 16,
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
    return GestureDetector(
      onTap: () async {
        setState(() => selectedGrid = grid);
        await context.read<TabCubit>().initTabs(grid);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? (isDarkMode ? BrowserColors.darkCard : Colors.white)
                  : (isDarkMode
                      ? BrowserColors.darkSurface
                      : const Color.fromARGB(255, 225, 225, 227)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color:
                isDarkMode
                    ? BrowserColors.getPrimaryTextColor(isDarkMode)
                    : Colors.black,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget buildEmptyCell() {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color:
            isDarkMode
                ? BrowserColors.darkCard
                : Colors.white, // ô trống màu trắng
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode ? BrowserColors.darkBorder : Colors.white,
          width: 2,
        ),
      ),
    );
  }
}
