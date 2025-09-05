import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test/providers/theme_provider.dart';
import 'package:test/providers/language_provider.dart';
import 'package:test/l10n/app_localizations.dart';
import 'package:test/widgets/theme_language_switcher.dart';

void main() {
  runApp(TestApp());
}

class TestApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: Consumer2<ThemeProvider, LanguageProvider>(
        builder: (context, themeProvider, languageProvider, child) {
          return MaterialApp(
            title: 'Theme & Language Test',
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            locale: languageProvider.currentLocale,
            localizationsDelegates: [
              AppLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: TestHomePage(),
          );
        },
      ),
    );
  }
}

class TestHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Theme & Language Test'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Current Theme: ${Provider.of<ThemeProvider>(context).isDarkMode ? "Dark" : "Light"}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 10),
            Text(
              'Current Language: ${Provider.of<LanguageProvider>(context).isFrench ? "Français" : "English"}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 30),
            Text(
              AppLocalizations.of(context)?.welcome ?? 'Welcome',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 20),
            Text(
              AppLocalizations.of(context)?.login ?? 'Login',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: 30),
            Expanded(
              child: ThemeLanguageSwitcher(),
            ),
          ],
        ),
      ),
    );
  }
}
