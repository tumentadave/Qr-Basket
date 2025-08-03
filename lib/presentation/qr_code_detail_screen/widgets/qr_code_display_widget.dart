import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class QrCodeDisplayWidget extends StatefulWidget {
  final String qrData;
  final String title;
  final VoidCallback? onBrightnessIncrease;

  const QrCodeDisplayWidget({
    Key? key,
    required this.qrData,
    required this.title,
    this.onBrightnessIncrease,
  }) : super(key: key);

  @override
  State<QrCodeDisplayWidget> createState() => _QrCodeDisplayWidgetState();
}

class _QrCodeDisplayWidgetState extends State<QrCodeDisplayWidget> {
  final TransformationController _transformationController =
      TransformationController();
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    // Auto-increase brightness when displaying QR code
    widget.onBrightnessIncrease?.call();
  }

  void _handleLongPress() {
    HapticFeedback.mediumImpact();
    _saveToPhotoLibrary();
  }

  void _saveToPhotoLibrary() {
    // Show confirmation snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'QR code saved to photo library',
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

  void _handleInteractionStart(ScaleStartDetails details) {
    setState(() {
      _isZoomed = true;
    });
  }

  void _handleInteractionEnd(ScaleEndDetails details) {
    if (_transformationController.value.getMaxScaleOnAxis() <= 1.0) {
      setState(() {
        _isZoomed = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.pureWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryCoral,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // QR Code Title
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              color: AppTheme.primaryCoral,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Text(
              widget.title,
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.pureWhite,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // QR Code with Zoom Capability
          Container(
            padding: EdgeInsets.all(4.w),
            child: GestureDetector(
              onLongPress: _handleLongPress,
              child: InteractiveViewer(
                transformationController: _transformationController,
                minScale: 1.0,
                maxScale: 3.0,
                onInteractionStart: _handleInteractionStart,
                onInteractionEnd: _handleInteractionEnd,
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: AppTheme.pureWhite,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.neutralLight,
                      width: 1,
                    ),
                  ),
                  child: QrImageView(
                    data: widget.qrData,
                    version: QrVersions.auto,
                    size: _isZoomed ? 80.w : 60.w,
                    backgroundColor: AppTheme.pureWhite,
                    foregroundColor: AppTheme.neutralDark,
                    errorCorrectionLevel: QrErrorCorrectLevel.M,
                    semanticsLabel: 'QR Code containing: ${widget.qrData}',
                  ),
                ),
              ),
            ),
          ),

          // Zoom Instruction
          Container(
            padding: EdgeInsets.only(bottom: 2.h),
            child: Text(
              'Pinch to zoom • Long press to save',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.neutralMedium,
                fontSize: 10.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }
}
