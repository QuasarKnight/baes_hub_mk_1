// import 'package:baes_hub_mk_1/welcome_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:baes_hub_mk_1/variables.dart';

// // The Login Screen page
// class RegisterScreen extends StatelessWidget {
//   const RegisterScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final borders = OutlineInputBorder(
//       borderSide: BorderSide(
//         color: Color.fromRGBO(249, 195, 113, 1),
//         width: 1,
//         strokeAlign: BorderSide.strokeAlignOutside,
//       ),
//       borderRadius: BorderRadius.circular(6),
//     );
//     return Scaffold(
//       appBar: AppBar(toolbarHeight: 0),
//       body: Stack(
//         children: [
//           SizedBox(
//             height: 800,
//             width: 1080,
//             child: Align(
//               alignment: Alignment.topCenter,
//               child: CarouselSlider.builder(
//                 //Carousel for switching images periodically
//                 itemCount: welcomeImages.length,
//                 itemBuilder: (context, index, realIndex) {
//                   final welcomeImg = welcomeImages[index];
//                   return Container(
//                     padding: EdgeInsets.all(0),
//                     margin: EdgeInsets.all(0),
//                     child: Image.network(welcomeImg, fit: BoxFit.cover),
//                   );
//                 },
//                 options: CarouselOptions(
//                   height: 270,
//                   viewportFraction: 1,
//                   autoPlay: true,
//                   autoPlayAnimationDuration: Duration(seconds: 2),
//                   autoPlayInterval: const Duration(seconds: 10),
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             height: 800,
//             width: 1080,
//             decoration: BoxDecoration(
//               color: Color.fromRGBO(156, 155, 155, 0.115),
//             ),
//           ),
//           IconButton(
//             onPressed: () {
//               Navigator.of(
//                 context,
//               ).pop(MaterialPageRoute(builder: (context) => Welcome()));
//             },
//             icon: Icon(Icons.arrow_back, color: Colors.white70),
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: SingleChildScrollView(
//               child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: 24),
//                 width: 1080,
//                 height: 610,
//                 decoration: BoxDecoration(
//                   image: DecorationImage(
//                     image: AssetImage('assets/images/background.jpg'),
//                     fit: BoxFit.cover,
//                   ),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 ),
//                 child: Column(
//                   children: [
//                     SizedBox(height: 50),
//                     TextField(
//                       style: TextStyle(color: Colors.white),
//                       decoration: InputDecoration(
//                         hintText: 'Name',
//                         hintStyle: TextStyle(color: Colors.white54),
//                         enabledBorder: borders,
//                         focusedBorder: borders,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
