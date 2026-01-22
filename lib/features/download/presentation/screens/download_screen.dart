import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:browser_web_project/core/core.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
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
      backgroundColor: Colors.white,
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
          return _buildEmptyState('Chưa có dữ liệu đã tải');
        } else if (state is DownloadLoading) {
          return _buildLoadingState();
        } else if (state is DownloadLoaded) {
          return _buildDownloadsListView(state.downloads);
        } else if (state is DownloadError) {
          return _buildErrorState(state.message);
        }
        return _buildEmptyState('Chưa có dữ liệu đã tải');
      },
    );
  }

  Widget _buildDownloadsListView(List downloads) {
    final downloadEntities = downloads.cast<DownloadEntity>();

    if (downloadEntities.isEmpty) {
      return _buildEmptyState('Chưa có dữ liệu đã tải');
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.widthPercent(2)), // ✅ Responsive padding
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
            size: SizeConfig.scaledIconSize(64), // ✅ Responsive icon size
            color: BrowserColors.getSecondaryTextColor(isDarkMode),
          ),
          SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
          Text(
            message,
            style: TextStyle(
              fontSize: SizeConfig.fontSize('h3'), // ✅ Responsive font size
              color: BrowserColors.getSecondaryTextColor(isDarkMode),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          Text(
            context.l10n.filesDownloadAppear,
            style: TextStyle(
              fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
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
          SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
          Text(
            context.l10n.loadingDownloads,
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
          Icon(
            Icons.error_outline, 
            size: SizeConfig.scaledIconSize(64), // ✅ Responsive icon size
            color: Colors.red,
          ),
          SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
          Text(
            context.l10n.errorLoadingDownloads,
            style: TextStyle(
              fontSize: SizeConfig.fontSize('h3'), // ✅ Responsive font size
              color: Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: SizeConfig.widthPercent(2)), // ✅ Responsive spacing
          Text(
            message,
            style: TextStyle(
              fontSize: SizeConfig.fontSize('caption'), // ✅ Responsive font size
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: SizeConfig.padding), // ✅ Responsive spacing
          ElevatedButton(
            onPressed: () => context.read<DownloadCubit>().getDownloads(),
            child: Text(context.l10n.retry),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog(BuildContext context) async {
    final confirmed = await CommonDialog.showConfirmation(
      context: context,
      title: context.l10n.clearAllDownloads,
      message: context.l10n.clearAllDownloadsConfirm,
      confirmText: context.l10n.clearAllDownloads,
      icon: Icons.delete_sweep,
      isDestructive: true,
    );

    if (confirmed == true && context.mounted) {
      context.read<DownloadCubit>().clearDownloads();
    }
  }
}
