import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';
import 'package:browser_web_project/core/providers/theme_provider.dart';

class ToolbarWidget extends StatelessWidget {
  final InAppWebViewController? controller;
  final TextEditingController textController;

  const ToolbarWidget({
    super.key,
    required this.controller,
    required this.textController,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final iconColor = themeProvider.getIconColor(isDarkMode);
    final backgroundColor = themeProvider.getToolbarColor(isDarkMode);
    
    return Container(
      color: backgroundColor,
      child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: Icon(Icons.replay, color: iconColor),
          onPressed: () => controller?.reload(),
        ),
        IconButton(
          icon: Icon(Icons.arrow_back_ios, color: iconColor),
          onPressed: () async {
            if (await controller?.canGoBack() ?? false) {
              controller?.goBack();
            }
          },
        ),
        IconButton(
          icon: Icon(Icons.arrow_forward_ios, color: iconColor),
          onPressed: () async {
            if (await controller?.canGoForward() ?? false) {
              controller?.goForward();
            }
          },
        ),
        IconButton(
          icon: Icon(Icons.grid_view, color: iconColor),
          onPressed: () async {
            final id = 1;
            final title = await controller?.getTitle();
            final url = (await controller?.getUrl())?.toString();
            final screenshot = await controller?.takeScreenshot() as Uint8List;

            context.read<TabCubit>().addOrUpdateTab(
              id, // id hiện tại (ví dụ: 1)
              thumbnail: screenshot ?? Uint8List(0),
              url: url ?? "",
              title: title ?? "",
            );

            Navigator.pushNamed(context, '/tab');
          },
        ),
      ],
      ),
    );
  }
}
