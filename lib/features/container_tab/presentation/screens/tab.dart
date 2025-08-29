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
    context.read<TabCubit>().loadTabs();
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
              child:BlocBuilder<TabCubit,TabState>(
                builder: (context,state){
                  return state.maybeWhen(
                    loading: () => const Center(child: CircularProgressIndicator()),
                      success: (tabs) {
                      return GridView.count(
                        crossAxisCount: selectedGrid,
                        padding: const EdgeInsets.all(12),
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 7 / 12,
                        children: List.generate(
                          selectedGrid * selectedGrid,
                          (index) {
                            if (index >= tabs.length) {
                              return buildEmptyCell();
                            }

                            final TabEntity tab = tabs[index];
                            return GestureDetector(
                              onTap: () {
                                if (tab.isLocked) {
                                  // nếu tab bị khóa -> thông báo
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Unlock premium to use"),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => HomeScreen(url: tab.url),
                                      ),
                                    );                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: tab.isLocked
                                      ? Colors.white
                                      : Colors.lightBlue[100],
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: tab.isLocked
                                      ? const Icon(Icons.lock,
                                          color: Colors.grey, size: 32)
                                      : Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.white, width: 2),
                                    ),
                                    child: Stack(
                                      children: [
                                        ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.memory(
                                        tab.thumbnail,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        color: Colors.black54,
                                        child: Text(
                                          tab.title,
                                          style: const TextStyle(color: Colors.white, fontSize: 12),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )

                                      ],
                                    )
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    failure: (msg) => Center(child: Text("Error: $msg")),
                    orElse: () => const SizedBox(),
                    );
                }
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
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
                    onPressed: () {
                      context.read<TabCubit>().closeAllTabs();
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
    bool isSelected = selectedGrid == grid;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedGrid = grid;
        });
        context.read<TabCubit>().setGrid(grid);
        context.read<TabCubit>().initTabs(grid); // Thêm dòng này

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
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
      ),
    );
  }
}
