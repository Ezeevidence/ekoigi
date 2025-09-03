import 'package:flutter/material.dart';

class AppColors {
  static const Color forestGreen = Color(0xFF228B22); // Forest Green
  static const Color secondaryColor = Color(0xFF8B4513); // Earthy Brown as secondary
}

class AppTextStyles {
  static TextStyle? bodyMedium;
  static TextStyle? bodySmall;
  static TextStyle? bodyLarge;
  static TextStyle? headlineSmall;
  static TextStyle? headlineMedium;
  static TextStyle? titleMedium;
  static TextStyle? labelLarge;

  static void initialize(TextTheme textTheme) {
    bodyMedium = textTheme.bodyMedium;
    bodySmall = textTheme.bodySmall;
    bodyLarge = textTheme.bodyLarge;
    headlineSmall = textTheme.headlineSmall;
    headlineMedium = textTheme.headlineMedium;
    titleMedium = textTheme.titleMedium;
    labelLarge = textTheme.labelLarge;
  }
}

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {

    final textTheme = Theme.of(context).textTheme.copyWith(
      bodyMedium: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
        color: Color(0xFF1D2939),
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        color: Color(0xFF1D2939),
      ),
      bodyLarge: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 20,
        color: Color(0xFF1D2939),
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 24,
        color: Color(0xFF333333),
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 30,
        color: Color(0xFF333333),
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: Color(0xFF333333),
      ),
      labelLarge: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF1D2939),
      ),
    ).apply(
      fontSizeFactor: 1.01,
      fontSizeDelta: 2.0,
      fontFamily: 'Inter',
    );

    AppTextStyles.initialize(textTheme);

    return Theme.of(context).copyWith(
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      primaryColor: Color(0xFF228B22),
      listTileTheme: ListTileThemeData().copyWith(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(0xFFCCCCCC), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: Color(0xFF262626),
        ),
        subtitleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: Color(0xFF595959),
        ),
        leadingAndTrailingTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: Color(0xFF595959),
        ),
      ),
      cardTheme: CardThemeData().copyWith(
        color: Colors.white,
        elevation: 0,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData().copyWith(
        backgroundColor: Color(0xFFFCFCFC),
        selectedItemColor: AppColors.forestGreen,
        unselectedItemColor: Color(0xFF595959),
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: AppColors.forestGreen,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Color(0xFFCCCCCC),
        ),
      ),
      colorScheme: ThemeData().colorScheme.copyWith(
        secondary: AppColors.secondaryColor,
        primary: AppColors.forestGreen,
        brightness: Brightness.light,
        surface: Color(0xFF1A1A1A1A),
      ),
      iconTheme: IconThemeData().copyWith(color: Color(0xFF262626)),
      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          color: Color(0xFF1D2939),
        ),
        suffixStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFF262626),
        ),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFF262626),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData().copyWith(
        collapsedTextColor: Color(0xFF262626),
        textColor: AppColors.forestGreen,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        titleTextStyle: Theme.of(context).textTheme.labelLarge,
        contentTextStyle: Theme.of(context).textTheme.bodySmall,
      ),
      canvasColor: Theme.of(context).scaffoldBackgroundColor,
      appBarTheme: AppBarTheme().copyWith(
        color: Theme.of(context).scaffoldBackgroundColor,
        iconTheme: IconThemeData().copyWith(color: Color(0xFF262626)),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 20,
          color: Color(0xFF262626),
        ),
      ),
      tabBarTheme: ThemeData().tabBarTheme.copyWith(
        dividerColor: Colors.grey,
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFF262626),
        ),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFF262626),
        ),
      ),
      textTheme: textTheme,
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    final textTheme = Theme.of(context).textTheme.copyWith(
      bodyMedium: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 14,
        color: Color(0xFFD0D5DD),
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        color: Color(0xFFD0D5DD),
      ),
      bodyLarge: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 20,
        color: Color(0xFFFAFAFA),
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 24,
        color: Color(0xFFFAFAFA),
      ),
      headlineMedium: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 30,
        color: Color(0xFFFAFAFA),
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 16,
        color: Color(0xFFFCFCFC),
      ),
      labelLarge: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFFFCFCFC),
      ),
    ).apply(
      fontSizeFactor: 1.01,
      fontSizeDelta: 2.0,
      fontFamily: 'Inter',
    );

    AppTextStyles.initialize(textTheme);

    return Theme.of(context).copyWith(
      brightness: Brightness.dark,
      primaryColor: Color(0xFF228B22),

      scaffoldBackgroundColor: Color(0xFF0D0D0D),
      bottomSheetTheme: BottomSheetThemeData().copyWith(
        backgroundColor: Color(0xFF262626),
      ),
      cardTheme: CardThemeData().copyWith(
        color: Color(0xFF333333),
      ),
      inputDecorationTheme: InputDecorationTheme(
        suffixStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFFFCFCFC),
        ),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFFFCFCFC),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
      listTileTheme: ListTileThemeData().copyWith(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(0xFF333333), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: Color(0xFFFFCFCFC),
        ),
        subtitleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: Color(0xFFCCCCCC),
        ),
        leadingAndTrailingTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 10,
          color: Color(0xFFCCCCCC),
        ),
      ),
      appBarTheme: AppBarTheme().copyWith(
        iconTheme: IconThemeData().copyWith(color: Color(0xFF262626)),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 20,
          color: Color(0xFFFAFAFA),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData().copyWith(
        backgroundColor: Color(0xFF262626),
        selectedItemColor: AppColors.forestGreen,
        unselectedItemColor: Color(0xFFFAFAFA),
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: AppColors.forestGreen,
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Color(0xFFCCCCCC),
        ),
      ),
      colorScheme: ThemeData().colorScheme.copyWith(
        secondary: AppColors.secondaryColor,
        primary: AppColors.forestGreen,
        brightness: Brightness.dark,
        surface: Colors.black,
      ),
      iconTheme: IconThemeData().copyWith(color: Color(0xFFCCCCCC)),
      tabBarTheme: ThemeData().tabBarTheme.copyWith(
        dividerColor: Color(0xFF262626),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFFCCCCCC),
        ),
        labelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
          color: Color(0xFFFCFCFC),
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData().copyWith(
        collapsedTextColor: Color(0xFFFCFCFC),
        textColor: AppColors.forestGreen,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Color(0xFF000202),
        titleTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: Color(0xFFFCFCFC)),
        contentTextStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Color(0xFFFCFCFC)),
      ),
      canvasColor: Theme.of(context).scaffoldBackgroundColor,
      textTheme: textTheme,
    );
  }
}