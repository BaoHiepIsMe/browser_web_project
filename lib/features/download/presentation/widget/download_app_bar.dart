import 'package:flutter/material.dart';

class DownloadAppBar extends StatelessWidget {
  final VoidCallback? onClose, onDelete;
  const DownloadAppBar({super.key, this.onClose, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: onClose,
          ),
          const Expanded(
            child: Text(
              "Downloads",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_sweep, color: Colors.red),
            tooltip: 'Clear all downloads',
          ),
        ],
      ),
    );
  }
}