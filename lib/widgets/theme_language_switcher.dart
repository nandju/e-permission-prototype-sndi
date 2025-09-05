import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:test/providers/theme_provider.dart';
import 'package:test/providers/language_provider.dart';
import 'package:test/l10n/app_localizations.dart';

class ThemeLanguageSwitcher extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LanguageProvider>(
      builder: (context, themeProvider, languageProvider, child) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)?.settings ?? 'Settings',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.headlineSmall?.color,
                ),
              ),
              SizedBox(height: 20),
              
              // Theme Switcher
              _buildSettingItem(
                context,
                icon: themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                title: AppLocalizations.of(context)?.theme ?? 'Theme',
                subtitle: themeProvider.isDarkMode 
                  ? (AppLocalizations.of(context)?.darkMode ?? 'Dark Mode')
                  : (AppLocalizations.of(context)?.lightMode ?? 'Light Mode'),
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) => themeProvider.toggleTheme(),
                  activeColor: d_green,
                ),
              ),
              
              SizedBox(height: 15),
              
              // Language Switcher
              _buildSettingItem(
                context,
                icon: Icons.language,
                title: AppLocalizations.of(context)?.language ?? 'Language',
                subtitle: languageProvider.isFrench ? 'Français' : 'English',
                trailing: PopupMenuButton<String>(
                  onSelected: (String languageCode) {
                    languageProvider.changeLanguage(languageCode);
                  },
                  itemBuilder: (BuildContext context) {
                    return languageProvider.supportedLanguages.map((language) {
                      return PopupMenuItem<String>(
                        value: language['code'],
                        child: Row(
                          children: [
                            Text(
                              language['flag']!,
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: 10),
                            Text(
                              language['name']!,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: d_green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          languageProvider.isFrench ? '🇫🇷' : '🇺🇸',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.arrow_drop_down,
                          color: d_green,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSettingItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
  }) {
    return Row(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: d_green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: d_green,
            size: 22,
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.titleMedium?.color,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
            ],
          ),
        ),
        trailing,
      ],
    );
  }
}
