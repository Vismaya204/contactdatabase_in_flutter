import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:studentdatabase_in_flutter/model.dart';

class Update extends StatefulWidget {
  final int index;

  const Update({super.key, required this.index});

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  final contactbox = Hive.box<Contact>("contacts");

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    final contact = contactbox.getAt(widget.index);
    nameController = TextEditingController(text: contact?.name ?? '');
    phoneController = TextEditingController(
      text: contact?.phoneno.toString() ?? '',
    );
    emailController = TextEditingController(text: contact?.email ?? '');
  }

  void updateContact() {
    final updatedContact = Contact(
      name: nameController.text.trim(),
      phoneno: int.parse(phoneController.text.trim()),
      email: emailController.text.trim(),
    );
    contactbox.putAt(widget.index, updatedContact);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Contact updated")));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreenAccent,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 32, 7, 113),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Update Contact",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(height: 50,width: 200,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 32, 7, 113),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: updateContact,
                child: Text(
                  "Update",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
