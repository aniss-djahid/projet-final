import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'home_screen.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() =>
      _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {

  // Index de la page sélectionnée
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF19394F),

      body: IndexedStack(
        index: selectedIndex,

        children: const [

          // Page 0 : Accueil
          HomeScreen(),

          // Page 1 : Paramètres temporaires
          Center(
            child: Text(
              'Temperature · °C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
          ),

          // Page 2 : Favoris temporaires
          Center(
            child: Text(
              'San Francisco · 18°',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: Center(
        heightFactor: 1,

        child: SizedBox(
          width: 480,

          child: BottomNavigationBar(
            currentIndex: selectedIndex,

            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },

            type: BottomNavigationBarType.fixed,

            backgroundColor: const Color(0xFF19394F),

            selectedItemColor: const Color(0xFFFFD298),

            unselectedItemColor: Colors.white70,

            elevation: 0,

            items: const [

              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.cloud_sun),
                label: 'Today',
              ),

              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.gear),
                label: 'Settings',
              ),

              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.placemark),
                label: 'Locations',
              ),
            ],
          ),
        ),
      ),
    );
  }
}