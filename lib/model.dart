import 'package:hive/hive.dart';
  part 'model.g.dart';
@HiveType(typeId:0)
class Contact extends HiveObject{
  @HiveField(0)
  String name;
  @HiveField(1)
  int phoneno;
  @HiveField(2)
  String email;
  Contact({required this.name,required this.phoneno,required this.email});}