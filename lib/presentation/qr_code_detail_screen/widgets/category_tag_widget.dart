import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CategoryTagWidget extends StatelessWidget {
  final String category;
  final Function(String) onCategoryChanged;

  const CategoryTagWidget({
    Key? key,
    required this.category,
    required this.onCategoryChanged,
  }) : super(key: key);

  void _showCategoryModal(BuildContext context) {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _CategorySelectionModal(
        currentCategory: category,
        onCategorySelected: (newCategory) {
          onCategoryChanged(newCategory);
          Navigator.pop(context);
        },
      ),
    );
  }

  Color _getCategoryColor() {
    switch (category.toLowerCase()) {
      case 'business':
        return AppTheme.primaryCoral;
      case 'personal':
        return AppTheme.primaryTeal;
      case 'shopping':
        return AppTheme.successGreen;
      case 'restaurant':
        return const Color(0xFFFF8C42);
      case 'event':
        return const Color(0xFF9B59B6);
      case 'travel':
        return const Color(0xFF3498DB);
      case 'other':
      default:
        return AppTheme.neutralMedium;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: GestureDetector(
        onTap: () => _showCategoryModal(context),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: _getCategoryColor().withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: _getCategoryColor(),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: _getCategoryIcon(),
                color: _getCategoryColor(),
                size: 16,
              ),
              SizedBox(width: 2.w),
              Text(
                category,
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.pureWhite,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 2.w),
              CustomIconWidget(
                iconName: 'keyboard_arrow_down',
                color: _getCategoryColor(),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getCategoryIcon() {
    switch (category.toLowerCase()) {
      case 'business':
        return 'business';
      case 'personal':
        return 'person';
      case 'shopping':
        return 'shopping_cart';
      case 'restaurant':
        return 'restaurant';
      case 'event':
        return 'event';
      case 'travel':
        return 'flight';
      case 'other':
      default:
        return 'category';
    }
  }
}

class _CategorySelectionModal extends StatelessWidget {
  final String currentCategory;
  final Function(String) onCategorySelected;

  const _CategorySelectionModal({
    Key? key,
    required this.currentCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  final List<Map<String, dynamic>> categories = const [
    {'name': 'Business', 'icon': 'business', 'color': AppTheme.primaryCoral},
    {'name': 'Personal', 'icon': 'person', 'color': AppTheme.primaryTeal},
    {
      'name': 'Shopping',
      'icon': 'shopping_cart',
      'color': AppTheme.successGreen
    },
    {'name': 'Restaurant', 'icon': 'restaurant', 'color': Color(0xFFFF8C42)},
    {'name': 'Event', 'icon': 'event', 'color': Color(0xFF9B59B6)},
    {'name': 'Travel', 'icon': 'flight', 'color': Color(0xFF3498DB)},
    {'name': 'Other', 'icon': 'category', 'color': AppTheme.neutralMedium},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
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
          // Handle bar
          Container(
            margin: EdgeInsets.only(top: 2.h),
            width: 12.w,
            height: 0.5.h,
            decoration: BoxDecoration(
              color: AppTheme.neutralLight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          Container(
            padding: EdgeInsets.symmetric(vertical: 2.h),
            child: Text(
              'Select Category',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.neutralDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // Category list
          Container(
            constraints: BoxConstraints(maxHeight: 50.h),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category['name'] == currentCategory;

                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onCategorySelected(category['name']);
                  },
                  child: Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.5.h),
                    padding:
                        EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (category['color'] as Color).withValues(alpha: 0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected
                          ? Border.all(
                              color: category['color'] as Color, width: 2)
                          : null,
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: category['icon'],
                          color: category['color'] as Color,
                          size: 24,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            category['name'],
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: AppTheme.textHighEmphasisLight,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (isSelected)
                          CustomIconWidget(
                            iconName: 'check_circle',
                            color: category['color'] as Color,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}
