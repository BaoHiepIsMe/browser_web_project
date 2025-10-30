import 'dart:math' as Math;

import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class DownloadItem extends StatelessWidget {
  final DownloadEntity download;
  final VoidCallback? onPause;
  final VoidCallback? onResume;
  final VoidCallback? onCancel;
  final VoidCallback? onRemove;

  const DownloadItem({
    super.key,
    required this.download,
    this.onPause,
    this.onResume,
    this.onCancel,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: SizeConfig.padding, // ✅ Responsive horizontal margin
        vertical: SizeConfig.widthPercent(1), // ✅ Responsive vertical margin
      ),
      decoration: BoxDecoration(
        color: BrowserColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // ✅ Responsive border radius
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.padding, // ✅ Responsive horizontal padding
          vertical: SizeConfig.padding * 0.75, // ✅ Responsive vertical padding
        ),
        child: Row(
          children: [
            // Download icon
            Container(
              width: SizeConfig.buttonHeight * 0.83, // ✅ Responsive width (40dp equivalent)
              height: SizeConfig.buttonHeight * 0.83, // ✅ Responsive height (40dp equivalent)
              decoration: BoxDecoration(
                color: _getStatusColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(SizeConfig.buttonHeight * 0.42), // ✅ Responsive border radius (20dp equivalent)
              ),
              child: Icon(
                _getStatusIcon(),
                color: _getStatusColor(),
                size: SizeConfig.scaledIconSize(20), // ✅ Responsive icon size
              ),
            ),
            SizedBox(width: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
            // File info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    download.fileName,
                    style: TextStyle(
                      fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
                      fontWeight: FontWeight.w500,
                      color: BrowserColors.getPrimaryTextColor(isDarkMode),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: SizeConfig.widthPercent(0.5)), // ✅ Responsive spacing
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          _getStatusText(context),
                          style: TextStyle(
                            fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
                            color: _getStatusColor(),
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: Text(
                          ' • ${_formatBytes(download.fileSize > 0 ? download.fileSize : download.downloadedBytes)}',
                          style: TextStyle(
                            fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
                            color: BrowserColors.getSecondaryTextColor(isDarkMode),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (download.status == DownloadStatus.downloading && download.progress != null)
                        Text(
                          ' • ${download.progress}%',
                          style: TextStyle(
                            fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                  if (download.status == DownloadStatus.downloading && download.progress != null) ...[
                    SizedBox(height: SizeConfig.widthPercent(1.5)), // ✅ Responsive spacing
                    LinearProgressIndicator(
                      value: (download.progress ?? 0) / 100,
                      backgroundColor: BrowserColors.getBorderColor(isDarkMode),
                      valueColor: AlwaysStoppedAnimation<Color>(_getStatusColor()),
                      minHeight: 2,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(width: SizeConfig.padding * 0.75), // ✅ Responsive spacing
            // Action buttons
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (download.status == DownloadStatus.downloading)
                  IconButton(
                    icon: Icon(
                      Icons.pause, 
                      size: SizeConfig.scaledIconSize(18), // ✅ Responsive icon size
                      color: BrowserColors.getSecondaryTextColor(isDarkMode),
                    ),
                    onPressed: onPause,
                    tooltip: context.l10n.pause,
                    padding: EdgeInsets.all(SizeConfig.widthPercent(1)), // ✅ Responsive padding
                    constraints: BoxConstraints(
                      minWidth: SizeConfig.buttonHeight * 0.58, // ✅ Responsive constraints (28dp equivalent)
                      minHeight: SizeConfig.buttonHeight * 0.58,
                    ),
                  ),
                if (download.status == DownloadStatus.paused)
                  IconButton(
                    icon: Icon(
                      Icons.play_arrow, 
                      size: SizeConfig.scaledIconSize(18), // ✅ Responsive icon size
                      color: BrowserColors.getSecondaryTextColor(isDarkMode),
                    ),
                    onPressed: onResume,
                    tooltip: context.l10n.resume,
                    padding: EdgeInsets.all(SizeConfig.widthPercent(1)), // ✅ Responsive padding
                    constraints: BoxConstraints(
                      minWidth: SizeConfig.buttonHeight * 0.58, // ✅ Responsive constraints
                      minHeight: SizeConfig.buttonHeight * 0.58,
                    ),
                  ),
                if (download.status == DownloadStatus.downloading ||
                    download.status == DownloadStatus.paused)
                  IconButton(
                    icon: Icon(
                      Icons.stop, 
                      size: SizeConfig.scaledIconSize(18), // ✅ Responsive icon size
                      color: BrowserColors.getSecondaryTextColor(isDarkMode),
                    ),
                    onPressed: onCancel,
                    tooltip: context.l10n.cancel,
                    padding: EdgeInsets.all(SizeConfig.widthPercent(1)), // ✅ Responsive padding
                    constraints: BoxConstraints(
                      minWidth: SizeConfig.buttonHeight * 0.58, // ✅ Responsive constraints
                      minHeight: SizeConfig.buttonHeight * 0.58,
                    ),
                  ),
                IconButton(
                  icon: Icon(
                    Icons.remove, 
                    size: SizeConfig.scaledIconSize(18), // ✅ Responsive icon size
                    color: BrowserColors.getSecondaryTextColor(isDarkMode),
                  ),
                  onPressed: onRemove,
                  tooltip: context.l10n.options,
                  padding: EdgeInsets.all(SizeConfig.widthPercent(1)), // ✅ Responsive padding
                  constraints: BoxConstraints(
                    minWidth: SizeConfig.buttonHeight * 0.58, // ✅ Responsive constraints
                    minHeight: SizeConfig.buttonHeight * 0.58,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor() {
    switch (download.status) {
      case DownloadStatus.pending:
        return Colors.orange;
      case DownloadStatus.downloading:
        return Colors.blue;
      case DownloadStatus.completed:
        return Colors.green;
      case DownloadStatus.failed:
        return Colors.red;
      case DownloadStatus.cancelled:
        return Colors.grey;
      case DownloadStatus.paused:
        return Colors.orange;
    }
  }

  IconData _getStatusIcon() {
    switch (download.status) {
      case DownloadStatus.pending:
        return Icons.schedule;
      case DownloadStatus.downloading:
        return Icons.download;
      case DownloadStatus.completed:
        return Icons.download_done;
      case DownloadStatus.failed:
        return Icons.error;
      case DownloadStatus.cancelled:
        return Icons.cancel;
      case DownloadStatus.paused:
        return Icons.pause;
    }
  }

  String _getStatusText(BuildContext context) {
    switch (download.status) {
      case DownloadStatus.pending:
        return context.l10n.pending;
      case DownloadStatus.downloading:
        return context.l10n.downloading;
      case DownloadStatus.completed:
        return context.l10n.completed;
      case DownloadStatus.failed:
        return context.l10n.failed;
      case DownloadStatus.cancelled:
        return context.l10n.downloadCancelled;
      case DownloadStatus.paused:
        return context.l10n.paused;
    }
  }

  String _formatBytes(int bytes) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    int i = (Math.log(bytes) / Math.log(1024)).floor();
    return '${(bytes / Math.pow(1024, i)).toStringAsFixed(2)} ${suffixes[i]}';
  }
}
