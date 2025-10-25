import 'package:baes_hub_mk_1/screens/dashboard.dart';
import 'package:baes_hub_mk_1/screens/login.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: Stack(
        children: [
          Container(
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
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  IconButton(
                    onPressed: () {
                      PageNavigator(
                        context: context,
                      ).previousPage(Dashboard(), 'Dashboard');
                    },
                    icon: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'My Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontFamily: 'Livvic',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 60),
                  ProfileOne(title: 'Full Name', info: 'Lorentz Filler'),
                  SizedBox(height: 12),
                  ProfileOne(
                    title: 'Linked Email',
                    info: 'lorentzfiller@bowen.edu.ng',
                  ),
                  SizedBox(height: 12),
                  ProfileOne(title: 'Birthday', info: 'March 12, 2001'),
                  SizedBox(height: 12),
                  ProfileOne(title: 'Phone No.', info: '+234 9043958520'),
                  SizedBox(height: 12),
                  ProfileOne(title: 'Matric. No', info: 'BU22MCT1010'),
                  SizedBox(height: 12),
                  ProfileOne(title: 'Program', info: 'Mechatronics'),
                  SizedBox(height: 70),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(175, 37),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(6),
                      ),
                    ),
                    onPressed: () {
                      FocusScope.of(context).unfocus;
                      PageNavigator(
                        context: context,
                      ).nextReplace(Login(), 'Login');
                    },
                    child: Text(
                      'Log Out',
                      style: TextStyle(
                        color: Color.fromRGBO(27, 20, 108, 1),
                        fontSize: 20,
                        fontFamily: 'Jaro',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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

class ProfileOne extends StatelessWidget {
  final String title;
  final String info;
  const ProfileOne({super.key, required this.title, required this.info});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontFamily: 'Livvic',
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              info,
              style: TextStyle(
                color: Colors.white60,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.edit, color: Colors.white60),
            ),
          ],
        ),
      ],
    );
  }
}
