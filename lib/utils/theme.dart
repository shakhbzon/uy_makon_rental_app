import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
    static const Color primaryColor = Color(0xFF1A237E); // Deep Navy
    static const Color secondaryColor = Color(0xFF004D40); // Emerald
    static const Color accentColor = Color(0xFFFFC107); // Amber/Gold
    static const Color backgroundColor = Color(0xFFF8F9FA);
    static const Color cardColor = Colors.white;
    static const Color textColor = Color(0xFF212121);
    static const Color textSecondaryColor = Color(0xFF757575);

    static ThemeData get lightTheme {
          return ThemeData(
                  useMaterial3: true,
                  colorScheme: ColorScheme.fromSeed(
                            seedColor: primaryColor,
                            primary: primaryColor,
                            secondary: secondaryColor,
                            surface: backgroundColor,
                          ),
                  scaffoldBackgroundColor: backgroundColor,
                  textTheme: GoogleFonts.outfitTextTheme(),
                  cardTheme: CardThemeData(
                            color: cardColor,
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                  appBarTheme: const AppBarTheme(
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            centerTitle: true,
                            titleTextStyle: TextStyle(
                                        color: textColor,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                            iconTheme: IconThemeData(color: textColor),
                          ),
                );
    }
}
