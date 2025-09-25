import 'package:browser_web_project/features/settings/presentation/widget/search_engine/cubits/search_engine_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/cubits/search_engine_state.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/widget/select_search_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/theme/browser_colors.dart';

class SearchEnginer extends StatelessWidget {
  const SearchEnginer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (_) => SearchEngineCubit()..loadSearchEngines(),
      child: BlocBuilder<SearchEngineCubit, SearchEngineState>(
        builder: (context, state) {
          final currentName = state.isLoading
              ? "Loading..."
              : state.currentEngine?.name ?? "Google";

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<SearchEngineCubit>(),
                    child: const SelectSearchEngine(),
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: BrowserColors.getCardColor(isDarkMode),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Icon(
                                Icons.search,
                                size: 20,
                                color: BrowserColors.getAccentColor(isDarkMode),
                              ),
                            ),
                            Text(
                              "Search Engine",
                              style: TextStyle(
                                fontSize: 20,
                                color:
                                    BrowserColors.getPrimaryTextColor(isDarkMode),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              currentName,
                              style: TextStyle(
                                color: BrowserColors.getPrimaryTextColor(isDarkMode),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 10),
                              child: Icon(
                                Icons.chevron_right,
                                color: BrowserColors.getSecondaryTextColor(isDarkMode),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Used for search terms entered in the address bar",
                      style: TextStyle(
                        color:
                            BrowserColors.getSecondaryTextColor(isDarkMode),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
