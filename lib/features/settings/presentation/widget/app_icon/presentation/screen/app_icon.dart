import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/data/datasources/app_icon_data_source.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/data/repositories/app_icon_repository_impl.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/usecases/change_app_icon.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/usecases/get_app_icons.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/domain/usecases/get_current_app_icon_alias.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/presentation/cubits/app_icon_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/presentation/widget/select_app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppIconTile extends StatelessWidget {
  const AppIconTile({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) {
              final dataSource = AppIconDataSourceImpl();
              final repository = AppIconRepositoryImpl(dataSource);
              final getIcons = GetAppIcons(repository);
              final changeIcon = ChangeAppIcon(repository);
              final getCurrentIconAlias = GetCurrentAppIconAlias(repository);

              return BlocProvider(
                create: (_) => AppIconCubit(
                  getAppIcons: getIcons,
                  changeAppIcon: changeIcon,
                  getCurrentAppIconAlias: getCurrentIconAlias,
                )..loadIcons(),
                child: const SelectAppIconPage(),
              );
            },
          ),
        );
      },
      child: Container(
        height: 50,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 30),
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
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(Icons.star,
                      size: 20,
                      color: BrowserColors.getPrimaryTextColor(isDarkMode)),
                ),
                Text(
                  context.l10n.appIcon,
                  style: TextStyle(
                    fontSize: 20,
                    color: BrowserColors.getPrimaryTextColor(isDarkMode),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Icon(Icons.chevron_right,
                  color: BrowserColors.getSecondaryTextColor(isDarkMode)),
            ),
          ],
        ),
      ),
    );
  }
}
