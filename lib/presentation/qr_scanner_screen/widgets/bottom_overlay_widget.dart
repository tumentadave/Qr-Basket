import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BottomOverlayWidget extends StatelessWidget {
  final List<Map<String, dynamic>> recentScans;
  final Function(Map<String, dynamic>) onRecentScanTap;

  const BottomOverlayWidget({
    super.key,
    required this.recentScans,
    required this.onRecentScanTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 20.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.3),
            Colors.black.withValues(alpha: 0.7),
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Instruction text
              Text(
                'Scan QR Code',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Text(
                'Position the QR code within the frame',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2.h),

              // Recent scans section
              if (recentScans.isNotEmpty) ...[
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'history',
                      color: Colors.white.withValues(alpha: 0.8),
                      size: 4.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Recent Scans',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                SizedBox(
                  height: 8.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: recentScans.length > 5 ? 5 : recentScans.length,
                    separatorBuilder: (context, index) => SizedBox(width: 2.w),
                    itemBuilder: (context, index) {
                      final scan = recentScans[index];
                      return GestureDetector(
                        onTap: () => onRecentScanTap(scan),
                        child: Container(
                          width: 15.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomIconWidget(
                                iconName:
                                    _getIconForType(scan['type'] as String),
                                color: Colors.white,
                                size: 5.w,
                              ),
                              SizedBox(height: 0.5.h),
                              Text(
                                scan['title'] as String,
                                style: AppTheme.lightTheme.textTheme.labelSmall
                                    ?.copyWith(
                                  color: Colors.white,
                                  fontSize: 8.sp,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _getIconForType(String type) {
    switch (type.toLowerCase()) {
      case 'url':
        return 'link';
      case 'wifi':
        return 'wifi';
      case 'contact':
        return 'person';
      case 'email':
        return 'email';
      case 'phone':
        return 'phone';
      case 'sms':
        return 'message';
      default:
        return 'qr_code';
    }
  }
}
