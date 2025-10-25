import 'package:baes_hub_mk_1/screens/currentpage.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:baes_hub_mk_1/constants/variables.dart';

// The Login Screen page
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

bool isPasswordVisible = false;

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    final borders = OutlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromRGBO(249, 195, 113, 1),
        width: 1,
        strokeAlign: BorderSide.strokeAlignOutside,
      ),
      borderRadius: BorderRadius.circular(6),
    );
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0),
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: CarouselSlider.builder(
                //Carousel for switching images periodically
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
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 24),
                width: 1080,
                height: 660,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/background.jpg'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      Text(
                        'Welcome',
                        style: TextStyle(
                          fontSize: 38,
                          color: Color.fromRGBO(255, 255, 255, 1),
                          fontFamily: 'Jaini',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 27),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Login into the app using the required details',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontFamily: 'Brahmer',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      FieldLogin(borders: borders, name: 'Enter Matric Number'),
                      SizedBox(height: 31),
                      TextField(
                        obscureText: isPasswordVisible,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Enter Password',
                          hintStyle: TextStyle(
                            color: const Color.fromARGB(227, 255, 255, 255),
                          ),
                          focusedBorder: borders,
                          enabledBorder: borders,
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                            icon: isPasswordVisible
                                ? Icon(
                                    Icons.visibility_off,
                                    color: const Color.fromARGB(
                                      227,
                                      255,
                                      255,
                                      255,
                                    ),
                                  )
                                : Icon(
                                    Icons.visibility,
                                    color: const Color.fromARGB(
                                      227,
                                      255,
                                      255,
                                      255,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Forgot Password?',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      GestureDetector(
                        onTap: () => PageNavigator(
                          context: context,
                        ).nextPageOnly(Currentpage(), 'Current'),
                        child: Container(
                          height: 60,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.amber,
                          ),
                          child: Center(
                            child: Text(
                              'Login',
                              style: TextStyle(
                                fontFamily: 'Jaro',
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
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
      ),
    );
  }
}

class FieldLogin extends StatelessWidget {
  const FieldLogin({super.key, required this.borders, required this.name});

  final OutlineInputBorder borders;
  final String name;

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: name,
        hintStyle: TextStyle(color: const Color.fromARGB(227, 255, 255, 255)),
        enabledBorder: borders,
        focusedBorder: borders,
      ),
    );
  }
}
