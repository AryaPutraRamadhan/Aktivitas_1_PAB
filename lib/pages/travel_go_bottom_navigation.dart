import 'package:flutter/material.dart';
import 'travel_go_destination.dart';
import 'travel_go_home.dart';
import 'travel_go_profile.dart';

class TravelGoBottomNavigation extends StatefulWidget {
  const TravelGoBottomNavigation({super.key});

  @override
  State<TravelGoBottomNavigation> createState() =>
      _TravelGoBottomNavigationState();
}

class _TravelGoBottomNavigationState extends State<TravelGoBottomNavigation> {
  int _selectedIndex = 0;

  static const List<Widget> _pageTitles = [
    Text(
      'TravelGo',
      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    ),
    Text(
      'Destination',
      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    ),
    Text(
      'Profile',
      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    ),
  ];

  static const List<Widget> _pages = [
    TravelGoHome(),
    TravelGoDestination(),
    TravelGoProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: _pageTitles[_selectedIndex],
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: 'Destination',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
