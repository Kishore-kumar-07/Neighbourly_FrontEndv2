import 'package:flutter/material.dart';
import 'package:test/pages/provider/provider_home_page.dart';
import 'package:test/pages/seeker/seeker_home_page.dart';
import 'package:test/provider_management/service_pp.dart';
import 'package:test/user_profle.dart';
import 'package:provider/provider.dart';

class providerLandingPage extends StatefulWidget {
  providerLandingPage({super.key, required this.token});
  final String token;

  @override
  State<providerLandingPage> createState() => _providerLandingPageState();
}

class _providerLandingPageState extends State<providerLandingPage> {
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
      providerHomePage(token: widget.token, dropdownvalue: 'accept', items: ["accept" , "decline"], endPoint: 'pending',),
      providerHomePage(token: widget.token, dropdownvalue: 'pending', items: ["completed","pending"], endPoint: 'accept',),
      providerHomePage(token: widget.token, dropdownvalue: 'completed', items: ["completed"], endPoint: 'completed',),
      UserDetailsPage(token: widget.token)

    ];

    return Consumer<provider>(
      builder:(ctx,val,child){
        val.setToken(widget.token);
        return Scaffold(
          body: _widgetOptions.elementAt(_selectedIndex),
          bottomNavigationBar: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list),
                label: 'Accepted',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.done),
                label: 'Completed',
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
      },
    );
  }
}
