import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EditableTitleWidget extends StatefulWidget {
  final String initialTitle;
  final Function(String) onTitleChanged;

  const EditableTitleWidget({
    Key? key,
    required this.initialTitle,
    required this.onTitleChanged,
  }) : super(key: key);

  @override
  State<EditableTitleWidget> createState() => _EditableTitleWidgetState();
}

class _EditableTitleWidgetState extends State<EditableTitleWidget> {
  late TextEditingController _titleController;
  bool _isEditing = false;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle);
    _focusNode = FocusNode();
  }

  void _startEditing() {
    setState(() {
      _isEditing = true;
    });
    _focusNode.requestFocus();
    HapticFeedback.lightImpact();
  }

  void _saveTitle() {
    final newTitle = _titleController.text.trim();
    if (newTitle.isNotEmpty && newTitle != widget.initialTitle) {
      widget.onTitleChanged(newTitle);
      HapticFeedback.mediumImpact();
    }
    setState(() {
      _isEditing = false;
    });
    _focusNode.unfocus();
  }

  void _cancelEditing() {
    _titleController.text = widget.initialTitle;
    setState(() {
      _isEditing = false;
    });
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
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
          Expanded(
            child: _isEditing ? _buildEditingField() : _buildDisplayTitle(),
          ),
          SizedBox(width: 3.w),
          _isEditing ? _buildEditingActions() : _buildEditButton(),
        ],
      ),
    );
  }

  Widget _buildDisplayTitle() {
    return GestureDetector(
      onTap: _startEditing,
      child: Container(
        width: double.infinity,
        child: Text(
          _titleController.text.isEmpty
              ? 'Untitled QR Code'
              : _titleController.text,
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: AppTheme.neutralDark,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildEditingField() {
    return TextField(
      controller: _titleController,
      focusNode: _focusNode,
      style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
        color: AppTheme.textHighEmphasisLight,
        fontWeight: FontWeight.w700,
        height: 1.2,
      ),
      decoration: InputDecoration(
        hintText: 'Enter QR code title',
        hintStyle: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
          color: AppTheme.textMediumEmphasisLight,
          fontWeight: FontWeight.w500,
        ),
        border: InputBorder.none,
        contentPadding: EdgeInsets.zero,
      ),
      maxLines: 2,
      maxLength: 50,
      textCapitalization: TextCapitalization.words,
      onSubmitted: (_) => _saveTitle(),
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      onTap: _startEditing,
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: AppTheme.primaryCoral.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomIconWidget(
          iconName: 'edit',
          color: AppTheme.primaryCoral,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildEditingActions() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: _saveTitle,
          child: Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.successGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: 'check',
              color: AppTheme.successGreen,
              size: 20,
            ),
          ),
        ),
        SizedBox(width: 2.w),
        GestureDetector(
          onTap: _cancelEditing,
          child: Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: AppTheme.warningRed.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: 'close',
              color: AppTheme.warningRed,
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}