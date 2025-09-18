import 'package:flutter/material.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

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
    return AlertDialog(
      title: Row(
        children: [
          Icon(
            Icons.download,
            color: Theme.of(context).primaryColor,
          ),
          const SizedBox(width: 8),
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
          const SizedBox(height: 8),
          Text(
            'URL: ${widget.url}',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (_isDownloading) ...[
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: _progress / 100,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            Text('Downloading... $_progress%'),
          ],
          if (_errorMessage != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.red[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.error, color: Colors.red[600], size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(color: Colors.red[700], fontSize: 12),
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
            onPressed: _errorMessage != null ? () => Navigator.of(context).pop(null) : null,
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
    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.download, color: Colors.blue),
          const SizedBox(width: 8),
          const Text('Downloading...'),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            fileName,
            style: const TextStyle(fontSize: 16),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: progress / 100,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(
            '$progress%',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: onCancel,
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
