import 'package:baes_hub_mk_1/screens/login.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';

class Congrats extends StatelessWidget {
  final String accName;
  const Congrats({super.key, required this.accName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/background.jpg',
            fit: BoxFit.cover,
            height: 2400,
            width: 1080,
          ),
          Column(
            children: [
              SizedBox(height: 1 - 0),
              Center(
                child: Image.asset(
                  'assets/images/congratulations-typography-wording-style-vector.png',
                  fit: BoxFit.cover,
                  height: 400,
                  width: 600,
                ),
              ),
              SizedBox(height: 70),
              Text(
                'Congrats!',
                style: TextStyle(fontSize: 40, color: Colors.white),
              ),
              SizedBox(height: 8),
              Text(
                accName,
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
              SizedBox(height: 10),
              Text(
                'Your account has been created',
                style: TextStyle(fontSize: 15, color: Colors.white70),
              ),
              Spacer(flex: 5),
              GestureDetector(
                onTap: () {
                  PageNavigator(
                    context: context,
                  ).nextPageOnly(Login(), 'Login');
                },
                child: Container(
                  margin: EdgeInsets.all(18),
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      'Login Now',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(15, 0, 50, 1),
                      ),
                    ),
                  ),
                ),
              ),
              Spacer(flex: 2),
            ],
          ),
        ],
      ),
    );
  }
}
