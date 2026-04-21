import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    final List<String> languages = ["Arabic", "English"];
    final List<String> fonts = ["EpundaSlab-VariableFont_wght", "PlaypenSansArabic-VariableFont_wght", "Roboto-Italic-VariableFont_wdth"];

    return Scaffold(
      appBar: AppBar(title: const Text("الإعدادات")),
      body: ListView(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        children: [
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text("الوضع الليلي / النهاري"),
            trailing: Switch(
              value: themeProvider.isDarkMode,
              onChanged: (val) => themeProvider.toggleTheme(val),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("اللغة"),
            trailing: DropdownButton<String>(
              value: themeProvider.appLanguage,
              items: languages
                  .map((lang) => DropdownMenuItem(value: lang, child: Text(lang)))
                  .toList(),
              onChanged: (val) {
                if (val != null) themeProvider.changeLanguage(val);
              },

            ),
          ),
          ListTile(
            leading: const Icon(Icons.font_download),
            title: const Text("نوع الخط"),
            trailing: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 200),
              child: DropdownButton<String>(
                isExpanded: true,
                value: themeProvider.appFont,
                items: fonts
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) themeProvider.changeFont(val);
                },
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("عن التطبيق"),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "Eventify",
                applicationVersion: "1.0.0",
                applicationIcon: const Icon(Icons.event),
                children: const [
                  Text("تطبيق لإدارة الفعاليات وحجز التذاكر."),
                  Text("تم تطويره بواسطة رغد الجوفي."),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
