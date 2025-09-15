import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:browser_web_project/features/container_tab/domain/entities/tab_entity.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
    return Scaffold(
      backgroundColor: Colors.blue,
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
                        padding: const EdgeInsets.all(12),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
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

                          return Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (!isEmptyTab) {
                                    context.read<TabCubit>().setCurrentTab(
                                      tab.id,
                                    ); // đặt id tab hiện tại
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) =>
                                                HomeScreen(url: tab.url),
                                      ),
                                    );
                                  } else {
                                    context.read<TabCubit>().setCurrentTab(
                                      tab.id,
                                    ); // đặt id tab hiện tại
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (context) => HomeScreen(
                                              url: " https://www.google.com",
                                            ),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        isEmptyTab
                                            ? Colors.white
                                            : Colors.lightBlue[100],
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: Center(
                                    child:
                                        isEmptyTab
                                            ? const SizedBox.shrink()
                                            : Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 2,
                                                ),
                                              ),
                                              child: Stack(
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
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
                                                      padding:
                                                          const EdgeInsets.all(
                                                            4,
                                                          ),
                                                      color: Colors.black54,
                                                      child: Text(
                                                        tab.title,
                                                        style: const TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 12,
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
                              Positioned(
                                top: 6,
                                left: 6,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black54,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${tab.id}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ),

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
                                    width: 28,
                                    height: 28,
                                    decoration: const BoxDecoration(
                                      color: Colors.black54,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 18,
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
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Cancel
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.white, fontSize: 16),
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
                    child: const Text(
                      "Close All",
                      style: TextStyle(color: Colors.white, fontSize: 16),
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
    return GestureDetector(
      onTap: () async {
        setState(() => selectedGrid = grid);
        await context.read<TabCubit>().initTabs(grid);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.white : Colors.black26,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget buildEmptyCell() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // ô trống màu trắng
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
      ),
    );
  }
}
