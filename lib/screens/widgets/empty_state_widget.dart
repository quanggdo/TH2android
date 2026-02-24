import 'package:flutter/material.dart';
import '../../utils/constants.dart';

/// Empty state widget displayed when no notes exist
/// Includes illustration and action button
class EmptyStateWidget extends StatelessWidget {
  final VoidCallback onFabPressed;

  const EmptyStateWidget({
    Key? key,
    required this.onFabPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon/Illustration
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.note_outlined,
                size: AppConstants.emptyStateIconSize,
                color: AppColors.textHint,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            Text(
              AppStrings.noNotesTitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                AppStrings.noNotesSubtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ),
            const SizedBox(height: 32),

            // Action Button
            ElevatedButton.icon(
              onPressed: onFabPressed,
              icon: const Icon(Icons.add_rounded),
              label: const Text(AppStrings.createNewNote),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
