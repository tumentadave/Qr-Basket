import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/category_filter_chips_widget.dart';
import './widgets/category_filter_modal_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/qr_code_card_widget.dart';
import './widgets/search_bar_widget.dart';

class QrWalletHomeScreen extends StatefulWidget {
  const QrWalletHomeScreen({Key? key}) : super(key: key);

  @override
  State<QrWalletHomeScreen> createState() => _QrWalletHomeScreenState();
}

class _QrWalletHomeScreenState extends State<QrWalletHomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';
  List<String> _selectedCategories = [];
  bool _isMultiSelectMode = false;
  List<int> _selectedQrIds = [];
  final ScrollController _scrollController = ScrollController();

  // Mock QR code data
  final List<Map<String, dynamic>> _allQrCodes = [
    {
      "id": 1,
      "title": "Starbucks Loyalty Card",
      "category": "Loyalty",
      "content": "https://starbucks.com/rewards/member/12345",
      "createdAt": DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      "id": 2,
      "title": "WiFi Password - Home",
      "category": "WiFi",
      "content": "WIFI:T:WPA;S:HomeNetwork;P:mypassword123;H:false;;",
      "createdAt": DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      "id": 3,
      "title": "Restaurant Menu",
      "category": "Menu",
      "content": "https://restaurant.com/menu/digital",
      "createdAt": DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      "id": 4,
      "title": "Business Card - John Doe",
      "category": "Contact",
      "content":
          "BEGIN:VCARD\nVERSION:3.0\nFN:John Doe\nORG:Tech Corp\nTEL:+1234567890\nEMAIL:john@techcorp.com\nEND:VCARD",
      "createdAt": DateTime.now().subtract(const Duration(days: 3)),
    },
    {
      "id": 5,
      "title": "Event Ticket - Concert",
      "category": "Event",
      "content": "https://tickets.com/event/concert/ticket/ABC123",
      "createdAt": DateTime.now().subtract(const Duration(days: 5)),
    },
    {
      "id": 6,
      "title": "Discount Coupon - 20% Off",
      "category": "Coupon",
      "content": "COUPON:SAVE20:EXPIRES:2024-12-31",
      "createdAt": DateTime.now().subtract(const Duration(days: 7)),
    },
    {
      "id": 7,
      "title": "Office WiFi",
      "category": "WiFi",
      "content": "WIFI:T:WPA2;S:OfficeNetwork;P:office2024;H:false;;",
      "createdAt": DateTime.now().subtract(const Duration(days: 10)),
    },
    {
      "id": 8,
      "title": "Gym Membership",
      "category": "Membership",
      "content": "https://gym.com/member/789456",
      "createdAt": DateTime.now().subtract(const Duration(days: 14)),
    },
  ];

  List<Map<String, dynamic>> get _filteredQrCodes {
    List<Map<String, dynamic>> filtered = List.from(_allQrCodes);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((qr) {
        final title = (qr['title'] as String? ?? '').toLowerCase();
        final category = (qr['category'] as String? ?? '').toLowerCase();
        final content = (qr['content'] as String? ?? '').toLowerCase();
        final query = _searchQuery.toLowerCase();

        return title.contains(query) ||
            category.contains(query) ||
            content.contains(query);
      }).toList();
    }

    // Apply category filter
    if (_selectedCategories.isNotEmpty) {
      filtered = filtered.where((qr) {
        final category = qr['category'] as String? ?? '';
        return _selectedCategories.contains(category);
      }).toList();
    }

    // Sort by creation date (newest first)
    filtered.sort((a, b) {
      final dateA = a['createdAt'] as DateTime? ?? DateTime.now();
      final dateB = b['createdAt'] as DateTime? ?? DateTime.now();
      return dateB.compareTo(dateA);
    });

    return filtered;
  }

  List<String> get _availableCategories {
    final categories = _allQrCodes
        .map((qr) => qr['category'] as String? ?? 'General')
        .toSet()
        .toList();
    categories.sort();
    return categories;
  }

  Map<String, int> get _categoryCounts {
    final counts = <String, int>{};
    for (final qr in _allQrCodes) {
      final category = qr['category'] as String? ?? 'General';
      counts[category] = (counts[category] ?? 0) + 1;
    }
    return counts;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildWalletTab(),
          _buildScannerTab(),
          _buildSettingsTab(),
        ],
      ),
      floatingActionButton: _tabController.index == 0 && !_isMultiSelectMode
          ? FloatingActionButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/qr-scanner-screen'),
              backgroundColor: AppTheme.primaryCoral,
              child: CustomIconWidget(
                iconName: 'qr_code_scanner',
                color: AppTheme.pureWhite,
                size: 7.w,
              ),
            )
          : null,
      bottomNavigationBar:
          _isMultiSelectMode ? _buildMultiSelectBottomBar() : null,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      title: Row(
        children: [
          CustomIconWidget(
            iconName: 'shopping_basket',
            color: AppTheme.primaryCoral,
            size: 8.w,
          ),
          SizedBox(width: 2.w),
          Text(
            'QR Basket',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primaryCoral,
                ),
          ),
        ],
      ),
      actions: [
        if (_isMultiSelectMode)
          TextButton(
            onPressed: _exitMultiSelectMode,
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppTheme.primaryCoral,
                fontWeight: FontWeight.w500,
              ),
            ),
          )
        else
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/settings-screen'),
            icon: CustomIconWidget(
              iconName: 'settings',
              color: AppTheme.neutralMedium,
              size: 6.w,
            ),
          ),
      ],
      bottom: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: 'Wallet'),
          Tab(text: 'Scanner'),
          Tab(text: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildWalletTab() {
    return RefreshIndicator(
      onRefresh: _refreshData,
      color: AppTheme.primaryCoral,
      child: Column(
        children: [
          if (!_isMultiSelectMode) ...[
            SearchBarWidget(
              searchQuery: _searchQuery,
              onSearchChanged: _onSearchChanged,
              onFilterTap: _showCategoryFilter,
              hasActiveFilters: _selectedCategories.isNotEmpty,
            ),
            CategoryFilterChipsWidget(
              selectedCategories: _selectedCategories,
              categoryCounts: _categoryCounts,
              onCategoryToggle: _toggleCategory,
              onClearAll: _clearAllFilters,
            ),
          ],
          Expanded(
            child: _filteredQrCodes.isEmpty
                ? EmptyStateWidget(
                    onScanPressed: () =>
                        Navigator.pushNamed(context, '/qr-scanner-screen'),
                    isSearchResult: _searchQuery.isNotEmpty ||
                        _selectedCategories.isNotEmpty,
                    searchQuery: _searchQuery,
                  )
                : ListView.builder(
                    controller: _scrollController,
                    itemCount: _filteredQrCodes.length,
                    itemBuilder: (context, index) {
                      final qrData = _filteredQrCodes[index];
                      final qrId = qrData['id'] as int;

                      return QrCodeCardWidget(
                        qrData: qrData,
                        onTap: () => _onQrCodeTap(qrData),
                        onShare: () => _shareQrCode(qrData),
                        onEdit: () => _editQrCode(qrData),
                        onDuplicate: () => _duplicateQrCode(qrData),
                        onDelete: () => _deleteQrCode(qrId),
                        isSelected: _selectedQrIds.contains(qrId),
                        isMultiSelectMode: _isMultiSelectMode,
                        onSelectionChanged: (selected) =>
                            _toggleQrSelection(qrId, selected),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'qr_code_scanner',
            color: AppTheme.primaryCoral,
            size: 20.w,
          ),
          SizedBox(height: 4.h),
          Text(
            'QR Code Scanner',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Tap the button below to start scanning QR codes',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.neutralMedium,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/qr-scanner-screen'),
            icon: CustomIconWidget(
              iconName: 'camera_alt',
              color: AppTheme.pureWhite,
              size: 5.w,
            ),
            label: const Text('Start Scanning'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'settings',
            color: AppTheme.primaryCoral,
            size: 20.w,
          ),
          SizedBox(height: 4.h),
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Configure your QR Basket preferences',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.neutralMedium,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/settings-screen'),
            icon: CustomIconWidget(
              iconName: 'tune',
              color: AppTheme.pureWhite,
              size: 5.w,
            ),
            label: const Text('Open Settings'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMultiSelectBottomBar() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(
            color: AppTheme.neutralLight,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Text(
              '${_selectedQrIds.length} selected',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const Spacer(),
            IconButton(
              onPressed:
                  _selectedQrIds.isNotEmpty ? _shareSelectedQrCodes : null,
              icon: CustomIconWidget(
                iconName: 'share',
                color: _selectedQrIds.isNotEmpty
                    ? AppTheme.primaryCoral
                    : AppTheme.neutralMedium,
                size: 6.w,
              ),
            ),
            IconButton(
              onPressed:
                  _selectedQrIds.isNotEmpty ? _deleteSelectedQrCodes : null,
              icon: CustomIconWidget(
                iconName: 'delete',
                color: _selectedQrIds.isNotEmpty
                    ? AppTheme.warningRed
                    : AppTheme.neutralMedium,
                size: 6.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _showCategoryFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CategoryFilterModalWidget(
        availableCategories: _availableCategories,
        selectedCategories: _selectedCategories,
        categoryCounts: _categoryCounts,
        onSelectionChanged: (categories) {
          setState(() {
            _selectedCategories = categories;
          });
        },
      ),
    );
  }

  void _toggleCategory(String category) {
    setState(() {
      if (_selectedCategories.contains(category)) {
        _selectedCategories.remove(category);
      } else {
        _selectedCategories.add(category);
      }
    });
  }

  void _clearAllFilters() {
    setState(() {
      _selectedCategories.clear();
    });
  }

  void _onQrCodeTap(Map<String, dynamic> qrData) {
    if (_isMultiSelectMode) {
      final qrId = qrData['id'] as int;
      _toggleQrSelection(qrId, !_selectedQrIds.contains(qrId));
    } else {
      Navigator.pushNamed(
        context,
        '/qr-code-detail-screen',
        arguments: qrData,
      );
    }
  }

  void _toggleQrSelection(int qrId, bool selected) {
    setState(() {
      if (selected) {
        _selectedQrIds.add(qrId);
        if (!_isMultiSelectMode) {
          _isMultiSelectMode = true;
        }
      } else {
        _selectedQrIds.remove(qrId);
        if (_selectedQrIds.isEmpty) {
          _isMultiSelectMode = false;
        }
      }
    });
  }

  void _exitMultiSelectMode() {
    setState(() {
      _isMultiSelectMode = false;
      _selectedQrIds.clear();
    });
  }

  void _shareQrCode(Map<String, dynamic> qrData) {
    // Implementation for sharing single QR code
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing "${qrData['title']}"'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  void _editQrCode(Map<String, dynamic> qrData) {
    Navigator.pushNamed(
      context,
      '/save-qr-code-screen',
      arguments: qrData,
    );
  }

  void _duplicateQrCode(Map<String, dynamic> qrData) {
    // Implementation for duplicating QR code
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Duplicated "${qrData['title']}"'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
  }

  void _deleteQrCode(int qrId) {
    setState(() {
      _allQrCodes.removeWhere((qr) => qr['id'] == qrId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('QR code deleted'),
        backgroundColor: AppTheme.warningRed,
      ),
    );
  }

  void _shareSelectedQrCodes() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing ${_selectedQrIds.length} QR codes'),
        backgroundColor: AppTheme.successGreen,
      ),
    );
    _exitMultiSelectMode();
  }

  void _deleteSelectedQrCodes() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete QR Codes'),
        content: Text(
          'Are you sure you want to delete ${_selectedQrIds.length} QR codes? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppTheme.neutralMedium),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _allQrCodes
                    .removeWhere((qr) => _selectedQrIds.contains(qr['id']));
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${_selectedQrIds.length} QR codes deleted'),
                  backgroundColor: AppTheme.warningRed,
                ),
              );
              _exitMultiSelectMode();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.warningRed,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Future<void> _refreshData() async {
    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    // In a real app, this would fetch updated data from storage or cloud
    setState(() {
      // Refresh completed
    });
  }
}
