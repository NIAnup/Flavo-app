// import 'package:flutter/material.dart';
// import 'package:myapp/core/theme/app_colors.dart';

// class AppTheme {
//   static final TextTheme _appTextTheme = const TextTheme(
//     displayLarge: TextStyle(fontSize: 57, fontWeight: FontWeight.bold),
//     titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
//     bodyMedium: TextStyle(fontSize: 14),
//   );

//   static final ThemeData lightTheme = ThemeData(
//     useMaterial3: true,
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: AppColors.primarySeedColor,
//       brightness: Brightness.light,
//       primary: AppColors.primary,
//       secondary: AppColors.secondary,
//       background: AppColors.background,
//       surface: AppColors.surface,
//       error: AppColors.error,
//       onPrimary: AppColors.onPrimary,
//       onSecondary: AppColors.onSecondary,
//       onBackground: AppColors.onBackground,
//       onSurface: AppColors.onSurface,
//       onError: AppColors.onError,
//     ),
//     textTheme: _appTextTheme,
//     appBarTheme: const AppBarTheme(
//       backgroundColor: AppColors.primary,
//       foregroundColor: AppColors.onPrimary,
//       titleTextStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//     ),
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         foregroundColor: AppColors.onPrimary,
//         backgroundColor: AppColors.primary,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//         textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//       ),
//     ),
//   );

//   static final ThemeData darkTheme = ThemeData(
//     useMaterial3: true,
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: AppColors.primarySeedColor,
//       brightness: Brightness.dark,
//     ),
//     textTheme: _appTextTheme,
//     appBarTheme: AppBarTheme(
//       backgroundColor: Colors.grey[900],
//       foregroundColor: Colors.white,
//       titleTextStyle: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//     ),
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         foregroundColor: Colors.black,
//         backgroundColor: AppColors.primarySeedColor,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//         textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//       ),
//     ),
//   );
// }
