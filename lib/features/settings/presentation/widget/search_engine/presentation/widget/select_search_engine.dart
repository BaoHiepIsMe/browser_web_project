import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/presentation/cubits/search_engine_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/search_engine/presentation/cubits/search_engine_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SelectSearchEngine extends StatefulWidget {
  const SelectSearchEngine({super.key});

  @override
  State<SelectSearchEngine> createState() => _SelectSearchEngineState();
}

class _SelectSearchEngineState extends State<SelectSearchEngine> {
  @override
  void initState() {
    super.initState();
    // Load danh sách khi mở màn hình
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SearchEngineCubit>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.selectSearchEngine),
      ),
      body: BlocBuilder<SearchEngineCubit, SearchEngineState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.error != null) {
            return Center(child: Text('Error: ${state.error}'));
          }

          final current = state.currentEngine;

          // Nếu current là custom và không nằm trong danh sách mặc định -> thêm vào đầu
          final engines = [
            if (current != null &&
                state.engines.indexWhere((e) => e.url == current.url) == -1)
              current,
            ...state.engines,
          ];

          return ListView.builder(
            itemCount: engines.length,
            itemBuilder: (context, index) {
              final engine = engines[index];
              final isSelected = current?.url == engine.url;
              return ListTile(
                title: Text(engine.name),
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off,
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : null,
                ),
                onTap: () {
                  context.read<SearchEngineCubit>().select(engine.url);
                  Navigator.pop(context);
                },
              );
            },
          );
        },
      ),
    );
  }
}
