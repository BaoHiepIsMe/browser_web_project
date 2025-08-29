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
      backgroundColor: Colors.grey[200],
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
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.download_outlined, size: 64, color: Colors.grey[400]),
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
            style: TextStyle(fontSize: 14, color: Colors.grey[500]),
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
