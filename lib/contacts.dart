import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:studentdatabase_in_flutter/model.dart';
import 'package:studentdatabase_in_flutter/updatescreen.dart';
import 'package:url_launcher/url_launcher.dart';

class Contacts extends StatefulWidget {
  const Contacts({super.key});
  @override
  State<Contacts> createState() => _ContactsState();
}

class _ContactsState extends State<Contacts> {
  final contactbox = Hive.box<Contact>("contacts");

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 32, 7, 113),
        title: Text(
          "Contacts",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ), // Optional: Add AppBar
      body: ValueListenableBuilder(
        valueListenable: contactbox.listenable(),
        builder: (context, contactboxvalu, child) {
          if (contactboxvalu.isEmpty) {
            return Center(child: Text("No contact"));
          }
          return ListView.builder(
            itemCount: contactboxvalu.length,
            itemBuilder: (context, index) {
              final contact = contactboxvalu.getAt(index);
              return ListTile(tileColor: Colors.white,
                title: Text(
                  contact!.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                subtitle: Text(contact.phoneno.toString()),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () =>
                          _makePhoneCall(contact.phoneno.toString()),
                      icon: Icon(Icons.call,color: Colors.black,),
                    ),
                    PopupMenuButton<String>(
                      icon: Icon(Icons.more_vert,color:Colors.black,),
                      onSelected: (String value) {
                        if (value == 'Edit') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Update(index: index),
                            ),
                          );
                        }
                        if (value == 'Delete') {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              content: Text(
                                "Do you want to delete this contact?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    contactboxvalu.deleteAt(index);
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text("Deleted contact"),
                                      ),
                                    );
                                  },
                                  child: Text("Yes"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("No"),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(value: 'Edit', child: Text('Edit')),
                        PopupMenuItem(value: 'Delete', child: Text('Delete')),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
