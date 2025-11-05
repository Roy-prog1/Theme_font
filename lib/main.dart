import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Custom colors (example)
class AppColors {
  static const MaterialColor greenSwatch = MaterialColor(
    0xFF2E7D32, // primary value
    <int, Color>{
      50: Color(0xFFE8F5E9),
      100: Color(0xFFC8E6C9),
      200: Color(0xFFA5D6A7),
      300: Color(0xFF81C784),
      400: Color(0xFF66BB6A),
      500: Color(0xFF4CAF50),
      600: Color(0xFF43A047),
      700: Color(0xFF388E3C),
      800: Color(0xFF2E7D32),
      900: Color(0xFF1B5E20),
    },
  );

  static const Color scaffoldBg = Color(0xFFF6FFF6); // soft background
  static const Color accent = Color(0xFF00BFA5);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tema & Font Demo',
      debugShowCheckedModeBanner: false,

      // Global theme
      theme: ThemeData(
        // Primary swatch using custom swatch
        primarySwatch: AppColors.greenSwatch,

        // Background scaffold color
        scaffoldBackgroundColor: AppColors.scaffoldBg,

        // Default font family (fallback ke Oswald/GridVibes jika di-set pada TextStyle)
        fontFamily: 'Oswald',

        // Text theme (typography)
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontFamily: 'GridVibes',
            fontSize: 36.0,
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            fontFamily: 'Oswald',
            fontSize: 22.0,
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(fontSize: 16.0, height: 1.4),
          bodyMedium: TextStyle(fontSize: 14.0),
        ),

        // AppBar theme
        appBarTheme: const AppBarTheme(
          elevation: 2,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontFamily: 'Oswald',
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),

        // ElevatedButton style (consistency)
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(fontFamily: 'Oswald', fontSize: 16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 3,
          ),
        ),

        // Icon theme
        iconTheme: const IconThemeData(size: 22),

        // Color scheme (pulls from primarySwatch)
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: AppColors.greenSwatch,
        ).copyWith(secondary: AppColors.accent),
      ),

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Theme Demo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // big title using GridVibes (declared in textTheme.displayLarge)
              Text(
                'Welcome to Flutter',
                style: theme.textTheme.displayLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // subtitle using Oswald
              Text(
                'This is a custom font example',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // body text
              Text(
                'Showcasing how to set up global themes and custom fonts in a Flutter application for a consistent look and feel across the app.',
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Elevated button uses global ElevatedButtonTheme
              ElevatedButton(
                onPressed: () {
                  // aksi
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Clicked!')));
                },
                child: const Text('Click Me'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
