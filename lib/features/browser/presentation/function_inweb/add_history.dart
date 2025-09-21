import 'package:browser_web_project/features/history/domain/entities/history_entity.dart';
import 'package:browser_web_project/features/history/presentation/cubits/history_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void addHistory(BuildContext context,String title, String url){
  if (title != null && title.isNotEmpty) {
      final historyCubit = context.read<HistoryCubit>();
      final currentState = historyCubit.state;

      currentState.maybeWhen(
        loaded: (items, enabled) {
          if (enabled) {
            historyCubit.add(HistoryEntity(
              title: title,
              url: url,
              timestamp: DateTime.now(),
            ));
          }
        },
        orElse: () {},
      );
    }

}