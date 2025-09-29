import 'package:flutter/material.dart';
import 'package:studentdatabase_in_flutter/addcontact.dart';
import 'package:studentdatabase_in_flutter/contacts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index=0;
  List<Widget>Screen=[
   Addcontact(), Contacts(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(currentIndex: index,onTap: (value) {
        setState(() {
          index=value;
        });
      },selectedItemColor: const Color.fromARGB(255, 32, 7, 113),unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person_add_alt_sharp),label: "Add Contacts",),
          BottomNavigationBarItem(icon: Icon(Icons.people),label: "Contacts",),
        ],
      ),body: Screen[index],
    );
  }
}
