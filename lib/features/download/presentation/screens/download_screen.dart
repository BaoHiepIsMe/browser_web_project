import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/features/download/presentation/widget/download_app_bar.dart';
import 'package:browser_web_project/features/download/presentation/widget/download_item.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_cubit.dart';
import 'package:browser_web_project/features/download/presentation/cubits/download_state.dart';
import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

class DownloadScreen extends StatefulWidget {
  const DownloadScreen({super.key});

  @override
  State<DownloadScreen> createState() => _DownloadScreenState();
}

class _DownloadScreenState extends State<DownloadScreen> {
  @override
  void initState() {
    super.initState();
    // Load downloads when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DownloadCubit>().getDownloads();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            DownloadAppBar(
              onClose: () => Navigator.pop(context),
              onDelete: () => _showClearAllDialog(context),
            ),
            Expanded(
              child: _buildDownloadsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDownloadsList() {
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        if (state is DownloadInitial) {
          return _buildEmptyState('No downloads yet');
        } else if (state is DownloadLoading) {
          return _buildLoadingState();
        } else if (state is DownloadLoaded) {
          return _buildDownloadsListView(state.downloads);
        } else if (state is DownloadError) {
          return _buildErrorState(state.message);
        } else if (state is DownloadProgress) {
          return _buildProgressState(context, state.downloadId, state.progress);
        }
        return _buildEmptyState('No downloads yet');
      },
    );
  }

  Widget _buildDownloadsListView(List downloads) {
    final downloadEntities = downloads.cast<DownloadEntity>();
    
    if (downloadEntities.isEmpty) {
      return _buildEmptyState('No downloads yet');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: downloadEntities.length,
      itemBuilder: (context, index) {
        final download = downloadEntities[index];
        return _buildDownloadItem(download);
      },
    );
  }

  Widget _buildDownloadItem(DownloadEntity download) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          download.fileName,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              _formatFileSize(download.fileSize),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 2),
            Text(
              _formatDate(download.createdAt),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatusChip(download.status),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right,
              color: Colors.grey[400],
              size: 20,
            ),
          ],
        ),
        onTap: () => _onDownloadTap(download),
      ),
    );
  }

  Widget _buildStatusChip(DownloadStatus status) {
    Color color;
    String text;
    
    switch (status) {
      case DownloadStatus.pending:
        color = Colors.orange;
        text = 'Pending';
        break;
      case DownloadStatus.downloading:
        color = Colors.blue;
        text = 'Downloading';
        break;
      case DownloadStatus.completed:
        color = Colors.green;
        text = 'Completed';
        break;
      case DownloadStatus.failed:
        color = Colors.red;
        text = 'Failed';
        break;
      case DownloadStatus.cancelled:
        color = Colors.grey;
        text = 'Cancelled';
        break;
      case DownloadStatus.paused:
        color = Colors.orange;
        text = 'Paused';
        break;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }

  void _onDownloadTap(DownloadEntity download) {
    // Handle download item tap
    if (download.status == DownloadStatus.completed) {
      _showDownloadOptions(download);
    } else {
      _showDownloadActions(download);
    }
  }

  void _showDownloadOptions(DownloadEntity download) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.open_in_new),
                title: const Text('Open File'),
                onTap: () {
                  Navigator.of(context).pop();
                  _showSnackBar(context, 'Opening ${download.fileName}');
                },
              ),
              ListTile(
                leading: const Icon(Icons.folder_open),
                title: const Text('Show in Folder'),
                onTap: () {
                  Navigator.of(context).pop();
                  _showSnackBar(context, 'Opening folder containing ${download.fileName}');
                },
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share File'),
                onTap: () {
                  Navigator.of(context).pop();
                  _showSnackBar(context, 'Sharing ${download.fileName}');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDownloadActions(DownloadEntity download) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (download.status == DownloadStatus.downloading)
                ListTile(
                  leading: const Icon(Icons.pause),
                  title: const Text('Pause Download'),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.read<DownloadCubit>().pauseDownload(download.id);
                  },
                ),
              if (download.status == DownloadStatus.paused)
                ListTile(
                  leading: const Icon(Icons.play_arrow),
                  title: const Text('Resume Download'),
                  onTap: () {
                    Navigator.of(context).pop();
                    context.read<DownloadCubit>().resumeDownload(download.id);
                  },
                ),
              if (download.status == DownloadStatus.failed)
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: const Text('Retry Download'),
                  onTap: () {
                    Navigator.of(context).pop();
                    _retryDownload(download);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.delete),
                title: const Text('Remove Download'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.read<DownloadCubit>().removeDownload(download.id);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _retryDownload(DownloadEntity download) {
    // Implement retry logic
    _showSnackBar(context, 'Retrying download: ${download.fileName}');
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.download_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Files you download will appear here',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading downloads...'),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Error loading downloads',
            style: TextStyle(
              fontSize: 18,
              color: Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.read<DownloadCubit>().getDownloads(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressState(BuildContext context, String downloadId, int progress) {
    // This state is handled by the individual download items
    // We just need to rebuild the list to show progress
    return BlocBuilder<DownloadCubit, DownloadState>(
      builder: (context, state) {
        if (state is DownloadLoaded) {
          return _buildDownloadsListView(state.downloads);
        }
        return _buildLoadingState();
      },
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear All Downloads'),
          content: const Text(
            'Are you sure you want to remove all downloads? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<DownloadCubit>().clearDownloads();
                Navigator.of(context).pop();
              },
              child: const Text(
                'Clear All',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }
}