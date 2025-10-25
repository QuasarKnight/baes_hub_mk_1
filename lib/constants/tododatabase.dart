import 'package:hive_flutter/hive_flutter.dart';

class Tododatabase {
  List theList = [];
  //reference the hive box
  final _myBox = Hive.box('myBox');

  //run this method for first time ever opening this app
  void createInitialData() {
    theList = [
      ['Task 1', false],
      ['Task 2', false],
    ];
  }

  //Load the data from database
  void loadData() {
    theList = _myBox.get('TODO');
  }

  //Update the database
  void updateDataBase() {
    _myBox.put('TODO', theList);
  }
}
