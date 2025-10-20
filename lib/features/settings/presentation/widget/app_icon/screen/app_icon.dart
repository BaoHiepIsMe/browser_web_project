import 'package:browser_web_project/features/settings/presentation/widget/app_icon/cubits/app_icon_cubit.dart';
import 'package:browser_web_project/features/settings/presentation/widget/app_icon/widget/select_app_icon.dart';
import 'package:flutter/material.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class AppIcon extends StatelessWidget {
  const AppIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Padding(
      padding: EdgeInsets.only(bottom: 30),
      child:GestureDetector(
        child:  Container(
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
            Container(
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(
                      Icons.star, 
                      size: 20, 
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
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
            ),
            Padding(
              padding: EdgeInsets.only(right: 10),
              child: Icon(
                Icons.chevron_right, 
                color: BrowserColors.getSecondaryTextColor(isDarkMode),
              ),
            ),
          ],
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (_) => AppIconCubit(), // khởi tạo cubit
              child: const SelectAppIcon(),
            ),
          ),
        );
      },
      )
    );
  }
}
