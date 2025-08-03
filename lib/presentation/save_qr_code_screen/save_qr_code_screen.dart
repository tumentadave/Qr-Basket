import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/add_category_modal_widget.dart';
import './widgets/category_selection_widget.dart';
import './widgets/qr_code_preview_widget.dart';
import './widgets/qr_content_expandable_widget.dart';

class SaveQrCodeScreen extends StatefulWidget {
  const SaveQrCodeScreen({Key? key}) : super(key: key);

  @override
  State<SaveQrCodeScreen> createState() => _SaveQrCodeScreenState();
}

class _SaveQrCodeScreenState extends State<SaveQrCodeScreen> {
  final TextEditingController _titleController = TextEditingController();
  final FocusNode _titleFocusNode = FocusNode();

  // Mock QR data - in real app this would come from scanner
  final Map<String, dynamic> mockQrData = {
    "data": "https://www.example-restaurant.com/menu/special-offers",
    "type": "URL",
    "scannedAt": "2025-08-03T17:38:31.614712",
  };

  String _selectedCategory = 'Dining';
  bool _isLoading = false;
  bool _isTitleValid = false;
  final int _maxTitleLength = 50;

  final List<String> _customCategories = [];

  @override
  void initState() {
    super.initState();
    _generateAutoTitle();
    _titleController.addListener(_validateTitle);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _titleFocusNode.dispose();
    super.dispose();
  }

  void _generateAutoTitle() {
    final String qrData = mockQrData["data"] as String;
    final String qrType = mockQrData["type"] as String;

    String autoTitle = '';

    switch (qrType.toLowerCase()) {
      case 'url':
        if (qrData.contains('menu')) {
          autoTitle = 'Restaurant Menu';
        } else if (qrData.contains('shop') || qrData.contains('store')) {
          autoTitle = 'Store Link';
        } else if (qrData.contains('event')) {
          autoTitle = 'Event Details';
        } else {
          autoTitle = 'Website Link';
        }
        break;
      case 'text':
        autoTitle =
            qrData.length > 20 ? '${qrData.substring(0, 20)}...' : qrData;
        break;
      case 'contact':
        autoTitle = 'Contact Info';
        break;
      case 'wifi':
        autoTitle = 'WiFi Network';
        break;
      default:
        autoTitle = 'QR Code';
    }

    _titleController.text = autoTitle;
    _validateTitle();
  }

  void _validateTitle() {
    setState(() {
      _isTitleValid = _titleController.text.trim().isNotEmpty &&
          _titleController.text.trim().length >= 2;
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _showAddCategoryModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddCategoryModalWidget(
        onCategoryAdded: _onCategoryAdded,
      ),
    );
  }

  void _onCategoryAdded(String newCategory) {
    setState(() {
      _customCategories.add(newCategory);
      _selectedCategory = newCategory;
    });
  }

  Future<void> _saveQrCode() async {
    if (!_isTitleValid) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate save operation
    await Future.delayed(const Duration(milliseconds: 1500));

    // Haptic feedback for success
    HapticFeedback.lightImpact();

    if (mounted) {
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              CustomIconWidget(
                iconName: 'check_circle',
                color: AppTheme.successGreen,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'QR Code saved successfully!',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.pureWhite,
                ),
              ),
            ],
          ),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Navigate back to wallet home
      Navigator.pushReplacementNamed(context, '/qr-wallet-home-screen');
    }
  }

  void _cancelSave() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final String qrData = mockQrData["data"] as String;
    final String qrType = mockQrData["type"] as String;

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: _cancelSave,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color: AppTheme.neutralLight.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: CustomIconWidget(
                        iconName: 'close',
                        color: AppTheme.neutralDark,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'Save QR Code',
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      color: AppTheme.neutralDark,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // QR Code Preview
                    QrCodePreviewWidget(
                      qrData: qrData,
                      qrType: qrType,
                    ),

                    SizedBox(height: 4.h),

                    // Title Input
                    Text(
                      'Title',
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.neutralDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    TextField(
                      controller: _titleController,
                      focusNode: _titleFocusNode,
                      decoration: InputDecoration(
                        hintText: 'Enter a title for this QR code',
                        suffixIcon: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${_titleController.text.length}/$_maxTitleLength',
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: _titleController.text.length >
                                        _maxTitleLength * 0.8
                                    ? AppTheme.warningRed
                                    : AppTheme.neutralMedium,
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      maxLength: _maxTitleLength,
                      textCapitalization: TextCapitalization.words,
                      buildCounter: (context,
                              {required currentLength,
                              required isFocused,
                              maxLength}) =>
                          null,
                    ),

                    SizedBox(height: 3.h),

                    // Category Selection
                    CategorySelectionWidget(
                      selectedCategory: _selectedCategory,
                      onCategorySelected: _onCategorySelected,
                      onAddNewCategory: _showAddCategoryModal,
                    ),

                    SizedBox(height: 4.h),

                    // QR Content Expandable
                    QrContentExpandableWidget(
                      qrData: qrData,
                      qrType: qrType,
                    ),

                    SizedBox(height: 6.h),
                  ],
                ),
              ),
            ),

            // Bottom Action Buttons
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.shadowLight,
                    blurRadius: 4,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    height: 6.h,
                    child: ElevatedButton(
                      onPressed:
                          _isTitleValid && !_isLoading ? _saveQrCode : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isTitleValid && !_isLoading
                            ? AppTheme.primaryCoral
                            : AppTheme.neutralLight,
                        foregroundColor: _isTitleValid && !_isLoading
                            ? AppTheme.pureWhite
                            : AppTheme.neutralMedium,
                        elevation: _isTitleValid && !_isLoading ? 2 : 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppTheme.pureWhite,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Text(
                                  'Saving...',
                                  style: AppTheme
                                      .lightTheme.textTheme.labelLarge
                                      ?.copyWith(
                                    color: AppTheme.pureWhite,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomIconWidget(
                                  iconName: 'save',
                                  color: _isTitleValid && !_isLoading
                                      ? AppTheme.pureWhite
                                      : AppTheme.neutralMedium,
                                  size: 20,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  'Save to Wallet',
                                  style: AppTheme
                                      .lightTheme.textTheme.labelLarge
                                      ?.copyWith(
                                    color: _isTitleValid && !_isLoading
                                        ? AppTheme.pureWhite
                                        : AppTheme.neutralMedium,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Cancel Button
                  SizedBox(
                    width: double.infinity,
                    height: 6.h,
                    child: OutlinedButton(
                      onPressed: _isLoading ? null : _cancelSave,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: _isLoading
                              ? AppTheme.neutralLight
                              : AppTheme.primaryCoral,
                          width: 1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style:
                            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                          color: _isLoading
                              ? AppTheme.neutralMedium
                              : AppTheme.primaryCoral,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
