import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyStateWidget extends StatelessWidget {
  final VoidCallback onScanPressed;
  final bool isSearchResult;
  final String searchQuery;

  const EmptyStateWidget({
    Key? key,
    required this.onScanPressed,
    this.isSearchResult = false,
    this.searchQuery = '',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Basket illustration
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: AppTheme.neutralLight.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: isSearchResult ? 'search_off' : 'shopping_basket',
                  color: AppTheme.neutralMedium,
                  size: 20.w,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              isSearchResult ? 'No QR codes found' : 'Your QR Basket is Empty',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.neutralDark,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              isSearchResult
                  ? searchQuery.isNotEmpty
                      ? 'No QR codes match "$searchQuery". Try adjusting your search or filters.'
                      : 'No QR codes match your current filters. Try adjusting your filter settings.'
                  : 'Start building your collection by scanning your first QR code. All your saved codes will appear here for quick access.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.neutralMedium,
                    height: 1.5,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            if (!isSearchResult)
              ElevatedButton.icon(
                onPressed: onScanPressed,
                icon: CustomIconWidget(
                  iconName: 'qr_code_scanner',
                  color: AppTheme.pureWhite,
                  size: 5.w,
                ),
                label: Text(
                  'Scan Your First QR Code',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.pureWhite,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryCoral,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            if (isSearchResult)
              OutlinedButton.icon(
                onPressed: () {
                  // This would typically clear search/filters
                  // Implementation depends on parent widget callback
                },
                icon: CustomIconWidget(
                  iconName: 'clear_all',
                  color: AppTheme.primaryCoral,
                  size: 5.w,
                ),
                label: Text(
                  'Clear Search & Filters',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppTheme.primaryCoral,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppTheme.primaryCoral),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
