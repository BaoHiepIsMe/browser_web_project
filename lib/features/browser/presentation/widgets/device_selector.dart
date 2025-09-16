import 'package:flutter/material.dart';

enum DeviceType { mobile, desktop }

class DeviceSelector extends StatelessWidget {
  final DeviceType selectedDevice;
  final Function(DeviceType) onDeviceChanged;

  const DeviceSelector({
    super.key,
    required this.selectedDevice,
    required this.onDeviceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDeviceButton(DeviceType.mobile, '📱', 'Mobile'),
          const SizedBox(width: 4),
          _buildDeviceButton(DeviceType.desktop, '🖥️', 'Desktop'),
        ],
      ),
    );
  }

  Widget _buildDeviceButton(
    DeviceType deviceType,
    String icon,
    String tooltip,
  ) {
    final bool isSelected = selectedDevice == deviceType;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: () => onDeviceChanged(deviceType),
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue[100] : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
            border: isSelected ? Border.all(color: Colors.blue) : null,
          ),
          child: Text(
            icon,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? Colors.blue[800] : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}
