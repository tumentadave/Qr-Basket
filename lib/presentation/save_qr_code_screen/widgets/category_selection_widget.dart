import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CategorySelectionWidget extends StatefulWidget {
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function() onAddNewCategory;

  const CategorySelectionWidget({
    Key? key,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onAddNewCategory,
  }) : super(key: key);

  @override
  State<CategorySelectionWidget> createState() =>
      _CategorySelectionWidgetState();
}

class _CategorySelectionWidgetState extends State<CategorySelectionWidget> {
  final List<String> categories = [
    'Personal',
    'Business',
    'Shopping',
    'Dining',
    'Events',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            color: AppTheme.neutralDark,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        SizedBox(
          height: 6.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1,
            separatorBuilder: (context, index) => SizedBox(width: 2.w),
            itemBuilder: (context, index) {
              if (index == categories.length) {
                return _buildAddNewCategoryChip();
              }

              final category = categories[index];
              final isSelected = widget.selectedCategory == category;

              return _buildCategoryChip(category, isSelected);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String category, bool isSelected) {
    return GestureDetector(
      onTap: () => widget.onCategorySelected(category),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryTeal : AppTheme.neutralLight,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? AppTheme.primaryTeal : AppTheme.neutralLight,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            category,
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              color: isSelected ? AppTheme.pureWhite : AppTheme.neutralDark,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddNewCategoryChip() {
    return GestureDetector(
      onTap: widget.onAddNewCategory,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: AppTheme.primaryCoral,
            width: 1,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'add',
              color: AppTheme.primaryCoral,
              size: 16,
            ),
            SizedBox(width: 1.w),
            Text(
              'Add New',
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: AppTheme.primaryCoral,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
