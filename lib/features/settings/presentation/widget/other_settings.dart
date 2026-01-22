import 'dart:convert';
import 'dart:io' show Platform;
import 'package:browser_web_project/core/providers/theme_provider.dart';
import 'package:browser_web_project/core/theme/browser_colors.dart';
import 'package:browser_web_project/core/responsive/responsive.dart';
import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show Clipboard, ClipboardData, rootBundle;
import 'package:provider/provider.dart';
import 'package:yaml/yaml.dart';
import 'package:browser_web_project/core/l10n/localization_extension.dart';

class OtherSettings extends StatefulWidget {
  const OtherSettings({super.key});

  @override
  State<OtherSettings> createState() => _OtherSettingsState();
}

class _OtherSettingsState extends State<OtherSettings> {
  String _supportCode = 'Loading...';
  String _version = 'Loading...';
  String _buildNumber = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _generateSupportCode();
  }

  /// Đọc version từ pubspec.yaml
  Future<void> _loadVersion() async {
    try {
      final yamlString = await rootBundle.loadString('pubspec.yaml');
      final yamlDoc = loadYaml(yamlString);
      final versionString = yamlDoc['version'].toString();

      if (versionString.contains('+')) {
        final parts = versionString.split('+');
        if (!mounted) return;
        setState(() {
          _version = parts[0];
          _buildNumber = parts[1];
        });
      } else {
        if (!mounted) return;
        setState(() {
          _version = versionString;
          _buildNumber = '1';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _version = '1.0.0';
        _buildNumber = '1';
      });
    }
  }

  /// Tạo support code duy nhất dựa trên device info
  Future<void> _generateSupportCode() async {
    try {
      final deviceInfo = DeviceInfoPlugin();
      String deviceId = '';

      // Sử dụng Platform từ dart:io để phát hiện platform chính xác
      if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        deviceId = androidInfo.id;
      } else if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        deviceId = iosInfo.identifierForVendor ?? '';
      } else if (Platform.isWindows) {
        final windowsInfo = await deviceInfo.windowsInfo;
        deviceId = windowsInfo.deviceId;
      } else if (Platform.isMacOS) {
        final macInfo = await deviceInfo.macOsInfo;
        deviceId = macInfo.systemGUID ?? '';
      } else if (Platform.isLinux) {
        final linuxInfo = await deviceInfo.linuxInfo;
        deviceId = linuxInfo.machineId ?? '';
      } else {
        deviceId = DateTime.now().millisecondsSinceEpoch.toString();
      }

      final bytes = utf8.encode(deviceId);
      final digest = sha256.convert(bytes);
      final supportCode = digest.toString().substring(0, 8);

      if (!mounted) return; // ✅ kiểm tra widget còn tồn tại
      setState(() {
        _supportCode = supportCode;
      });
    } catch (e) {
      // Nếu không lấy được device info, fallback sang timestamp
      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final bytes = utf8.encode(timestamp);
      final digest = sha256.convert(bytes);
      final fallbackCode = digest.toString().substring(0, 8);

      if (!mounted) return; // ✅ tránh lỗi setState sau dispose
      setState(() {
        _supportCode = fallbackCode;
      });
    }
  }

  /// Copy support code to clipboard
  void _copySupportCode() {
    Clipboard.setData(ClipboardData(text: _supportCode));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.supportCodeCopied),
        duration: const Duration(seconds: 2),

        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: false);
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final iconColor = themeProvider.selectedColor;

    return Padding(
      padding: EdgeInsets.only(bottom: SizeConfig.padding * 1.56), // 25
      child: Container(
        decoration: BoxDecoration(
          color: BrowserColors.getCardColor(isDarkMode),
          borderRadius: BorderRadius.circular(
            SizeConfig.borderRadius * 0.83,
          ), // 10
          border: Border.all(
            color: BrowserColors.getBorderColor(isDarkMode),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            // Version
            SizedBox(
              height: SizeConfig.buttonHeight * 1.04, // 50
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.padding * 1.06,
                        ), // 17
                        child: Icon(
                          Icons.gavel_rounded,
                          size: SizeConfig.scaledIconSize(20),
                        ),
                      ),
                      Text(
                        context.l10n.version,
                        style: TextStyle(
                          fontSize: SizeConfig.fontSize('h2'), // 20
                          color: iconColor,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      right: SizeConfig.padding * 1.25,
                    ), // 20
                    child: Text(
                      _buildNumber.isNotEmpty
                          ? "$_version ($_buildNumber)"
                          : _version,
                      style: TextStyle(
                        color: BrowserColors.getSecondaryTextColor(isDarkMode),
                        fontSize: SizeConfig.fontSize('caption'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(
              height: 1,
              indent: SizeConfig.padding * 3.5, // 56
              color: BrowserColors.getBorderColor(isDarkMode),
            ),

            // Support Code
            GestureDetector(
              onTap: _copySupportCode,
              child: Container(
                color: Colors.transparent,
                height: SizeConfig.buttonHeight * 1.04, // 50
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.padding * 1.06,
                      ), // 17
                      child: Icon(
                        Icons.qr_code,
                        size: SizeConfig.scaledIconSize(20),
                      ),
                    ),
                    Text(
                      context.l10n.supportCode,
                      style: TextStyle(
                        fontSize: SizeConfig.fontSize('h2'), // 20
                        color: iconColor,
                      ),
                    ),
                    // KHÔNG dùng Spacer ở đây!
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _supportCode,
                                style: TextStyle(
                                  color: BrowserColors.getSecondaryTextColor(
                                    isDarkMode,
                                  ),
                                  fontFamily: 'monospace',
                                  fontSize: SizeConfig.fontSize('caption'),
                                ),
                                softWrap: false,
                                overflow: TextOverflow.visible,
                              ),
                              SizedBox(width: SizeConfig.widthPercent(2)), // 8
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
