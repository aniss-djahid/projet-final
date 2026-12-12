import 'package:flutter/material.dart';

import '../models/city_catalog.dart';
import '../models/city_weather.dart';

Future<String?> editFavorite(
  BuildContext context,
  CityWeather city,
) async {
  final form = GlobalKey<FormState>();

  final original = catalog.firstWhere(
    (entry) => entry.id == city.id,
  ).name;

  String label = city.name;

  return showDialog<String>(
    context: context,

    builder: (dialog) => AlertDialog(
      title: Text(original),
      scrollable: true,

      content: Form(
        key: form,

        child: TextFormField(
          autofocus: true,
          initialValue: label,
          maxLength: 32,

          decoration: const InputDecoration(
            labelText: 'Display name',
          ),

          validator: (text) {
            return (text ?? '').trim().isEmpty
                ? 'Enter a name'
                : null;
          },

          onChanged: (s) => label = s.trim(),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialog),
          child: const Text('Cancel'),
        ),

        TextButton(
          onPressed: () async {
            final confirmed = await showDialog<bool>(
              context: dialog,

              builder: (prompt) => AlertDialog(
                title: const Text(
                  'Remove this favorite?',
                ),

                content: Text(
                  'Remove $original? Its alerts will also be deleted.',
                ),

                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(prompt, false),
                    child: const Text('Cancel'),
                  ),

                  FilledButton(
                    onPressed: () => Navigator.pop(prompt, true),
                    child: const Text('Remove'),
                  ),
                ],
              ),
            );

            if (confirmed == true && dialog.mounted) {
              Navigator.pop(dialog, '');
            }
          },

          child: const Text(
            'Remove',
            style: TextStyle(color: Colors.red),
          ),
        ),

        FilledButton(
          onPressed: () {
            if (form.currentState!.validate()) {
              Navigator.pop(dialog, label);
            }
          },

          child: const Text('Save'),
        ),
      ],
    ),
  );
}