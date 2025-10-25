// ignore: unused_import
import 'package:baes_hub_mk_1/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  //Initiate the hive
  await Hive.initFlutter();
  // Open Box
  // ignore: unused_local_variable
  var box = await Hive.openBox('myBox');
  runApp(const BAESHub());
}

class BAESHub extends StatelessWidget {
  const BAESHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Welcome(),
      theme: ThemeData(canvasColor: Color.fromRGBO(39, 0, 96, 1)),
    );
  }
}
