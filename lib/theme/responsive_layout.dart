import 'package:flutter/material.dart';

class ResponsiveBreakpoints {
  static bool isSmallPhone(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 375;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 600;

  static bool isTabletOrDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600;
}

/// Pembungkus responsif global agar tampilan rapi di HP kecil, Tablet, maupun Web/Desktop
class ResponsiveAppWrapper extends StatelessWidget {
  final Widget child;

  const ResponsiveAppWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    // 1. Batasi skala font sistem agar tidak merusak layout di layar kecil
    final clampedTextScaler = mediaQuery.textScaler.clamp(
      minScaleFactor: 0.88,
      maxScaleFactor: screenWidth < 375 ? 0.95 : 1.08,
    );

    // 2. Untuk Tablet / Desktop (>= 600px), pusatkan tampilan mobile dengan lebar maksimal 540px
    final isWideScreen = screenWidth >= 600;

    return MediaQuery(
      data: mediaQuery.copyWith(textScaler: clampedTextScaler),
      child: isWideScreen
          ? ColoredBox(
              color: const Color(0xFFE5E7EB), // Latar luar lembut di layar lebar
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 540),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRect(child: child),
                  ),
                ),
              ),
            )
          : child,
    );
  }
}