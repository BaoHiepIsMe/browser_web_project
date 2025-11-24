import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/browser/presentation/screens/home_screen.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

import 'package:browser_web_project/features/settings/presentation/widget/delete_all/presentation/cubits/delete_all_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/delete_all/presentation/cubits/delete_all_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class DeleteAllPage extends StatelessWidget {
  const DeleteAllPage({super.key});

  Future<void> _confirmAndDelete(BuildContext context) async {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.deleteAllDataQuestion),
        content: Text(context.l10n.deleteAllDataConfirm),
        actions: [
          TextButton(
            child: Text(context.l10n.no),
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isDarkMode
                  ? BrowserColors.darkError
                  : BrowserColors.lightError,
            ),
            child: Text(context.l10n.yes),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            

          ),
        ],
      ),
    );

    if (result == true) {
      context.read<DeleteAllCubit>().deleteAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return BlocListener<DeleteAllCubit, DeleteAllState>(
      listener: (context, state) {
        if (state.status == DeleteAllStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.allDataDeleted)),
          );
          Navigator.of(context).pop();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const HomeScreen(url: "https://www.google.com"),
            ),
          );
        } else if (state.status == DeleteAllStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${context.l10n.deleteFailed}: ${state.error}')),
          ); 
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => _confirmAndDelete(context),
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: BrowserColors.getCardColor(isDarkMode),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: BrowserColors.getBorderColor(isDarkMode),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Icon(
                              Icons.delete_outline_rounded,
                              size: 23,
                              color: isDarkMode
                                  ? BrowserColors.darkError
                                  : BrowserColors.lightError,
                            ),
                          ),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                context.l10n.deleteAllData,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: isDarkMode
                                      ? BrowserColors.darkError
                                      : BrowserColors.lightError,
                                ),
                              ),
                            ),
                          ),
                        ],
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
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                context.l10n.deleteAllDataDescription,
                style: TextStyle(
                  color: BrowserColors.getSecondaryTextColor(isDarkMode),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
