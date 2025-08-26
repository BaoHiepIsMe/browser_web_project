// import 'package:flutter/material.dart';
// import 'package:browser_web_project/features/download/domain/entities/download_entity.dart';

// class DownloadItem extends StatelessWidget {
//   final DownloadEntity download;
//   final VoidCallback? onPause;
//   final VoidCallback? onResume;
//   final VoidCallback? onCancel;
//   final VoidCallback? onRemove;

//   const DownloadItem({
//     super.key,
//     required this.download,
//     this.onPause,
//     this.onResume,
//     this.onCancel,
//     this.onRemove,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         download.fileName,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         _formatFileSize(download.fileSize),
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 _buildStatusChip(),
//               ],
//             ),
//             const SizedBox(height: 12),
//             if (download.status == DownloadStatus.downloading || 
//                 download.status == DownloadStatus.paused)
//               Column(
//                 children: [
//                   LinearProgressIndicator(
//                     value: (download.progress ?? 0) / 100,
//                     backgroundColor: Colors.grey[300],
//                     valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     '${download.progress ?? 0}%',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey[600],
//                     ),
//                   ),
//                 ],
//               ),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   _formatDate(download.createdAt),
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: Colors.grey[500],
//                   ),
//                 ),
//                 Row(
//                   children: [
//                     if (download.status == DownloadStatus.downloading)
//                       IconButton(
//                         icon: const Icon(Icons.pause, size: 20),
//                         onPressed: onPause,
//                         tooltip: 'Pause',
//                       ),
//                     if (download.status == DownloadStatus.paused)
//                       IconButton(
//                         icon: const Icon(Icons.play_arrow, size: 20),
//                         onPressed: onResume,
//                         tooltip: 'Resume',
//                       ),
//                     if (download.status == DownloadStatus.downloading || 
//                         download.status == DownloadStatus.paused)
//                       IconButton(
//                         icon: const Icon(Icons.stop, size: 20),
//                         onPressed: onCancel,
//                         tooltip: 'Cancel',
//                       ),
//                     IconButton(
//                       icon: const Icon(Icons.delete_outline, size: 20),
//                       onPressed: onRemove,
//                       tooltip: 'Remove',
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatusChip() {
//     Color color;
//     String text;
    
//     switch (download.status) {
//       case DownloadStatus.pending:
//         color = Colors.orange;
//         text = 'Pending';
//         break;
//       case DownloadStatus.downloading:
//         color = Colors.blue;
//         text = 'Downloading';
//         break;
//       case DownloadStatus.completed:
//         color = Colors.green;
//         text = 'Completed';
//         break;
//       case DownloadStatus.failed:
//         color = Colors.red;
//         text = 'Failed';
//         break;
//       case DownloadStatus.cancelled:
//         color = Colors.grey;
//         text = 'Cancelled';
//         break;
//       case DownloadStatus.paused:
//         color = Colors.orange;
//         text = 'Paused';
//         break;
//     }
    
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: color.withOpacity(0.3)),
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: color,
//           fontSize: 10,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }

//   String _formatFileSize(int bytes) {
//     if (bytes < 1024) return '$bytes B';
//     if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
//     if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
//     return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
//   }

//   String _formatDate(DateTime date) {
//     final now = DateTime.now();
//     final difference = now.difference(date);
    
//     if (difference.inDays > 0) {
//       return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
//     } else if (difference.inHours > 0) {
//       return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
//     } else if (difference.inMinutes > 0) {
//       return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
//     } else {
//       return 'Just now';
//     }
//   }
// }
