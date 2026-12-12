import 'package:flutter/material.dart';

import '../models/city_book.dart';
import '../models/city_catalog.dart';
import '../models/weather_settings.dart';
import '../widgets/sky_icon.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.book,
    required this.settings,
  });

  final CityBook book;
  final WeatherSettings settings;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final matches = catalog.where((city) {
      return searchKey('${city.name} ${city.region}')
          .contains(searchKey(query));
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xff19394f),

      appBar: AppBar(
        title: const Text('Find a city'),
        backgroundColor: const Color(0xff19394f),
        foregroundColor: Colors.white,
      ),

      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: 480,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  TextField(
                    autofocus: true,
                    onChanged: (s) => setState(() => query = s),
                    style: const TextStyle(color: Colors.white),
                    cursorColor: Colors.amber,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white10,
                      hintText: 'Search by city or country',
                      hintStyle: const TextStyle(
                        color: Colors.white70,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  Expanded(
                    child: matches.isEmpty
                        ? const Text(
                            'No match in the local catalog',
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          )
                        : ListView.separated(
                            itemCount: matches.length,
                            separatorBuilder: (_, _) =>
                                const Divider(color: Colors.white12),

                            itemBuilder: (context, index) {
                              final city = matches[index];
                              final saved =
                                  widget.book.contains(city.id);

                              return ListTile(
                                contentPadding: EdgeInsets.zero,

                                leading: Icon(
                                  skyIcon(city.sky),
                                  color: Colors.white,
                                ),

                                title: Text(
                                  city.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),

                                subtitle: Text(
                                  city.region,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),

                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      widget.settings.temperature(
                                        city.temperature,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Icon(
                                      saved
                                          ? Icons.check_circle
                                          : Icons.add_circle_outline,
                                      color: const Color(0xffffd298),
                                    ),
                                  ],
                                ),

                                enabled: !saved,

                                onTap: saved
                                    ? null
                                    : () => Navigator.pop(
                                          context,
                                          city,
                                        ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}