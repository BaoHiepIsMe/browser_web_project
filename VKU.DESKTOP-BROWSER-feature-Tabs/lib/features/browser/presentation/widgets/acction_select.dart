import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:browser_web_project/features/homepage/domain/entities/home_page_entity.dart';
import 'package:browser_web_project/features/homepage/presentation/cubits/homepage_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';


void showOptions(BuildContext context,String? title,String? url) {
  final String url_use = url??"";
  void setBookMarks(BuildContext context,String title,String url){
    if (title.isNotEmpty && url.isNotEmpty) {
      context.read<BookmarkCubit>().add(
        BookmarkEntity(title: title, url: url),
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Bookmarked: $title")),
      );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error")));
    }
  }

  showCupertinoModalPopup(
    context: context,
    builder: (BuildContext context) => CupertinoActionSheet(
      actions: [
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pushNamed(context, '/history');
          },
          child: const Text("View History"),
        ),
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            // Xử lý chuyển sang Desktop
          },
          child: const Text("Switch to Desktop Website"),
        ),
        CupertinoActionSheetAction(
          onPressed:  ()async {
            Navigator.pop(context);
            // Xử lý chia sẻ
            Share.share(url ?? "");
          },
          child: const Text("Share this Page"),
        ),
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            //xử lý lưu làm trang chủ
            if (url == null || url.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Không thể lưu: URL rỗng")),
              );
              return;
            }

            try {
              await context.read<HomepageCubit>().saveHomepage(
                HomePageEntity(url: url),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Đã đặt làm trang chủ")),
              );
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Lỗi khi lưu trang chủ: $e")),
              );
            }
          },
          child: const Text("Set as Home Page"),
        ),

        CupertinoActionSheetAction(
          onPressed: () {
              Navigator.pop(context);
              setBookMarks(context, title!, url!);
            },
          child: const Text("Add to Bookmarks"),
        ),
        CupertinoActionSheetAction(
          onPressed: () async {
            Navigator.pop(context);
            final Uri uri = Uri.parse(url_use);
            if (await canLaunchUrl(uri)) {
                await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication, // Mở bằng app ngoài (browser)
                );
              } else {
                throw 'Không mở được $url';
              }
          },
          child: const Text("Open in Chrome"),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () {
          Navigator.pop(context);
        },
        child: const Text("Cancel"),
        isDestructiveAction: false,
      ),
    ),
  );

  
}
