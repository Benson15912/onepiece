import 'package:flutter/material.dart';
import 'package:onepiece/ui/screens/browse_screen.dart';
import 'package:onepiece/ui/screens/collection_screen.dart';
import 'package:onepiece/ui/screens/deck_list_screen.dart';

// Palette from design.md
const _background = Color(0xFF0D0F14);
const _surface = Color(0xFF1A1D26);
const _surfaceElevated = Color(0xFF22263A);
const _primary = Color(0xFFC0392B);
const _secondary = Color(0xFFD4A017);
const _onSurface = Color(0xFFE8E8EE);
const _muted = Color(0xFF8A8A9A);
const _outline = Color(0xFF2E3248);

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int _currentIndex = 0;

  static const _screens = [
    BrowseScreen(),
    CollectionScreen(),
    DeckListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: _primary,
      onPrimary: _onSurface,
      secondary: _secondary,
      onSecondary: _background,
      error: Color(0xFFCF6679),
      onError: _background,
      surface: _surface,
      onSurface: _onSurface,
      surfaceContainerHighest: _surfaceElevated,
      outline: _outline,
      outlineVariant: _outline,
      onSurfaceVariant: _muted,
    );

    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _background,
      appBarTheme: const AppBarTheme(
        backgroundColor: _surface,
        foregroundColor: _onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: _onSurface,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _surface,
        indicatorColor: _primary.withOpacity(0.2),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: _primary);
          }
          return const IconThemeData(color: _muted);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
                color: _primary, fontSize: 12, fontWeight: FontWeight.w600);
          }
          return const TextStyle(color: _muted, fontSize: 12);
        }),
      ),
      cardTheme: const CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          side: BorderSide(color: _outline),
        ),
      ),
      dividerTheme: const DividerThemeData(color: _outline, space: 1),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: _surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: _outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: _outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: _primary, width: 1.5),
        ),
        labelStyle: TextStyle(color: _muted),
        hintStyle: TextStyle(color: _muted),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(_surfaceElevated),
          side: WidgetStatePropertyAll(BorderSide(color: _outline)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: _primary,
        foregroundColor: _onSurface,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return _muted;
            return _onSurface;
          }),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
            color: _onSurface, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        headlineMedium: TextStyle(
            color: _onSurface, fontWeight: FontWeight.bold, letterSpacing: 0.5),
        headlineSmall: TextStyle(
            color: _onSurface, fontWeight: FontWeight.bold, letterSpacing: 0.3),
        titleLarge: TextStyle(color: _onSurface, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(color: _onSurface, fontWeight: FontWeight.w600),
        titleSmall: TextStyle(color: _onSurface, fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(color: _onSurface),
        bodyMedium: TextStyle(color: _onSurface, height: 1.5),
        bodySmall: TextStyle(color: _muted),
        labelLarge: TextStyle(
            color: _onSurface, fontWeight: FontWeight.w600, letterSpacing: 0.5),
        labelMedium: TextStyle(
            color: _muted, fontWeight: FontWeight.w600, letterSpacing: 0.4),
        labelSmall: TextStyle(color: _muted, letterSpacing: 0.4),
      ),
    );

    return MaterialApp(
      title: 'OP-TCG',
      theme: theme,
      home: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.search), label: 'Browse'),
            NavigationDestination(
                icon: Icon(Icons.style), label: 'Collection'),
            NavigationDestination(icon: Icon(Icons.layers), label: 'Decks'),
          ],
        ),
      ),
    );
  }
}
