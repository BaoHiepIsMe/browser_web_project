import 'package:flutter/material.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';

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
    SizeConfig.init(context); // ✅ Initialize responsive
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.widthPercent(2), // ✅ Responsive horizontal padding
        vertical: SizeConfig.widthPercent(1), // ✅ Responsive vertical padding
      ),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(SizeConfig.borderRadius), // ✅ Responsive border radius
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDeviceButton(DeviceType.mobile, '📱', 'Mobile'),
          SizedBox(width: SizeConfig.widthPercent(1)), // ✅ Responsive spacing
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
        borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.75), // ✅ Responsive border radius
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.padding * 0.75, // ✅ Responsive horizontal padding
            vertical: SizeConfig.padding * 0.5, // ✅ Responsive vertical padding
          ),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue[100] : Colors.transparent,
            borderRadius: BorderRadius.circular(SizeConfig.borderRadius * 0.75), // ✅ Responsive border radius
            border: isSelected ? Border.all(color: Colors.blue) : null,
          ),
          child: Text(
            icon,
            style: TextStyle(
              fontSize: SizeConfig.fontSize('body'), // ✅ Responsive font size
              color: isSelected ? Colors.blue[800] : Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }
}
