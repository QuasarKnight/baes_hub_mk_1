import 'package:baes_hub_mk_1/constants/gpa_logic.dart';
import 'package:baes_hub_mk_1/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class GpaCalculator extends StatefulWidget {
  const GpaCalculator({super.key});

  @override
  State<GpaCalculator> createState() => _GpaCalculatorState();
}

class _GpaCalculatorState extends State<GpaCalculator> {
  //Store all entered courses
  final List<Map<String, dynamic>> _courses = [
    {'courseTaken': '', 'credit': 0, 'grade': ''},
  ];
  //GPA Calculating Function
  double gPA(List<Map<String, dynamic>> courses) {
    double totalQualityPoints = 0;
    double totalCredits = 0;
    Map<String, double> gradePoints = gradePoint;
    for (var course in courses) {
      double? credit = course['credit'].toDouble();
      String? grade = course['grade'];
      if (credit != null && gradePoints.containsKey(grade)) {
        totalQualityPoints += gradePoints[grade]! * credit;
        totalCredits += credit;
      }
    }
    //Checks if the total credits are empty
    return totalCredits == 0 ? 0.0 : totalQualityPoints / totalCredits;
  }

  void _calculateGpa() {
    double gpa = gPA(_courses);
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Color.fromRGBO(9, 126, 204, 1),
          title: Center(
            child: const Text(
              'GPA Result',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          content: Text(
            'Your GPA is ${gpa.toStringAsFixed(2)}',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(
                'Ok',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _clearAll() {
    setState(() {
      _courses.clear();
      _courses.add({'course': '', 'credit': 0, 'grade': ''});
    });
  }

  void _addCourse() {
    setState(() {
      _courses.add({'course': '', 'credit': 0, 'grade': ''});
    });
  }

  void _removeCoure(int integer) {
    setState(() {
      _courses.removeAt(integer);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Color.fromRGBO(12, 72, 167, 1),
      ),
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromRGBO(12, 72, 167, 1),
                  Color.fromRGBO(34, 0, 84, 1),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 100),
                  Row(
                    children: [
                      Text(
                        'Course',
                        style: TextStyle(
                          fontFamily: 'Maven',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 114),
                      Text(
                        'Credits',
                        style: TextStyle(
                          fontFamily: 'Maven',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 30),
                      Text(
                        'Grade',
                        style: TextStyle(
                          fontFamily: 'Maven',
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  //Dynamically generated course inputs
                  for (int i = 0; i < _courses.length; i++)
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(vertical: 4.0),
                      child: Course(
                        onCourseChanged: (value) =>
                            _courses[i]['course'] = value,
                        onCreditChanged: (value) =>
                            _courses[i]['credit'] = value,
                        onGradeChanged: (value) => _courses[i]['grade'] = value,
                        removalCourse: () => _removeCoure(i),
                      ),
                    ),

                  SizedBox(height: 23),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FunctionText(
                        thisTitle: '+ add more courses',
                        thisFunction: _addCourse,
                      ),
                    ],
                  ),
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      customButton(
                        mainColor: Color.fromRGBO(85, 219, 148, 1),
                        subColor: Color.fromRGBO(160, 242, 198, 1),
                        theIcon: Icons.play_arrow_outlined,
                        theTitle: 'Calculate',
                        iconColor: Colors.white,
                        onPressed: _calculateGpa,
                      ),
                      SizedBox(width: 8),
                      customButton(
                        mainColor: Color.fromRGBO(166, 162, 162, 1),
                        theTitle: 'Clear',
                        iconColor: Colors.white,
                        theIcon: Icons.cancel,
                        onPressed: _clearAll,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FunctionText extends StatelessWidget {
  final String thisTitle;
  final void Function() thisFunction;
  const FunctionText({
    super.key,
    required this.thisTitle,
    required this.thisFunction,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: thisFunction,
      child: Column(
        children: [
          Text(
            thisTitle,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: 'Maven',
            ),
          ),
          SizedBox(height: 2),
          Container(height: 2, color: Colors.white, width: 134),
        ],
      ),
    );
  }
}

class Course extends StatefulWidget {
  final Function(String) onCourseChanged;
  final Function(int) onCreditChanged;
  final Function(String) onGradeChanged;
  final VoidCallback removalCourse;
  const Course({
    super.key,
    required this.onCourseChanged,
    required this.onCreditChanged,
    required this.onGradeChanged,
    required this.removalCourse,
  });

  @override
  State<Course> createState() => _CourseState();
}

class _CourseState extends State<Course> {
  String? selectedGrade;
  int? selectedCredit;

  @override
  Widget build(BuildContext context) {
    final newBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: BorderSide(width: 2, color: Color.fromRGBO(89, 194, 246, 1)),
    );
    return Row(
      children: [
        SizedBox(
          height: 41,
          width: 166,
          child: TextField(
            maxLines: 1,
            onChanged: widget.onCourseChanged,
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: Color.fromRGBO(55, 139, 203, 1),
              enabledBorder: newBorder,
              focusedBorder: newBorder,
            ),
          ),
        ),
        SizedBox(width: 8),
        SizedBox(
          height: 41,
          width: 70,
          child: DropdownButtonFormField<int>(
            initialValue: selectedCredit,
            isExpanded: true,
            iconEnabledColor: Colors.white,
            dropdownColor: Color.fromRGBO(55, 139, 203, 1),
            iconDisabledColor: Colors.white,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(0),
              filled: true,
              fillColor: Color.fromRGBO(55, 139, 203, 1),
              enabledBorder: newBorder,
              focusedBorder: newBorder,
            ),
            items: <int>[0, 1, 2, 3, 4, 5, 6, 7].map((int value) {
              return DropdownMenuItem<int>(
                value: value,
                child: Center(
                  child: Text(
                    value.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCredit = value;
              });
              if (value != null) widget.onCreditChanged(value);
            },
          ),
        ),
        SizedBox(width: 8),
        SizedBox(
          height: 41,
          width: 70,
          child: DropdownButtonFormField<String>(
            dropdownColor: const Color.fromRGBO(55, 139, 203, 1),
            initialValue: selectedGrade,
            isExpanded: true,
            iconEnabledColor: Colors.white,
            iconDisabledColor: Colors.white,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.all(0),
              filled: true,
              fillColor: Color.fromRGBO(55, 139, 203, 1),
              enabledBorder: newBorder,
              focusedBorder: newBorder,
            ),
            items: <String>['A', 'B', 'C', 'D', 'E', 'F'].map((String grade) {
              return DropdownMenuItem<String>(
                value: grade,
                child: Center(
                  child: Text(
                    grade,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedGrade = value;
              });
              if (value != null) widget.onGradeChanged(value);
            },
          ),
        ),
        SizedBox(width: 10),
        IconButton(
          onPressed: widget.removalCourse,
          icon: Icon(Icons.delete, color: Colors.redAccent),
        ),
      ],
    );
  }
}
