import 'package:browser_web_project/features/bookmark/domain/entities/bookmark_entity.dart';
import 'package:browser_web_project/features/bookmark/presentation/cubits/bookmark_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void showOptions(BuildContext context,String? title,String? url) {
  void setBookMarks(BuildContext context, title,String url){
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
          onPressed: () {
            Navigator.pop(context);
            // Xử lý chia sẻ
          },
          child: const Text("Share this Page"),
        ),
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
            // Xử lý đặt làm trang chủ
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
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text("Open in Chrome"),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () {
          Navigator.pop(context);
        },
        isDestructiveAction: false,
        child: const Text("Cancel"),
      ),
    ),
  );

  
}
