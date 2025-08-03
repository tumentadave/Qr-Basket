import 'dart:convert';
import 'dart:html' as html if (dart.library.html) 'dart:html';
import 'dart:io' if (dart.library.io) 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart'
    if (dart.library.io) 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/app_export.dart';
import './widgets/app_info_widget.dart';
import './widgets/settings_item_widget.dart';
import './widgets/settings_section_widget.dart';
import './widgets/settings_toggle_widget.dart';
import './widgets/storage_info_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Settings state variables
  String _defaultCategory = 'General';
  bool _autoSaveLocation = true;
  bool _cameraFlashDefault = false;
  bool _scanSoundEffects = true;
  bool _biometricLock = false;
  String _autoLockTimer = '5 minutes';

  // Mock data for storage info
  int _totalQRCodes = 47;
  String _storageUsed = '2.3 MB';
  String _appVersion = '1.2.0';

  final List<String> _categories = [
    'General',
    'Shopping',
    'Business',
    'Personal',
    'Events',
    'Restaurants'
  ];

  final List<String> _autoLockOptions = [
    'Immediately',
    '1 minute',
    '5 minutes',
    '15 minutes',
    '30 minutes',
    'Never'
  ];

  // Mock QR codes data for export
  final List<Map<String, dynamic>> _mockQRData = [
    {
      "id": 1,
      "title": "Starbucks Loyalty Card",
      "content": "https://starbucks.com/rewards/123456789",
      "category": "Shopping",
      "dateCreated": "2025-07-15T10:30:00Z",
      "lastAccessed": "2025-08-03T09:15:00Z",
      "type": "URL"
    },
    {
      "id": 2,
      "title": "Business Card - John Smith",
      "content":
          "BEGIN:VCARD\nVERSION:3.0\nFN:John Smith\nORG:Tech Solutions Inc\nTEL:+1-555-123-4567\nEMAIL:john@techsolutions.com\nEND:VCARD",
      "category": "Business",
      "dateCreated": "2025-07-20T14:45:00Z",
      "lastAccessed": "2025-08-02T16:20:00Z",
      "type": "VCARD"
    },
    {
      "id": 3,
      "title": "WiFi Password - Home Network",
      "content": "WIFI:T:WPA;S:HomeNetwork_5G;P:SecurePassword123;H:false;;",
      "category": "Personal",
      "dateCreated": "2025-07-25T18:00:00Z",
      "lastAccessed": "2025-08-03T12:30:00Z",
      "type": "WIFI"
    }
  ];

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _defaultCategory = prefs.getString('defaultCategory') ?? 'General';
      _autoSaveLocation = prefs.getBool('autoSaveLocation') ?? true;
      _cameraFlashDefault = prefs.getBool('cameraFlashDefault') ?? false;
      _scanSoundEffects = prefs.getBool('scanSoundEffects') ?? true;
      _biometricLock = prefs.getBool('biometricLock') ?? false;
      _autoLockTimer = prefs.getString('autoLockTimer') ?? '5 minutes';
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('defaultCategory', _defaultCategory);
    await prefs.setBool('autoSaveLocation', _autoSaveLocation);
    await prefs.setBool('cameraFlashDefault', _cameraFlashDefault);
    await prefs.setBool('scanSoundEffects', _scanSoundEffects);
    await prefs.setBool('biometricLock', _biometricLock);
    await prefs.setString('autoLockTimer', _autoLockTimer);
  }

  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Default Category',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ..._categories.map((category) => ListTile(
                  title: Text(category),
                  trailing: _defaultCategory == category
                      ? CustomIconWidget(
                          iconName: 'check',
                          color: AppTheme.primaryCoral,
                          size: 20,
                        )
                      : null,
                  onTap: () {
                    setState(() => _defaultCategory = category);
                    _saveSettings();
                    Navigator.pop(context);
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _showAutoLockPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Auto-Lock Timer',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ..._autoLockOptions.map((option) => ListTile(
                  title: Text(option),
                  trailing: _autoLockTimer == option
                      ? CustomIconWidget(
                          iconName: 'check',
                          color: AppTheme.primaryCoral,
                          size: 20,
                        )
                      : null,
                  onTap: () {
                    setState(() => _autoLockTimer = option);
                    _saveSettings();
                    Navigator.pop(context);
                  },
                )),
          ],
        ),
      ),
    );
  }

  Future<void> _exportData(String format) async {
    try {
      String content;
      String filename;

      if (format == 'JSON') {
        content = jsonEncode({
          'exportDate': DateTime.now().toIso8601String(),
          'totalCodes': _mockQRData.length,
          'qrCodes': _mockQRData,
        });
        filename =
            'qr_basket_export_${DateTime.now().millisecondsSinceEpoch}.json';
      } else {
        // CSV format
        content = 'ID,Title,Content,Category,Date Created,Last Accessed,Type\n';
        for (var qr in _mockQRData) {
          content +=
              '${qr['id']},"${qr['title']}","${qr['content']}","${qr['category']}","${qr['dateCreated']}","${qr['lastAccessed']}","${qr['type']}"\n';
        }
        filename =
            'qr_basket_export_${DateTime.now().millisecondsSinceEpoch}.csv';
      }

      await _downloadFile(content, filename);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Data exported successfully as $format'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed. Please try again.'),
            backgroundColor: AppTheme.warningRed,
          ),
        );
      }
    }
  }

  Future<void> _downloadFile(String content, String filename) async {
    if (kIsWeb) {
      final bytes = utf8.encode(content);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", filename)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$filename');
      await file.writeAsString(content);

      // Share the file on mobile
      await Share.shareXFiles([XFile(file.path)], text: 'QR Basket Export');
    }
  }

  void _showExportOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Export Format',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'code',
                color: AppTheme.primaryTeal,
                size: 24,
              ),
              title: const Text('JSON Format'),
              subtitle: const Text('Complete data with metadata'),
              onTap: () {
                Navigator.pop(context);
                _exportData('JSON');
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'table_chart',
                color: AppTheme.primaryCoral,
                size: 24,
              ),
              title: const Text('CSV Format'),
              subtitle: const Text('Spreadsheet compatible'),
              onTap: () {
                Navigator.pop(context);
                _exportData('CSV');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showClearDataConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'This will permanently delete all your saved QR codes. This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _clearAllData();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.warningRed,
            ),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  Future<void> _clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      setState(() {
        _totalQRCodes = 0;
        _storageUsed = '0 MB';
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('All data cleared successfully'),
            backgroundColor: AppTheme.successGreen,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to clear data. Please try again.'),
            backgroundColor: AppTheme.warningRed,
          ),
        );
      }
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _shareApp() async {
    await Share.share(
      'Check out QR Basket - the best QR code wallet app! Download it now from your app store.',
      subject: 'QR Basket App',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // General Section
            SettingsSectionWidget(
              title: 'General',
              children: [
                SettingsItemWidget(
                  title: 'Default Category',
                  subtitle: _defaultCategory,
                  leadingIcon: CustomIconWidget(
                    iconName: 'category',
                    color: AppTheme.primaryCoral,
                    size: 24,
                  ),
                  onTap: _showCategoryPicker,
                ),
                SettingsToggleWidget(
                  title: 'Auto-Save Location',
                  subtitle: 'Automatically save QR location data',
                  value: _autoSaveLocation,
                  leadingIcon: CustomIconWidget(
                    iconName: 'location_on',
                    color: AppTheme.primaryTeal,
                    size: 24,
                  ),
                  onChanged: (value) {
                    setState(() => _autoSaveLocation = value);
                    _saveSettings();
                  },
                ),
                SettingsToggleWidget(
                  title: 'Camera Flash Default',
                  subtitle: 'Enable flash when scanning',
                  value: _cameraFlashDefault,
                  leadingIcon: CustomIconWidget(
                    iconName: 'flash_on',
                    color: AppTheme.neutralMedium,
                    size: 24,
                  ),
                  onChanged: (value) {
                    setState(() => _cameraFlashDefault = value);
                    _saveSettings();
                  },
                ),
                SettingsToggleWidget(
                  title: 'Scan Sound Effects',
                  subtitle: 'Play sound when QR code is scanned',
                  value: _scanSoundEffects,
                  leadingIcon: CustomIconWidget(
                    iconName: 'volume_up',
                    color: AppTheme.primaryCoral,
                    size: 24,
                  ),
                  onChanged: (value) {
                    setState(() => _scanSoundEffects = value);
                    _saveSettings();
                  },
                ),
              ],
            ),

            // Storage Section
            SettingsSectionWidget(
              title: 'Storage',
              children: [
                StorageInfoWidget(
                  totalQRCodes: _totalQRCodes,
                  storageUsed: _storageUsed,
                ),
                SettingsItemWidget(
                  title: 'Export Data',
                  subtitle: 'Export your QR codes as JSON or CSV',
                  leadingIcon: CustomIconWidget(
                    iconName: 'download',
                    color: AppTheme.primaryTeal,
                    size: 24,
                  ),
                  onTap: _showExportOptions,
                ),
                SettingsItemWidget(
                  title: 'Clear All Data',
                  subtitle: 'Permanently delete all saved QR codes',
                  leadingIcon: CustomIconWidget(
                    iconName: 'delete_forever',
                    color: AppTheme.warningRed,
                    size: 24,
                  ),
                  isDestructive: true,
                  onTap: _showClearDataConfirmation,
                ),
              ],
            ),

            // Privacy & Security Section
            SettingsSectionWidget(
              title: 'Privacy & Security',
              children: [
                SettingsToggleWidget(
                  title: 'Biometric Lock',
                  subtitle: 'Use Face ID or Touch ID to unlock app',
                  value: _biometricLock,
                  leadingIcon: CustomIconWidget(
                    iconName: 'fingerprint',
                    color: AppTheme.primaryCoral,
                    size: 24,
                  ),
                  onChanged: (value) {
                    setState(() => _biometricLock = value);
                    _saveSettings();
                  },
                ),
                SettingsItemWidget(
                  title: 'Auto-Lock Timer',
                  subtitle: _autoLockTimer,
                  leadingIcon: CustomIconWidget(
                    iconName: 'timer',
                    color: AppTheme.primaryTeal,
                    size: 24,
                  ),
                  onTap: _showAutoLockPicker,
                ),
                SettingsItemWidget(
                  title: 'App Permissions',
                  subtitle: 'Review camera and storage permissions',
                  leadingIcon: CustomIconWidget(
                    iconName: 'security',
                    color: AppTheme.neutralMedium,
                    size: 24,
                  ),
                  onTap: () {
                    // Navigate to system settings
                    if (Platform.isIOS) {
                      _launchUrl('app-settings:');
                    } else {
                      _launchUrl('package:com.qrbasket.app');
                    }
                  },
                ),
              ],
            ),

            // About Section
            SettingsSectionWidget(
              title: 'About',
              children: [
                AppInfoWidget(appVersion: _appVersion),
                SettingsItemWidget(
                  title: 'Rate App',
                  subtitle: 'Rate QR Basket on the App Store',
                  leadingIcon: CustomIconWidget(
                    iconName: 'star',
                    color: AppTheme.primaryCoral,
                    size: 24,
                  ),
                  onTap: () {
                    if (Platform.isIOS) {
                      _launchUrl(
                          'https://apps.apple.com/app/qr-basket/id123456789');
                    } else {
                      _launchUrl(
                          'https://play.google.com/store/apps/details?id=com.qrbasket.app');
                    }
                  },
                ),
                SettingsItemWidget(
                  title: 'Share App',
                  subtitle: 'Tell your friends about QR Basket',
                  leadingIcon: CustomIconWidget(
                    iconName: 'share',
                    color: AppTheme.primaryTeal,
                    size: 24,
                  ),
                  onTap: _shareApp,
                ),
                SettingsItemWidget(
                  title: 'Privacy Policy',
                  subtitle: 'Read our privacy policy',
                  leadingIcon: CustomIconWidget(
                    iconName: 'privacy_tip',
                    color: AppTheme.neutralMedium,
                    size: 24,
                  ),
                  onTap: () => _launchUrl('https://qrbasket.com/privacy'),
                ),
                SettingsItemWidget(
                  title: 'Terms of Service',
                  subtitle: 'Read our terms of service',
                  leadingIcon: CustomIconWidget(
                    iconName: 'description',
                    color: AppTheme.neutralMedium,
                    size: 24,
                  ),
                  onTap: () => _launchUrl('https://qrbasket.com/terms'),
                ),
              ],
            ),

            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }
}