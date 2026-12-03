import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'theme/app_colors.dart';
import 'theme/responsive_layout.dart';
import 'screens/main_shell_screen.dart';

void main() {
  runApp(const GaliTravelApp());
}

class GaliTravelApp extends StatelessWidget {
  const GaliTravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTextTheme = GoogleFonts.poppinsTextTheme();

    return MaterialApp(
      title: 'GaliTravel',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        if (child == null) return const SizedBox.shrink();

        return ResponsiveAppWrapper(child: child);
      },
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.pageBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGold,
          primary: AppColors.primaryGold,
          surface: AppColors.cardWhite,
        ),
        textTheme: baseTextTheme.copyWith(
          bodyMedium: baseTextTheme.bodyMedium?.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.cardWhite,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      home: const MainShellScreen(),
    );
  }
}
