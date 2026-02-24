import 'package:flutter/material.dart';
import '../../models/note.dart';
import '../../utils/constants.dart';
import '../../utils/date_formatter.dart';
import 'delete_confirmation.dart';

class NoteCard extends StatelessWidget {
  final Note note;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NoteCard({
    Key? key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Dismissible(
        key: ValueKey(note.id),
        direction: DismissDirection.endToStart,

        confirmDismiss: (_) async {
          return await showDialog<bool>(
                context: context,
                builder: (context) => DeleteConfirmationDialog(
                  noteTitle: note.title,
                  onConfirm: () => Navigator.pop(context, true),
                  onCancel: () => Navigator.pop(context, false),
                ),
              ) ??
              false;
        },

        onDismissed: (_) => onDelete(),

        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 252, 251, 251),
            borderRadius:
                BorderRadius.circular(AppConstants.cardBorderRadius),
          ),
          child: const Icon(
            Icons.delete_outline,
            color: Colors.white,
            size: 26,
          ),
        ),

        // Thêm GestureDetector ở đây để nhận sự kiện nhấn
        child: GestureDetector(
          onTap: onTap, 
          child: Card(
            margin: EdgeInsets.zero,
            elevation: AppConstants.cardElevation,
            shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(AppConstants.cardBorderRadius),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    note.title.isEmpty
                        ? AppStrings.untiledNote
                        : note.title,
                    maxLines: AppConstants.previewTitleLines,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: note.title.isEmpty
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: 8),

                  if (note.content.isNotEmpty)
                    Text(
                      note.content,
                      maxLines: AppConstants.previewContentLines,
                      overflow: TextOverflow.ellipsis,
                      style:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                                height: 1.4,
                              ),
                    )
                  else
                    Text(
                      'Không có nội dung',
                      style:
                          Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.textHint,
                                fontStyle: FontStyle.italic,
                              ),
                    ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Sửa: ${DateFormatter.formatDateTime(note.updatedAt)}',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.schedule,
                        size: 14,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}