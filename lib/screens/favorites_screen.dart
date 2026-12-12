import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';

import '../models/city_weather.dart';
import '../models/weather_settings.dart';
import '../widgets/city_card.dart';
import 'map_screen.dart';

enum CityOrder { saved, alphabetical, warmest, coldest }

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    super.key,
    required this.onAdd,
    required this.onEdit,
    this.onMap,
    required this.cities,
    required this.selected,
    required this.settings,
    required this.onSelect,
  });

  final List<CityWeather> cities;
  final CityWeather selected;
  final VoidCallback onAdd;
  final VoidCallback? onMap;
  final ValueChanged<CityWeather> onEdit;
  final WeatherSettings settings;
  final ValueChanged<CityWeather> onSelect;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final search = TextEditingController();

  CityOrder order = CityOrder.saved;

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  List<CityWeather> get results {
    final query = search.text.trim().toLowerCase();

    final cities = widget.cities.where((city) {
      return city.name.toLowerCase().contains(query) ||
          city.region.toLowerCase().contains(query);
    }).toList();

    switch (order) {
      case CityOrder.saved:
        break;

      case CityOrder.alphabetical:
        cities.sort((a, b) => a.name.compareTo(b.name));

      case CityOrder.warmest:
        cities.sort(
          (a, b) => b.temperature.compareTo(a.temperature),
        );

      case CityOrder.coldest:
        cities.sort(
          (a, b) => a.temperature.compareTo(b.temperature),
        );
    }

    return cities;
  }

  void clearFilter() => setState(search.clear);

  void openCity(CityWeather city) {
    FocusScope.of(context).unfocus();
    clearFilter();
    widget.onSelect(city);
  }

  Future<void> openMap() async {
    FocusScope.of(context).unfocus();

    final city = await Navigator.push<CityWeather>(
      context,

      MaterialPageRoute(
        builder: (_) => MapScreen(
          cities: widget.cities,
          selected: widget.selected,
          settings: widget.settings,
        ),
      ),
    );

    if (mounted && city != null) {
      openCity(city);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = results;

    const muted = TextStyle(
      color: Colors.white70,
      fontSize: 13,
    );

    const gold = Color(0xFFFFD298);

    return SingleChildScrollView(
      keyboardDismissBehavior:
          ScrollViewKeyboardDismissBehavior.onDrag,

      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(
                Icons.blur_on,
                color: Colors.white,
                size: 20,
              ),

              const SizedBox(width: 7),

              const Text(
                'AER',
                style: TextStyle(
                  color: Colors.white,
                  letterSpacing: 1.4,
                ),
              ),

              const Spacer(),

              IconButton(
                tooltip: 'Add city',

                icon: const Icon(
                  Icons.add_circle_outline,
                  color: gold,
                ),

                onPressed: () {
                  FocusScope.of(context).unfocus();
                  clearFilter();
                  widget.onAdd();
                },
              ),

              IconButton(
                tooltip: 'Weather map',
                icon: const Icon(Icons.map_outlined),
                color: Colors.white,
                disabledColor: Colors.white30,

                onPressed: widget.cities.isEmpty
                    ? null
                    : (widget.onMap ?? openMap),
              ),

              PopupMenuButton<CityOrder>(
                tooltip: 'Sort cities',
                initialValue: order,

                onSelected: (value) {
                  setState(() => order = value);
                },

                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: CityOrder.saved,
                    child: Text('Saved order'),
                  ),

                  PopupMenuItem(
                    value: CityOrder.alphabetical,
                    child: Text('City name'),
                  ),

                  PopupMenuItem(
                    value: CityOrder.warmest,
                    child: Text('Warmest first'),
                  ),

                  PopupMenuItem(
                    value: CityOrder.coldest,
                    child: Text('Coldest first'),
                  ),
                ],

                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white10,

                  child: Icon(
                    CupertinoIcons.arrow_up_arrow_down,
                    size: 18,

                    color: order == CityOrder.saved
                        ? Colors.white
                        : gold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const Text(
            'YOUR PLACES, AT A GLANCE',

            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),

          const Text(
            'Locations',

            style: TextStyle(
              fontFamily: 'Georgia',
              color: Colors.white,
              fontSize: 38,
            ),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: search,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
            ),

            cursorColor: gold,

            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white10,
              hintText: 'Filter saved cities',

              hintStyle: const TextStyle(
                color: Colors.white70,
              ),

              prefixIcon: const Icon(
                CupertinoIcons.search,
                color: Colors.white70,
                size: 19,
              ),

              suffixIcon: search.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: clearFilter,
                      tooltip: 'Clear filter',

                      icon: const Icon(
                        CupertinoIcons.xmark_circle_fill,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: gold),
              ),
            ),

            textInputAction: TextInputAction.search,

            onChanged: (_) => setState(() {}),

            onSubmitted: (_) {
              final matching = results;

              if (matching.length == 1) {
                openCity(matching.first);
              }
            },
          ),

          const SizedBox(height: 18),

          if (widget.cities.isEmpty)
            Center(
              child: TextButton.icon(
                onPressed: widget.onAdd,

                icon: const Icon(
                  Icons.add,
                  color: gold,
                ),

                label: const Text(
                  'Add your first city',
                  style: TextStyle(color: gold),
                ),
              ),
            )

          else if (visible.isEmpty)
            Center(
              child: Column(
                children: [
                  const SizedBox(height: 22),

                  const Icon(
                    CupertinoIcons.search,
                    color: Colors.white70,
                    size: 30,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'No matching cities',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  TextButton(
                    onPressed: clearFilter,

                    child: const Text(
                      'Show all cities',
                      style: TextStyle(color: gold),
                    ),
                  ),
                ],
              ),
            )

          else ...[
            for (final city in visible)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: [
                    CityCard(
                      key: ValueKey(city.id),
                      city: city,
                      settings: widget.settings,
                      selected: city.id == widget.selected.id,
                      onTap: () => openCity(city),
                    ),

                    TextButton.icon(
                      key: ValueKey('edit-${city.id}'),

                      style: TextButton.styleFrom(
                        foregroundColor: gold,
                        visualDensity: VisualDensity.compact,
                      ),

                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        clearFilter();
                        widget.onEdit(city);
                      },

                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 16,
                      ),

                      label: const Text('Edit'),
                    ),
                  ],
                ),
              ),

            Wrap(
              spacing: 8,
              runSpacing: 5,
              alignment: WrapAlignment.spaceBetween,

              children: [
                Text(
                  visible.length == 1
                      ? '1 city'
                      : '${visible.length} cities',
                  style: muted,
                ),

                Text(
                  '·   Demo data   ·   ${widget.settings.fahrenheit ? "°F" : "°C"}',
                  style: muted,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}