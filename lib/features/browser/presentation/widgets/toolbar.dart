import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/container_tab/presentation/cubits/tab_cubit.dart';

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        IconButton(
          icon: const Icon(Icons.replay),
          onPressed: () => controller?.reload(),
        ),
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () async {
            if (await controller?.canGoBack() ?? false) {
              controller?.goBack();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.arrow_forward_ios),
          onPressed: () async {
            if (await controller?.canGoForward() ?? false) {
              controller?.goForward();
            }
          },
        ),
        IconButton(
          icon: const Icon(Icons.grid_view),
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
    );
  }
}
