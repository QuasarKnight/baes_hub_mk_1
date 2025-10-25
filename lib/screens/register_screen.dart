import 'package:baes_hub_mk_1/screens/congrats.dart';
import 'package:baes_hub_mk_1/screens/login.dart';
import 'package:baes_hub_mk_1/utils/message.dart';
import 'package:baes_hub_mk_1/utils/navigation.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:baes_hub_mk_1/constants/variables.dart';

// The Login Screen page
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String name = '';
  String matric = '';
  String email = '';
  String phone = '';
  String password = '';
  String confirmPassword = '';

  void _inputText(
    String name,
    String matric,
    String email,
    String phone,
    String password,
    String confirm,
  ) {
    if (name == '' ||
        matric == '' ||
        email == '' ||
        phone == '' ||
        password == '' ||
        confirm == '') {
      message(context, 'Kindly fill in the information', Colors.redAccent);
    } else {
      passwordConfirmation(name, password, confirm);
    }
  }

  void passwordConfirmation(
    String name,
    String password,
    String confirmPassword,
  ) {
    if (password == confirmPassword) {
      PageNavigator(
        context: context,
      ).nextPageOnly(Congrats(accName: name), 'Congrats');
    } else {
      message(context, 'The passwords should be the same', Colors.redAccent);
    }
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController matricController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmController = TextEditingController();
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
                //Carousel for switching images periodically
                itemCount: welcomeImages.length,
                itemBuilder: (context, index, realIndex) {
                  final welcomeImg = welcomeImages[index];
                  return Container(
                    padding: EdgeInsets.all(0),
                    margin: EdgeInsets.all(0),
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
                padding: EdgeInsets.symmetric(vertical: 30),
                child: Column(
                  children: [
                    loginTextBox('Name', nameController),
                    SizedBox(height: 30),
                    loginTextBox('Matric. No.', matricController),
                    SizedBox(height: 30),
                    loginTextBox('Email', emailController),
                    SizedBox(height: 30),
                    loginTextBox('Phone. No.', phoneController),
                    SizedBox(height: 30),
                    loginTextBox('Password', passwordController),
                    SizedBox(height: 30),
                    loginTextBox('Confirm Password', confirmController),
                    // ...registerDetails.map(
                    //   (newMap) => Padding(
                    //     padding: const EdgeInsets.only(top: 30.0),
                    //     child: loginTextBox(newMap),
                    //   ),
                    // ),
                    SizedBox(height: 44),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          name = nameController.text;
                          matric = matricController.text;
                          email = emailController.text;
                          phone = phoneController.text;
                          password = passwordController.text;
                          confirmPassword = confirmController.text;
                        });
                        _inputText(
                          name,
                          matric,
                          email,
                          phone,
                          password,
                          confirmPassword,
                        );
                        // Navigator.of(context).push(
                        //   MaterialPageRoute(
                        //     settings: RouteSettings(name: 'Congrats'),
                        //     builder: (context) => Congrats(accName: 'Michael'),
                        //   ),
                        // );
                      },
                      child: Container(
                        margin: EdgeInsets.all(6),
                        height: 50,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            'Register',
                            style: TextStyle(
                              fontFamily: 'Jaro',
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color.fromRGBO(15, 0, 50, 1),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        PageNavigator(
                          context: context,
                        ).nextPageOnly(Login(), 'Login');
                      },
                      child: Text('Already have an account? Log in'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
