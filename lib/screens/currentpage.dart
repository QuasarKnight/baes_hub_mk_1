import 'package:baes_hub_mk_1/screens/calendar_screen.dart';
import 'package:baes_hub_mk_1/screens/dashboard.dart';
import 'package:baes_hub_mk_1/screens/GPA_screens/gpa_switcher.dart';
import 'package:flutter/material.dart';

class Currentpage extends StatefulWidget {
  const Currentpage({super.key});

  @override
  State<Currentpage> createState() => _CurrentpageState();
}

class _CurrentpageState extends State<Currentpage> {
  int currentPage = 0;
  List<Widget> pages = [Dashboard(), GpaSwitcherScreen(), CalendarScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentPage, children: pages),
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
