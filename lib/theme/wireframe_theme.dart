import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Colores y estilo tipo mockup Balsamiq (wireframe dibujado).
abstract final class WireframeColors {
  static const Color canvas = Color(0xFFD6D5D2);
  static const Color paper = Color(0xFFFAFAF8);
  static const Color ink = Color(0xFF2B2B2B);
  static const Color inkMuted = Color(0xFF5C5C5C);
  static const Color sketchGray = Color(0xFFCFCFCD);
  static const Color buttonFill = Color(0xFFE4E3E0);
}

ThemeData buildWireframeTheme() {
  final baseText = GoogleFonts.patrickHandTextTheme();
  final colorScheme = ColorScheme.light(
    surface: WireframeColors.paper,
    onSurface: WireframeColors.ink,
    primary: WireframeColors.ink,
    onPrimary: WireframeColors.paper,
    secondary: WireframeColors.inkMuted,
    onSecondary: WireframeColors.paper,
  );

  final sketchBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(6),
    borderSide: const BorderSide(color: WireframeColors.ink, width: 2),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: WireframeColors.canvas,
    canvasColor: WireframeColors.canvas,
    splashColor: Colors.black12,
    highlightColor: Colors.transparent,
    textTheme: baseText.copyWith(
      titleLarge: baseText.titleLarge?.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        color: WireframeColors.ink,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontSize: 20,
        color: WireframeColors.ink,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        fontSize: 20,
        color: WireframeColors.ink,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        fontSize: 18,
        color: WireframeColors.ink,
      ),
      labelLarge: baseText.labelLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: WireframeColors.inkMuted,
      ),
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: WireframeColors.sketchGray,
      foregroundColor: WireframeColors.ink,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.patrickHand(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: WireframeColors.ink,
      ),
    ),
    cardTheme: CardThemeData(
      color: WireframeColors.paper,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: WireframeColors.ink, width: 2),
      ),
      margin: EdgeInsets.zero,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: WireframeColors.paper,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      labelStyle: GoogleFonts.patrickHand(
        fontSize: 18,
        color: WireframeColors.inkMuted,
      ),
      floatingLabelStyle: GoogleFonts.patrickHand(
        fontSize: 18,
        color: WireframeColors.ink,
        fontWeight: FontWeight.w600,
      ),
      border: sketchBorder,
      enabledBorder: sketchBorder,
      focusedBorder: sketchBorder,
      errorBorder: sketchBorder.copyWith(
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        elevation: 0,
        backgroundColor: WireframeColors.buttonFill,
        foregroundColor: WireframeColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        side: const BorderSide(color: WireframeColors.ink, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        textStyle: GoogleFonts.patrickHand(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: WireframeColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        side: const BorderSide(color: WireframeColors.ink, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        textStyle: GoogleFonts.patrickHand(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: WireframeColors.ink,
      textColor: WireframeColors.ink,
      titleTextStyle: GoogleFonts.patrickHand(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: WireframeColors.ink,
      ),
      subtitleTextStyle: GoogleFonts.patrickHand(
        fontSize: 17,
        color: WireframeColors.inkMuted,
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: WireframeColors.ink,
      thickness: 2,
      space: 1,
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: WireframeColors.paper,
      contentTextStyle: GoogleFonts.patrickHand(
        fontSize: 18,
        color: WireframeColors.ink,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: const BorderSide(color: WireframeColors.ink, width: 2),
      ),
      behavior: SnackBarBehavior.floating,
    ),
  );
}

/// Línea inferior del encabezado estilo “caja dibujada”.
PreferredSize wireframeAppBarBottom() {
  return PreferredSize(
    preferredSize: const Size.fromHeight(2),
    child: Container(
      height: 2,
      width: double.infinity,
      color: WireframeColors.ink,
    ),
  );
}

/// Caja con borde grueso tipo mockup Balsamiq.
class WireframePanel extends StatelessWidget {
  const WireframePanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: WireframeColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: WireframeColors.ink, width: 2),
      ),
      child: child,
    );
  }
}

/// Fila del menú: panel blanco + borde, al pulsar navega.
class WireframeMenuRow extends StatelessWidget {
  const WireframeMenuRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: WireframeColors.paper,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: WireframeColors.ink, width: 2),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 32, color: WireframeColors.ink),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.patrickHand(
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: WireframeColors.ink,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: GoogleFonts.patrickHand(
                          fontSize: 17,
                          color: WireframeColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: WireframeColors.inkMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
