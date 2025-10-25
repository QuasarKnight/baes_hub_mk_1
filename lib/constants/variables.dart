import 'package:baes_hub_mk_1/models/course_model.dart';
import 'package:flutter/material.dart';

List<String> welcomeImages = [
  'https://drive.google.com/uc?export=view&id=1scQMuEDWEFlLx55fGNyu6gqY0DVAjrVX',
  'https://drive.google.com/uc?export=view&id=1ntyjme-DBIGZaJWfVJzvZTwMfuZPGEEP',
  'https://drive.google.com/uc?export=view&id=1FjPUMFGVTpa31o4zndmzWyF-pBs7BcOS',
];

List<String> registerDetails = [
  'Name',
  'Matric. No.',
  'Email',
  'Phone No.',
  'Password',
  'Confirm Password',
];

Widget loginTextBox(String title, TextEditingController theController) {
  final borders = OutlineInputBorder(
    borderSide: BorderSide(
      color: Color.fromRGBO(249, 195, 113, 1),
      width: 1,
      strokeAlign: BorderSide.strokeAlignOutside,
    ),
    borderRadius: BorderRadius.circular(6),
  );
  return TextField(
    controller: theController,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      hintText: title,
      hintStyle: TextStyle(color: const Color.fromARGB(227, 255, 255, 255)),
      enabledBorder: borders,
      focusedBorder: borders,
    ),
  );
}

Widget passwordTextBox(String title, TextEditingController theController) {
  final borders = OutlineInputBorder(
    borderSide: BorderSide(
      color: Color.fromRGBO(249, 195, 113, 1),
      width: 1,
      strokeAlign: BorderSide.strokeAlignOutside,
    ),
    borderRadius: BorderRadius.circular(6),
  );
  return TextField(
    controller: theController,
    style: TextStyle(color: Colors.white),
    decoration: InputDecoration(
      hintText: title,
      hintStyle: TextStyle(color: const Color.fromARGB(227, 255, 255, 255)),
      enabledBorder: borders,
      focusedBorder: borders,
    ),
  );
}

class Courses {
  String courseName;
  String courseTitle;
  String courseImg;

  Courses({
    required this.courseName,
    required this.courseTitle,
    required this.courseImg,
  });
}

List<Courses> courseList = [
  Courses(
    courseName: 'Engineering Maths',
    courseTitle: 'EEE 301',
    courseImg: 'https://thumbs.dreamstime.com/z/mathematics-221378.jpg?ct=jpeg',
  ),
  Courses(
    courseName: 'Mechanics of Machines',
    courseTitle: 'MCE 303',
    courseImg:
        'https://thumbs.dreamstime.com/b/industrial-gears-arrangement-4014702.jpg?w=992',
  ),
  Courses(
    courseName: 'Electronic Engineering',
    courseTitle: 'EEE 360',
    courseImg:
        'https://thumbs.dreamstime.com/b/electrician-tools-electrical-equipment-wiring-diagram-electrician-tools-electrical-equipment-wiring-diagram-205201199.jpg?w=992',
  ),
  Courses(
    courseName: 'Engineer In Society',
    courseTitle: 'EEE 315',
    courseImg:
        'https://thumbs.dreamstime.com/b/engineer-working-apprentices-factory-floor-having-conversation-34160721.jpg?w=992',
  ),
  Courses(
    courseName: 'Thermodynamics',
    courseTitle: 'MCE 309',
    courseImg:
        'https://thumbs.dreamstime.com/b/thermal-power-plant-thermal-power-plant-dezhou-city-shandong-province-china-101468252.jpg?w=992',
  ),
  Courses(
    courseName: 'Fluid Mechanics',
    courseTitle: 'MCE 301',
    courseImg:
        'https://thumbs.dreamstime.com/z/oil-splash-water-isolated-white-background-34074338.jpg?ct=jpeg',
  ),
];

Map<int, String> dashboardOptions = {
  1: 'Courses',
  2: 'Schedule',
  3: 'GPA Calculator',
  4: 'University Info',
};

Widget dashboardExample() {
  return TextButton(onPressed: () {}, child: Text(''));
}

List<Coursemodel> courses = [
  Coursemodel(
    id: 1,
    courseOutline:
        'Mechanics of Machines is a programme designed to instruct students in the sensitive art of looking at boring slides for 2 hours for 3 months in a row before entering an exam hall. It will be well assured that you won’t set eyes on a single mechanic workpiece throughout the duration of this course.',
    lecturerName: 'Dr. Oyekunle Conteh',
    syllabus: [
      'Topic 1',
      'Topic 2',
      'Topic 3',
      'Topic 4',
      'Topic 5',
      'Topic 6',
      'Topic 7',
      'Topic 8',
      'Topic 9',
      'Topic 10',
      'Topic 11',
    ],
  ),
  Coursemodel(
    id: 2,
    courseOutline:
        'Engineering Mechanics in the place that am I simultaneoulsy plead for people of darker shades born in your country. Indians based on best foods.',
    lecturerName: 'Dr. Murasaki Man',
    syllabus: [
      'New 1',
      'New 2',
      'New 3',
      'New 4',
      'New 5',
      'New 6',
      'New 7',
      'New 8',
      'New 9',
      'New 10',
      'New 11',
    ],
  ),
];
