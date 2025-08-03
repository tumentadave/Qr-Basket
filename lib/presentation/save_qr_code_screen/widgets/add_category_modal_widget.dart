import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AddCategoryModalWidget extends StatefulWidget {
  final Function(String) onCategoryAdded;

  const AddCategoryModalWidget({
    Key? key,
    required this.onCategoryAdded,
  }) : super(key: key);

  @override
  State<AddCategoryModalWidget> createState() => _AddCategoryModalWidgetState();
}

class _AddCategoryModalWidgetState extends State<AddCategoryModalWidget> {
  final TextEditingController _categoryController = TextEditingController();
  final FocusNode _categoryFocusNode = FocusNode();
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _categoryController.addListener(_validateInput);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _categoryFocusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _categoryFocusNode.dispose();
    super.dispose();
  }

  void _validateInput() {
    setState(() {
      _isValid = _categoryController.text.trim().isNotEmpty &&
          _categoryController.text.trim().length >= 2;
    });
  }

  void _addCategory() {
    if (_isValid) {
      widget.onCategoryAdded(_categoryController.text.trim());
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 6.w,
        right: 6.w,
        top: 4.h,
        bottom: MediaQuery.of(context).viewInsets.bottom + 4.h,
      ),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.neutralLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'add_circle_outline',
                color: AppTheme.primaryCoral,
                size: 24,
              ),
              SizedBox(width: 3.w),
              Text(
                'Add New Category',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.neutralDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Text(
            'Category Name',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.neutralDark,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 1.h),
          TextField(
            controller: _categoryController,
            focusNode: _categoryFocusNode,
            decoration: InputDecoration(
              hintText: 'Enter category name',
              suffixIcon: _categoryController.text.isNotEmpty
                  ? GestureDetector(
                      onTap: () {
                        _categoryController.clear();
                      },
                      child: CustomIconWidget(
                        iconName: 'clear',
                        color: AppTheme.neutralMedium,
                        size: 20,
                      ),
                    )
                  : null,
            ),
            textCapitalization: TextCapitalization.words,
            maxLength: 20,
            onSubmitted: (_) => _addCategory(),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    'Cancel',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.primaryCoral,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: _isValid ? _addCategory : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isValid
                        ? AppTheme.primaryCoral
                        : AppTheme.neutralLight,
                    foregroundColor:
                        _isValid ? AppTheme.pureWhite : AppTheme.neutralMedium,
                  ),
                  child: Text(
                    'Add Category',
                    style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                      color: _isValid
                          ? AppTheme.pureWhite
                          : AppTheme.neutralMedium,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
