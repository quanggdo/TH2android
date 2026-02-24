import 'package:flutter/material.dart';

/// Application-wide constants
class AppConstants {
  // SharedPreferences Keys
  static const String notesStorageKey = 'notes_list';

  // UI Constants
  static const double cardBorderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double padding = 16.0;
  static const double smallPadding = 8.0;
  static const double mediumPadding = 12.0;

  // Text Constants
  static const int maxTitleLength = 100;
  static const int maxContentLength = 10000;
  static const int previewContentLines = 3;
  static const int previewTitleLines = 1;

  // Grid Constants
  static const int gridColumns = 2;
  static const double gridSpacing = 12.0;

  // Animation Durations
  static const Duration navigationDuration = Duration(milliseconds: 300);
  static const Duration animationDuration = Duration(milliseconds: 500);
  static const Duration delayDuration = Duration(milliseconds: 100);

  // Empty State
  static const double emptyStateIconSize = 80.0;
}

/// Application strings (Vietnamese)
class AppStrings {
  // App
  static const String appTitle = 'Smart Note';
  static const String studentNameHint = 'Đỗ Minh Quang';
  static const String studentIdHint = '2351060481';

  // Home Screen
  static const String searchHint = 'Tìm ghi chú...';
  static const String noNotesTitle = 'Bạn chưa có ghi chú nào';
  static const String noNotesSubtitle = 'Hãy tạo mới nhé!';
  static const String createNewNote = 'Tạo ghi chú mới';

  // Edit Screen
  static const String noteTitle = 'Tiêu đề ghi chú...';
  static const String noteContent = 'Nội dung...';
  static const String autoSaving = 'Đang lưu...';
  static const String saved = 'Đã lưu';

  // Delete Actions
  static const String deleteConfirmationTitle = 'Xóa ghi chú';
  static const String deleteConfirmationMessage = 'Bạn có chắc chắn muốn xóa ghi chú này không?';
  static const String deleteNote = 'Xóa';
  static const String delete = 'Xóa';
  static const String cancel = 'Hủy';
  static const String noteDeletedMessage = 'Ghi chú đã được xóa';

  // Errors
  static const String errorTitle = 'Lỗi';
  static const String errorMessage = 'Đã xảy ra lỗi';
  static const String errorSaving = 'Lỗi khi lưu ghi chú';
  static const String errorDeleting = 'Lỗi khi xóa ghi chú';
  static const String errorLoading = 'Lỗi khi tải ghi chú';

  // Success Messages
  static const String successSave = 'Ghi chú đã được lưu thành công';
  static const String successDelete = 'Ghi chú đã được xóa thành công';

  // Untitled
  static const String untiledNote = 'Ghi chú không tiêu đề';
}

/// Application color palette
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFFBBDEFB);

  // Accent Colors
  static const Color accent = Color(0xFFFF4081);
  static const Color accentLight = Color(0xFFFF80AB);

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFAFAFA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF5F5F5);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);

  // Functional Colors
  static const Color divider = Color(0xFFEBEBEB);
  static const Color error = Color(0xFFF44336);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Shadow Colors
  static const Color shadowColor = Color(0x1F000000);
}

/// Text Styles to be used with Theme
class AppTextStyles {
  // Heading
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  // Body
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Caption
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Label
  static const TextStyle label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );
}
