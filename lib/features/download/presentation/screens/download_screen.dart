import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/features/download/download.dart';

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
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: BrowserColors.getScaffoldBackground(isDarkMode),
      body: SafeArea(
        child: Column(
          children: [
            DownloadAppBar(
              onClose: () => Navigator.pop(context),
              onDelete: () => _showClearAllDialog(context),
            ),
            Expanded(child: _buildDownloadsList()),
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
        }
        return _buildEmptyState('No downloads yet');
      },
    );
  }

  Widget _buildDownloadsListView(List downloads) {
    final downloadEntities = downloads.cast<DownloadEntity>();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: downloadEntities.length,
      itemBuilder: (context, index) {
        final download = downloadEntities[index];
        return DownloadItem(
          download: download,
          onPause: () {
            context.read<DownloadCubit>().pauseDownload(download.id);
          },
          onResume: () {
            context.read<DownloadCubit>().resumeDownload(download.id);
          },
          onCancel: () {
            context.read<DownloadCubit>().cancelDownload(download.id);
          },
          onRemove: () {
            context.read<DownloadCubit>().removeDownload(download.id);
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String message) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.download_outlined, 
            size: 64, 
            color: BrowserColors.getSecondaryTextColor(isDarkMode),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              fontSize: 18,
              color: BrowserColors.getSecondaryTextColor(isDarkMode),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Files you download will appear here',
            style: TextStyle(
              fontSize: 14, 
              color: BrowserColors.getSecondaryTextColor(isDarkMode),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: BrowserColors.getAccentColor(isDarkMode),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading downloads...',
            style: TextStyle(
              color: BrowserColors.getPrimaryTextColor(isDarkMode),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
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
            style: const TextStyle(fontSize: 14, color: Colors.grey),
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

  void _showClearAllDialog(BuildContext context) async {
    final confirmed = await CommonDialog.showConfirmation(
      context: context,
      title: 'Clear All Downloads',
      message: 'Are you sure you want to remove all downloads? This action cannot be undone.',
      confirmText: 'Clear All',
      icon: Icons.delete_sweep,
      isDestructive: true,
    );

    if (confirmed == true && context.mounted) {
      context.read<DownloadCubit>().clearDownloads();
    }
  }
}
