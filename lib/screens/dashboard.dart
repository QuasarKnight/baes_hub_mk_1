import 'package:baes_hub_mk_1/screens/course_page.dart';
import 'package:baes_hub_mk_1/screens/profile_screen.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:baes_hub_mk_1/constants/variables.dart';
import 'package:baes_hub_mk_1/screens/todolist.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: Column(
        children: [
          SizedBox(height: 22),
          Container(
            padding: EdgeInsets.all(0),
            margin: EdgeInsets.symmetric(horizontal: 12),
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Theme.of(context).canvasColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 12),
                GestureDetector(
                  onTap: () => PageNavigator(
                    context: context,
                  ).nextPage(ProfileScreen(), 'Profile'),
                  child: CircleAvatar(
                    radius: 17,
                    backgroundColor: Colors.grey[300],
                    foregroundImage: AssetImage(
                      'assets/images/Vector_Oreo.svg.png',
                    ),
                  ),
                ),
                SizedBox(width: 190),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(width: 1, height: 28, color: Colors.grey[300]),
                    SizedBox(width: 12),
                    GestureDetector(
                      onTap: () => PageNavigator(
                        context: context,
                      ).nextPage(Todolist(), 'Todolist'),
                      child: Icon(
                        Icons.check_box_outlined,
                        color: Colors.grey[300],
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.comment_outlined, color: Colors.grey[300]),
                    SizedBox(width: 12),
                    Icon(Icons.notifications_outlined, color: Colors.grey[300]),
                    SizedBox(width: 12),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'My courses',
                style: TextStyle(
                  fontFamily: 'Koulen',
                  fontSize: 38,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: courseList.length,
                itemBuilder: (context, index) {
                  final courseSingle = courseList[index];
                  return GestureDetector(
                    onTap: () => PageNavigator(context: context).nextPage(
                      CoursePage(
                        imageUrl: courseSingle.courseImg,
                        courseCode: courseSingle.courseTitle,
                        courseTitle: courseSingle.courseName,
                        courseId: index + 1,
                      ),
                      'Coursepage',
                    ),
                    child: CourseBox(
                      name: courseSingle.courseName,
                      code: courseSingle.courseTitle,
                      url: courseSingle.courseImg,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CourseBox extends StatelessWidget {
  final String name;
  final String code;
  final String url;
  const CourseBox({
    super.key,
    required this.name,
    required this.code,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(12),
          child: Container(
            margin: EdgeInsets.only(bottom: 8),
            width: MediaQuery.of(context).size.width,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 1),
                  color: const Color.fromARGB(255, 80, 78, 78),
                  spreadRadius: 2,
                  blurRadius: 6,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  url,
                  height: 140,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(
                    name,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                  ),
                ),
                SizedBox(height: 2),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Text(
                    code,
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 15),
      ],
    );
  }
}
