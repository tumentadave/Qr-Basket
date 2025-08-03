import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CategoryFilterModalWidget extends StatefulWidget {
  final List<String> availableCategories;
  final List<String> selectedCategories;
  final Map<String, int> categoryCounts;
  final ValueChanged<List<String>> onSelectionChanged;

  const CategoryFilterModalWidget({
    Key? key,
    required this.availableCategories,
    required this.selectedCategories,
    required this.categoryCounts,
    required this.onSelectionChanged,
  }) : super(key: key);

  @override
  State<CategoryFilterModalWidget> createState() =>
      _CategoryFilterModalWidgetState();
}

class _CategoryFilterModalWidgetState extends State<CategoryFilterModalWidget> {
  late List<String> _tempSelectedCategories;

  @override
  void initState() {
    super.initState();
    _tempSelectedCategories = List.from(widget.selectedCategories);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 10.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 2.h),
            decoration: BoxDecoration(
              color: AppTheme.neutralMedium,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter by Category',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _tempSelectedCategories.clear();
                    });
                  },
                  child: Text(
                    'Clear All',
                    style: TextStyle(
                      color: AppTheme.primaryCoral,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 1.h),
          // Categories list
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: widget.availableCategories.length,
              itemBuilder: (context, index) {
                final category = widget.availableCategories[index];
                final count = widget.categoryCounts[category] ?? 0;
                final isSelected = _tempSelectedCategories.contains(category);

                return _buildCategoryItem(category, count, isSelected);
              },
            ),
          ),
          // Action buttons
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: Border(
                top: BorderSide(
                  color: AppTheme.neutralLight,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: AppTheme.neutralMedium),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onSelectionChanged(_tempSelectedCategories);
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Apply Filters${_tempSelectedCategories.isNotEmpty ? ' (${_tempSelectedCategories.length})' : ''}',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String category, int count, bool isSelected) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 6.w),
      leading: Container(
        width: 6.w,
        height: 6.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppTheme.primaryCoral : AppTheme.neutralMedium,
            width: 2,
          ),
          color: isSelected ? AppTheme.primaryCoral : Colors.transparent,
        ),
        child: isSelected
            ? CustomIconWidget(
                iconName: 'check',
                color: AppTheme.pureWhite,
                size: 4.w,
              )
            : null,
      ),
      title: Text(
        category,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: isSelected
                  ? AppTheme.primaryCoral
                  : Theme.of(context).colorScheme.onSurface,
            ),
      ),
      trailing: count > 0
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppTheme.primaryCoral.withValues(alpha: 0.2)
                    : AppTheme.neutralLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? AppTheme.primaryCoral
                          : AppTheme.neutralMedium,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            )
          : null,
      onTap: () {
        setState(() {
          if (isSelected) {
            _tempSelectedCategories.remove(category);
          } else {
            _tempSelectedCategories.add(category);
          }
        });
      },
    );
  }
}
