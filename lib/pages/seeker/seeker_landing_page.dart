import 'package:flutter/material.dart';
import 'package:test/Components/seeker_components/seeker_carosel_component.dart';
import 'package:test/pages/seeker/seeker_home_page.dart';

import '../../user_profle.dart';

class LandingPage extends StatefulWidget {
  LandingPage({super.key, required this.token});
  final String token;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(fontSize: 30, fontWeight: FontWeight.bold);

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Move the _widgetOptions definition inside the build method to access widget.token
    final List<Widget> _widgetOptions = <Widget>[
      seekerHomePage(token: widget.token),
      UserDetailsPage(token: widget.token,)
    ];

    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items:  <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.manage_accounts),
            label: 'User',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Color(0xff3b76f6),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}
