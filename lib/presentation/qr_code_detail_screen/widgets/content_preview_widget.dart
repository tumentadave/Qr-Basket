import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/app_export.dart';

class ContentPreviewWidget extends StatelessWidget {
  final String qrData;

  const ContentPreviewWidget({
    Key? key,
    required this.qrData,
  }) : super(key: key);

  QrDataType _getQrDataType() {
    if (qrData.startsWith('http://') || qrData.startsWith('https://')) {
      return QrDataType.url;
    } else if (qrData.startsWith('mailto:')) {
      return QrDataType.email;
    } else if (qrData.startsWith('tel:')) {
      return QrDataType.phone;
    } else if (qrData.startsWith('WIFI:')) {
      return QrDataType.wifi;
    } else if (qrData.contains('BEGIN:VCARD')) {
      return QrDataType.contact;
    } else if (qrData.startsWith('geo:')) {
      return QrDataType.location;
    } else {
      return QrDataType.text;
    }
  }

  String _getDisplayTitle() {
    switch (_getQrDataType()) {
      case QrDataType.url:
        return 'Website URL';
      case QrDataType.email:
        return 'Email Address';
      case QrDataType.phone:
        return 'Phone Number';
      case QrDataType.wifi:
        return 'WiFi Network';
      case QrDataType.contact:
        return 'Contact Information';
      case QrDataType.location:
        return 'Location';
      case QrDataType.text:
      default:
        return 'Text Content';
    }
  }

  String _getDisplayContent() {
    switch (_getQrDataType()) {
      case QrDataType.url:
        return qrData;
      case QrDataType.email:
        return qrData.replaceFirst('mailto:', '');
      case QrDataType.phone:
        return qrData.replaceFirst('tel:', '');
      case QrDataType.wifi:
        return _parseWifiInfo();
      case QrDataType.contact:
        return _parseContactInfo();
      case QrDataType.location:
        return qrData.replaceFirst('geo:', '');
      case QrDataType.text:
      default:
        return qrData;
    }
  }

  String _parseWifiInfo() {
    try {
      final parts = qrData.split(';');
      String ssid = '';
      String password = '';
      String security = '';

      for (String part in parts) {
        if (part.startsWith('S:')) {
          ssid = part.substring(2);
        } else if (part.startsWith('P:')) {
          password = part.substring(2);
        } else if (part.startsWith('T:')) {
          security = part.substring(2);
        }
      }

      return 'Network: $ssid\nSecurity: $security\nPassword: ${password.isNotEmpty ? '••••••••' : 'None'}';
    } catch (e) {
      return qrData;
    }
  }

  String _parseContactInfo() {
    try {
      final lines = qrData.split('\n');
      String name = '';
      String phone = '';
      String email = '';

      for (String line in lines) {
        if (line.startsWith('FN:')) {
          name = line.substring(3);
        } else if (line.startsWith('TEL:')) {
          phone = line.substring(4);
        } else if (line.startsWith('EMAIL:')) {
          email = line.substring(6);
        }
      }

      String result = '';
      if (name.isNotEmpty) result += 'Name: $name\n';
      if (phone.isNotEmpty) result += 'Phone: $phone\n';
      if (email.isNotEmpty) result += 'Email: $email';

      return result.isNotEmpty ? result : qrData;
    } catch (e) {
      return qrData;
    }
  }

  Color _getTypeColor() {
    switch (_getQrDataType()) {
      case QrDataType.url:
        return AppTheme.primaryCoral;
      case QrDataType.email:
        return AppTheme.primaryTeal;
      case QrDataType.phone:
        return AppTheme.successGreen;
      case QrDataType.wifi:
        return const Color(0xFF9B59B6);
      case QrDataType.contact:
        return const Color(0xFF3498DB);
      case QrDataType.location:
        return const Color(0xFFFF8C42);
      case QrDataType.text:
      default:
        return AppTheme.neutralMedium;
    }
  }

  String _getTypeIcon() {
    switch (_getQrDataType()) {
      case QrDataType.url:
        return 'link';
      case QrDataType.email:
        return 'email';
      case QrDataType.phone:
        return 'phone';
      case QrDataType.wifi:
        return 'wifi';
      case QrDataType.contact:
        return 'contact_page';
      case QrDataType.location:
        return 'location_on';
      case QrDataType.text:
      default:
        return 'text_fields';
    }
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: qrData));
    HapticFeedback.mediumImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Content copied to clipboard',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.pureWhite,
          ),
        ),
        backgroundColor: AppTheme.successGreen,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _launchExternalApp(BuildContext context) async {
    try {
      switch (_getQrDataType()) {
        case QrDataType.url:
          final uri = Uri.parse(qrData);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
          break;
        case QrDataType.email:
          final uri = Uri.parse(qrData);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
          break;
        case QrDataType.phone:
          final uri = Uri.parse(qrData);
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri);
          }
          break;
        case QrDataType.location:
          final uri = Uri.parse(
              'https://maps.google.com/?q=${qrData.replaceFirst('geo:', '')}');
          if (await canLaunchUrl(uri)) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
          break;
        default:
          _copyToClipboard(context);
          break;
      }
      HapticFeedback.mediumImpact();
    } catch (e) {
      _copyToClipboard(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: _getTypeColor().withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: _getTypeIcon(),
                  color: _getTypeColor(),
                  size: 20,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    _getDisplayTitle(),
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      color: _getTypeColor(),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Container(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.neutralLight.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.neutralLight,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    _getDisplayContent(),
                    style: AppTheme.getMonospaceStyle(
                      isLight: true,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ).copyWith(
                      color: AppTheme.textHighEmphasisLight,
                    ),
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                SizedBox(height: 3.h),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _copyToClipboard(context),
                        icon: CustomIconWidget(
                          iconName: 'content_copy',
                          color: AppTheme.pureWhite,
                          size: 16,
                        ),
                        label: Text(
                          'Copy',
                          style: AppTheme.lightTheme.textTheme.labelLarge
                              ?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.textMediumEmphasisLight,
                          foregroundColor: AppTheme.pureWhite,
                          padding: EdgeInsets.symmetric(vertical: 1.5.h),
                          elevation: 2,
                        ),
                      ),
                    ),
                    if (_getQrDataType() != QrDataType.text) ...[
                      SizedBox(width: 3.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _launchExternalApp(context),
                          icon: CustomIconWidget(
                            iconName: 'open_in_new',
                            color: AppTheme.pureWhite,
                            size: 16,
                          ),
                          label: Text(
                            'Open',
                            style: AppTheme.lightTheme.textTheme.labelLarge
                                ?.copyWith(
                              color: AppTheme.pureWhite,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _getTypeColor(),
                            foregroundColor: AppTheme.pureWhite,
                            padding: EdgeInsets.symmetric(vertical: 1.5.h),
                            elevation: 2,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum QrDataType {
  url,
  email,
  phone,
  wifi,
  contact,
  location,
  text,
}
