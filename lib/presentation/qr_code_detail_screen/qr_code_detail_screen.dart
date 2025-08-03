import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/action_buttons_widget.dart';
import './widgets/category_tag_widget.dart';
import './widgets/content_preview_widget.dart';
import './widgets/editable_title_widget.dart';
import './widgets/qr_code_display_widget.dart';
import './widgets/timestamp_info_widget.dart';

class QrCodeDetailScreen extends StatefulWidget {
  const QrCodeDetailScreen({Key? key}) : super(key: key);

  @override
  State<QrCodeDetailScreen> createState() => _QrCodeDetailScreenState();
}

class _QrCodeDetailScreenState extends State<QrCodeDetailScreen> {
  late Map<String, dynamic> qrCodeData;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  // Mock QR code data
  final Map<String, dynamic> mockQrCodeData = {
    "id": "qr_001",
    "title": "Restaurant Menu - Bella Vista",
    "qrData": "https://bellavista-restaurant.com/menu",
    "category": "Restaurant",
    "createdAt": DateTime.now().subtract(const Duration(days: 3, hours: 2)),
    "lastAccessed":
        DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
    "scanCount": 12,
    "isFavorite": false,
    "notes": "Main menu for dinner service",
  };

  @override
  void initState() {
    super.initState();
    _loadQrCodeData();
    _increaseBrightness();
  }

  void _loadQrCodeData() {
    try {
      // Simulate loading from local storage
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            qrCodeData = Map<String, dynamic>.from(mockQrCodeData);
            _isLoading = false;
          });
          _updateLastAccessed();
        }
      });
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Failed to load QR code data';
        _isLoading = false;
      });
    }
  }

  void _increaseBrightness() {
    // Auto-increase screen brightness for better QR code scanning
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  void _updateLastAccessed() {
    setState(() {
      qrCodeData['lastAccessed'] = DateTime.now();
      qrCodeData['scanCount'] = (qrCodeData['scanCount'] as int) + 1;
    });
  }

  void _handleTitleChanged(String newTitle) {
    setState(() {
      qrCodeData['title'] = newTitle;
    });
    _saveQrCodeData();
    HapticFeedback.mediumImpact();
  }

  void _handleCategoryChanged(String newCategory) {
    setState(() {
      qrCodeData['category'] = newCategory;
    });
    _saveQrCodeData();
    HapticFeedback.mediumImpact();
  }

  void _saveQrCodeData() {
    // Simulate saving to local storage
    // In real implementation, this would save to SQLite or Hive
  }

  void _handleEdit() {
    // Navigate to edit screen or show edit modal
    Navigator.pushNamed(context, '/save-qr-code-screen');
  }

  void _handleDuplicate() {
    // Create a copy of the current QR code
    final duplicatedData = Map<String, dynamic>.from(qrCodeData);
    duplicatedData['id'] = 'qr_${DateTime.now().millisecondsSinceEpoch}';
    duplicatedData['title'] = '${qrCodeData['title']} (Copy)';
    duplicatedData['createdAt'] = DateTime.now();
    duplicatedData['lastAccessed'] = DateTime.now();
    duplicatedData['scanCount'] = 0;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'QR code duplicated successfully',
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

  void _handleDelete() {
    // Delete the QR code and navigate back
    Navigator.pop(context, {'deleted': true, 'id': qrCodeData['id']});

    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'QR code deleted successfully',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.pureWhite,
          ),
        ),
        backgroundColor: AppTheme.warningRed,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showOverflowMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppTheme.pureWhite,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.only(top: 2.h),
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.neutralLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            _buildMenuOption(
              icon: 'favorite_border',
              title: 'Add to Favorites',
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  qrCodeData['isFavorite'] =
                      !(qrCodeData['isFavorite'] as bool);
                });
                HapticFeedback.lightImpact();
              },
            ),
            _buildMenuOption(
              icon: 'info_outline',
              title: 'QR Code Info',
              onTap: () {
                Navigator.pop(context);
                _showInfoDialog();
              },
            ),
            _buildMenuOption(
              icon: 'refresh',
              title: 'Regenerate QR Code',
              onTap: () {
                Navigator.pop(context);
                _regenerateQrCode();
              },
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              color: AppTheme.textHighEmphasisLight,
              size: 24,
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: Text(
                title,
                style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textHighEmphasisLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.pureWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'QR Code Information',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.textHighEmphasisLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Scan Count', '${qrCodeData['scanCount']} times'),
            _buildInfoRow(
                'Data Size', '${qrCodeData['qrData'].length} characters'),
            _buildInfoRow('Format', 'QR Code'),
            _buildInfoRow('Error Correction', 'Medium (15%)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                color: AppTheme.primaryCoral,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 25.w,
            child: Text(
              '$label:',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textMediumEmphasisLight,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textHighEmphasisLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _regenerateQrCode() {
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'QR code regenerated successfully',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.lightTheme.appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.textHighEmphasisLight,
            size: 24,
          ),
        ),
        title: Text(
          'QR Code Details',
          style: AppTheme.lightTheme.appBarTheme.titleTextStyle?.copyWith(
            color: AppTheme.textHighEmphasisLight,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _showOverflowMenu,
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color: AppTheme.textHighEmphasisLight,
              size: 24,
            ),
          ),
        ],
      ),
      body: _isLoading
          ? _buildLoadingState()
          : _hasError
              ? _buildErrorState()
              : _buildContent(),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: AppTheme.primaryCoral,
          ),
          SizedBox(height: 2.h),
          Text(
            'Loading QR code...',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'error_outline',
            color: AppTheme.warningRed,
            size: 48,
          ),
          SizedBox(height: 2.h),
          Text(
            'Error Loading QR Code',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textHighEmphasisLight,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            _errorMessage,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isLoading = true;
                _hasError = false;
              });
              _loadQrCodeData();
            },
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // QR Code Display
          QrCodeDisplayWidget(
            qrData: qrCodeData['qrData'] as String,
            title: qrCodeData['title'] as String,
            onBrightnessIncrease: _increaseBrightness,
          ),

          // Editable Title
          EditableTitleWidget(
            initialTitle: qrCodeData['title'] as String,
            onTitleChanged: _handleTitleChanged,
          ),

          // Category Tag
          Container(
            alignment: Alignment.centerLeft,
            child: CategoryTagWidget(
              category: qrCodeData['category'] as String,
              onCategoryChanged: _handleCategoryChanged,
            ),
          ),

          SizedBox(height: 2.h),

          // Timestamp Information
          TimestampInfoWidget(
            createdAt: qrCodeData['createdAt'] as DateTime,
            lastAccessed: qrCodeData['lastAccessed'] as DateTime,
          ),

          // Content Preview
          ContentPreviewWidget(
            qrData: qrCodeData['qrData'] as String,
          ),

          // Action Buttons
          ActionButtonsWidget(
            qrData: qrCodeData['qrData'] as String,
            title: qrCodeData['title'] as String,
            onEdit: _handleEdit,
            onDuplicate: _handleDuplicate,
            onDelete: _handleDelete,
          ),

          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // Reset system UI overlay style
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
      ),
    );
    super.dispose();
  }
}
