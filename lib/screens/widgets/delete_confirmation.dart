import 'package:flutter/material.dart';
import '../../utils/constants.dart';

/// Delete confirmation dialog widget
/// Shows note title and asks for confirmation before deletion
class DeleteConfirmationDialog extends StatelessWidget {
  final String noteTitle;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  const DeleteConfirmationDialog({
    Key? key,
    required this.noteTitle,
    required this.onConfirm,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      title: Text(AppStrings.deleteConfirmationTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.deleteConfirmationMessage),
          const SizedBox(height: 16),
          // Show the note title being deleted
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.errorLight,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.error.withOpacity(0.3),
              ),
            ),
            child: Text(
              noteTitle.isEmpty ? AppStrings.untiledNote : noteTitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppColors.error,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      actions: [
        // Cancel Button
        TextButton(
          onPressed: onCancel,
          child: Text(
            AppStrings.cancel,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
        // Delete Button
        TextButton(
          onPressed: onConfirm,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.error,
          ),
          child: Text(AppStrings.deleteNote),
        ),
      ],
    );
  }
}
