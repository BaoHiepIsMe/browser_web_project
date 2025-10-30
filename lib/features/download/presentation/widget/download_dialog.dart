import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

class DownloadDialog extends StatefulWidget {
  final String url;
  final String fileName;
  final Function(DownloadEntity) onDownloadStart;

  const DownloadDialog({
    super.key,
    required this.url,
    required this.fileName,
    required this.onDownloadStart,
  });

  @override
  State<DownloadDialog> createState() => _DownloadDialogState();
}

class _DownloadDialogState extends State<DownloadDialog> {
  bool _isDownloading = false;
  int _progress = 0;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.download, color: Theme.of(context).primaryColor),
          SizedBox(width: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          const Text('Download File'),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'File: ${widget.fileName}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          Text(
            'URL: ${widget.url}',
            style: TextStyle(
              color: Colors.grey[600], 
              fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (_isDownloading) ...[
            SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
            LinearProgressIndicator(
              value: _progress / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
            SizedBox(height: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
            Text('Downloading... $_progress%'),
          ],
          if (_errorMessage != null) ...[
            SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
            Container(
              padding: EdgeInsets.all(SizeConfig.widthPercent(2)), // ✅ Responsive padding
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(SizeConfig.widthPercent(1)), // ✅ Responsive border radius
                border: Border.all(color: Colors.red[200]!),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.error, 
                    color: Colors.red[600], 
                    size: SizeConfig.scaledIconSize(16), // ✅ Responsive icon size
                  ),
                  SizedBox(width: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Colors.red[700], 
                        fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
      actions: [
        if (!_isDownloading) ...[
          TextButton(
            onPressed: () => Navigator.of(context).pop(null),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: _startDownload,
            icon: const Icon(Icons.download),
            label: const Text('Download'),
          ),
        ] else ...[
          TextButton(
            onPressed:
                _errorMessage != null
                    ? () => Navigator.of(context).pop(null)
                    : null,
            child: const Text('Close'),
          ),
        ],
      ],
    );
  }

  void _startDownload() async {
    setState(() {
      _isDownloading = true;
      _progress = 0;
      _errorMessage = null;
    });

    try {
      // Create a temporary download entity for the dialog
      final download = DownloadEntity(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        fileName: widget.fileName,
        url: widget.url,
        filePath: '',
        fileSize: 0,
        status: DownloadStatus.downloading,
        createdAt: DateTime.now(),
        progress: 0,
      );

      // Call the callback to start the actual download
      widget.onDownloadStart(download);

      // Close the dialog after a short delay to show progress
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        Navigator.of(context).pop(download);
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    }
  }
}

class DownloadProgressDialog extends StatelessWidget {
  final String fileName;
  final int progress;
  final VoidCallback? onCancel;

  const DownloadProgressDialog({
    super.key,
    required this.fileName,
    required this.progress,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context); // ✅ Initialize responsive
    
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.download, color: Colors.blue),
          SizedBox(width: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          const Text('Downloading...'),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            fileName,
            style: TextStyle(fontSize: SizeConfig.fontSize('body')), // ✅ Responsive font size
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          SizedBox(height: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          Text(
            '$progress%',
            style: TextStyle(
              fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [TextButton(onPressed: onCancel, child: const Text('Cancel'))],
    );
  }
}
