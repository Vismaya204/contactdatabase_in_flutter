import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:studentdatabase_in_flutter/homescreen.dart';
import 'package:studentdatabase_in_flutter/model.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // ✅ Required for Hive setup
  Hive.registerAdapter(ContactAdapter()); // ✅ Register your model adapter
  await Hive.openBox<Contact>('contacts'); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home:Home() ,debugShowCheckedModeBanner: false,
      
    );
  }
}
