import 'package:baes_hub_mk_1/models/course_model.dart';
import 'package:baes_hub_mk_1/screens/dashboard.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:baes_hub_mk_1/constants/variables.dart';
import 'package:flutter/material.dart';

class CoursePage extends StatefulWidget {
  final int courseId;
  final String imageUrl;
  final String courseTitle;
  final String courseCode;
  const CoursePage({
    super.key,
    required this.imageUrl,
    required this.courseCode,
    required this.courseTitle,
    required this.courseId,
  });

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  late final Coursemodel selectedCourse;
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    selectedCourse = courses.firstWhere(
      (Coursemodel pickedCourse) => pickedCourse.id == widget.courseId,
    );
  }

  Coursemodel getSelectedCourse(int courseId) {
    return courses.firstWhere(
      (course) => course.id == courseId,
      orElse: () => throw Exception('Course not found'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: Stack(
        children: [
          Align(
            alignment: AlignmentGeometry.topCenter,
            child: Image.network(
              widget.imageUrl,
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
              height: 273,
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 250,
              color: Color.fromRGBO(9, 15, 76, .35),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 25),
                GestureDetector(
                  onTap: () => PageNavigator(context: context).previousPage(Dashboard(), 'Dashboard'),
                  child: Icon(Icons.arrow_back, size: 30, color: Colors.white54)),
                SizedBox(height: 14),
                Text(
                  widget.courseTitle,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Koulen',
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  widget.courseCode,
                  style: TextStyle(
                    fontSize: 19.5,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Koulen',
                    color: const Color.fromARGB(211, 255, 255, 255),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 200),
              Expanded(
                child: Container(
                  alignment: Alignment.bottomCenter,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(6),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color.fromRGBO(17, 64, 158, 1),
                        Color.fromRGBO(32, 6, 90, 1),
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 68,
                          child: Text(
                            selectedCourse.courseOutline,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFamily: 'Kreon',
                            ),
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Icon(
                                Icons.account_circle_outlined,
                                size: 16,
                                color: Colors.white,
                              ),
                              SizedBox(width: 8),
                              Text(
                                selectedCourse.lecturerName,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Kreon',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Syllabus',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Koulen',
                              fontSize: 24,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            color: Colors.white,
                            height: 1,
                            width: 85,
                          ),
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              selectedCourse.syllabus.length,
                              (int index) {
                                return GestureDetector(
                                  child: Text(
                                    '- ${selectedCourse.syllabus[index]}',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'Kreon',
                                      fontSize: 16,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color.fromARGB(255, 19, 66, 159),
              Color.fromARGB(255, 33, 3, 87),
            ],
          ),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          onTap: (index) {
            setState(() {
              currentPage = index;
            });
          },
          showSelectedLabels: false,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white,
          iconSize: 30,
          currentIndex: currentPage,
          elevation: 0,
          items: [
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: currentPage == 0
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color.fromRGBO(64, 235, 255, 1),
                            Color.fromRGBO(69, 135, 255, 1),
                          ],
                        ),
                      )
                    : null,
                child: Icon(Icons.menu_book_outlined),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: currentPage == 1
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color.fromRGBO(64, 235, 255, 1),
                            Color.fromRGBO(69, 135, 255, 1),
                          ],
                        ),
                      )
                    : null,
                child: Icon(Icons.calculate_outlined),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: currentPage == 2
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color.fromRGBO(64, 235, 255, 1),
                            Color.fromRGBO(69, 135, 255, 1),
                          ],
                        ),
                      )
                    : null,
                child: Icon(Icons.calendar_month_outlined),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.all(8),
                decoration: currentPage == 3
                    ? BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Color.fromRGBO(64, 235, 255, 1),
                            Color.fromRGBO(69, 135, 255, 1),
                          ],
                        ),
                      )
                    : null,
                child: Icon(Icons.more_horiz),
              ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
