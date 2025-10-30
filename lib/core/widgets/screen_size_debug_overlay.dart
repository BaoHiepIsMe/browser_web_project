import 'package:flutter/material.dart';
import '../responsive/responsive.dart';

/// Widget debug hiển thị thông tin kích thước màn hình
/// Giúp developer biết device type, breakpoint và dimensions hiện tại
/// Tự động cập nhật khi thay đổi kích thước trong DevicePreview
class ScreenSizeDebugOverlay extends StatelessWidget {
  final Widget child;
  final bool enabled;

  const ScreenSizeDebugOverlay({
    super.key,
    required this.child,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    // Sử dụng LayoutBuilder để tự động rebuild khi kích thước thay đổi
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            child,
            Positioned(
              top: 40,
              right: 10,
              child: _DebugInfoCard(
                // Pass constraints để force rebuild khi thay đổi
                key: ValueKey('${constraints.maxWidth}_${constraints.maxHeight}'),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DebugInfoCard extends StatefulWidget {
  const _DebugInfoCard({super.key});
  
  @override
  State<_DebugInfoCard> createState() => _DebugInfoCardState();
}

class _DebugInfoCardState extends State<_DebugInfoCard> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final deviceType = ResponsiveConstants.getDeviceType(screenWidth);
    final orientation = MediaQuery.of(context).orientation;
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;

    // Lấy thông tin responsive values
    final padding = SizeConfig.padding;
    final buttonHeight = SizeConfig.buttonHeight;
    final iconSize = SizeConfig.iconSize;
    final fontSize = SizeConfig.fontSize('body');

    // Màu sắc theo device type
    Color getDeviceColor() {
      switch (deviceType) {
        case MobileDeviceType.smallPhone:
          return Colors.red.shade400;
        case MobileDeviceType.phone:
          return Colors.blue.shade400;
        case MobileDeviceType.largePhone:
          return Colors.green.shade400;
        case MobileDeviceType.tablet:
          return Colors.purple.shade400;
      }
    }

    String getDeviceName() {
      switch (deviceType) {
        case MobileDeviceType.smallPhone:
          return 'Small Phone (<360dp)';
        case MobileDeviceType.phone:
          return 'Phone (360-428dp)';
        case MobileDeviceType.largePhone:
          return 'Large Phone (428-600dp)';
        case MobileDeviceType.tablet:
          return 'Tablet (≥600dp)';
      }
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.85),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: getDeviceColor(),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: getDeviceColor().withOpacity(0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header với device type
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: getDeviceColor(),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  getDeviceName(),
                  style: TextStyle(
                    color: getDeviceColor(),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.white70,
                  size: 20,
                ),
              ],
            ),
            
            if (_isExpanded) ...[
              const SizedBox(height: 12),
              const Divider(color: Colors.white24, height: 1),
              const SizedBox(height: 12),
              
              // Screen dimensions
              _buildInfoRow(
                '📐 Size',
                '${screenWidth.toInt()} × ${screenHeight.toInt()} dp',
                Colors.white,
              ),
              const SizedBox(height: 6),
              
              // Orientation
              _buildInfoRow(
                '🔄 Orientation',
                orientation == Orientation.portrait ? 'Portrait' : 'Landscape',
                Colors.white70,
              ),
              const SizedBox(height: 6),
              
              // Device pixel ratio
              _buildInfoRow(
                '📱 DPR',
                '${devicePixelRatio.toStringAsFixed(1)}x',
                Colors.white70,
              ),
              const SizedBox(height: 12),
              const Divider(color: Colors.white24, height: 1),
              const SizedBox(height: 12),
              
              // Responsive values
              Text(
                'Responsive Values:',
                style: TextStyle(
                  color: Colors.amber.shade300,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
              
              _buildInfoRow('Padding', '${padding.toInt()}dp', Colors.white70),
              const SizedBox(height: 4),
              _buildInfoRow('Button Height', '${buttonHeight.toInt()}dp', Colors.white70),
              const SizedBox(height: 4),
              _buildInfoRow('Icon Size', '${iconSize.toInt()}dp', Colors.white70),
              const SizedBox(height: 4),
              _buildInfoRow('Font Size', '${fontSize.toInt()}sp', Colors.white70),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$label: ',
          style: TextStyle(
            color: color.withOpacity(0.7),
            fontSize: 11,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
