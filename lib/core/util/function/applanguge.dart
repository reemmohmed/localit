
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localit/l10n/app_localizations.dart';
import 'package:localit/l10n/cubit/Trance/locale_cubit.dart';

Future<dynamic> applanguge(BuildContext context, AppLocalizations tr) {
  return showDialog(
    context: context,
    builder: (context) {
      final languages = {
        'en': {'name': 'English', 'icon': Icons.language},
        'ar': {'name': 'العربية', 'icon': Icons.flag},
        'fr': {'name': 'Français', 'icon': Icons.translate},
        'de': {'name': 'Deutsch', 'icon': Icons.public},
        'es': {'name': 'Español', 'icon': Icons.g_translate},
        'hi': {'name': 'हिन्दी', 'icon': Icons.text_fields},
      };

      final currentLang = context.read<LocaleCubit>().state.languageCode;

      return Dialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 40,
          vertical: 80,
        ), // المساحة تبقى متوسطة
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                tr.shoselanguge, // النص من الترجمة
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(height: 1, color: Colors.blueGrey.shade100),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: languages.entries.map((entry) {
                  final code = entry.key;
                  final data = entry.value;
                  return ListTile(
                    leading: Icon(
                      data['icon'] as IconData,
                      color: Colors.blueGrey,
                    ),
                    title: Text(data['name'] as String),
                    trailing: currentLang == code
                        ? const Icon(Icons.check, color: Colors.blue)
                        : null,
                    onTap: () {
                      context.read<LocaleCubit>().changeLocale(code);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      );
    },
  );
}
