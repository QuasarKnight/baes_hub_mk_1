import 'package:baes_hub_mk_1/screens/login.dart';
import 'package:baes_hub_mk_1/screens/register_screen.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:baes_hub_mk_1/constants/variables.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: Stack(
        children: [
          SizedBox(
            height: 251,
            width: 1080,
            child: Align(
              alignment: Alignment.topCenter,
              child: CarouselSlider.builder(
                itemCount: welcomeImages.length,
                itemBuilder: (context, index, realIndex) {
                  final welcomeImg = welcomeImages[index];
                  return SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Image.network(welcomeImg, fit: BoxFit.cover),
                  );
                },
                options: CarouselOptions(
                  height: 251,
                  viewportFraction: 1,
                  autoPlay: true,
                  autoPlayAnimationDuration: Duration(seconds: 2),
                  autoPlayInterval: const Duration(seconds: 10),
                ),
              ),
            ),
          ),
          Container(
            height: 800,
            width: 1080,
            decoration: BoxDecoration(
              color: Color.fromRGBO(156, 155, 155, 0.115),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: 1080,
              height: 660,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.jpg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 140),
                  GestureDetector(
                    onTap: () {
                      PageNavigator(
                        context: context,
                      ).nextPageOnly(Login(), 'Login');
                    },
                    child: Container(
                      height: 52,
                      width: 275,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: Text(
                          'Login',
                          style: TextStyle(
                            fontFamily: 'Jaro',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color.fromRGBO(15, 0, 50, 1),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 55),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          settings: RouteSettings(name: 'RegisterScreen'),
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 52,
                      width: 275,
                      decoration: BoxDecoration(
                        border: BoxBorder.all(width: 2, color: Colors.white),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Center(
                        child: Text(
                          'Register',
                          style: TextStyle(
                            fontFamily: 'Jaro',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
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
