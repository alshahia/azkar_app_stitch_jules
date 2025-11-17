import 'package:azkar_app/main.dart';
import 'package:azkar_app/providers/favorites_provider.dart';
import 'package:azkar_app/providers/settings_provider.dart';
import 'package:azkar_app/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ],
        child: const AzkarApp(),
      ),
    );

    // Verify that the welcome screen is shown.
    expect(find.text('Welcome to Azkar App'), findsOneWidget);
    expect(find.text('Begin Your Journey'), findsOneWidget);
  });
}
