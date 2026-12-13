// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

// class JournalInitialPage extends StatelessWidget {
//   const JournalInitialPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//           elevation: 0,
//           backgroundColor: Colors.white,
//           toolbarHeight: 100,
//           foregroundColor: Colors.black,
//           title: Center(child: Text("Journal")),
//           leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
//           actions: [IconButton(onPressed: () {}, icon: Icon(Icons.more_vert))]),
//       body: Stack(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(25.0),
//             child: Container(
//               height: height * 0.65,
//               decoration: BoxDecoration(
//                   color: Colors.amber, borderRadius: BorderRadius.circular(40)),
//             ),
//           ),
//           Positioned.fill(
//               child: Padding(
//             padding:
//                 const EdgeInsets.symmetric(horizontal: 20.0, vertical: 105),
//             child: Align(
//               alignment: Alignment.bottomCenter,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     width: width * 0.44,
//                     height: 55,
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.only(
//                             topRight: Radius.circular(10),
//                             bottomRight: Radius.circular(4))),
//                   ),
//                   Container(
//                     height: 55,
//                     width: width * 0.44,
//                     child: ClipPath(clipper: CustomClipPath()),
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.only(
//                             topLeft: Radius.circular(10),
//                             bottomLeft: Radius.circular(4))),
//                   ),
//                 ],
//               ),
//             ),
//           )),
//           Positioned.fill(
//               child: Padding(
//             padding: const EdgeInsets.only(bottom: 25.0),
//             child: Align(
//               alignment: Alignment.bottomCenter,
//               child: Container(
//                 height: 80,
//                 width: width * 0.85,
//                 decoration: BoxDecoration(
//                     color: Colors.black,
//                     borderRadius: BorderRadius.circular(40)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(10.0),
//                   child: Container(
//                       height: 60,
//                       width: width * 0.8,
//                       child: Center(child: Text("Start Journaling")),
//                       decoration: BoxDecoration(
//                           color: Colors.pinkAccent,
//                           borderRadius: BorderRadius.circular(30))),
//                 ),
//               ),
//             ),
//           )),
//           Padding(
//             padding: const EdgeInsets.all(25.0),
//             child: Container(
//               height: height * 0.494,
//               // width: width * 0.7,
//               decoration: BoxDecoration(
//                   color: Colors.red,
//                   borderRadius: BorderRadius.circular(35),
//                   border: Border.all(
//                     width: 20,
//                     color: Colors.white,
                    
//                   )),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// class CustomClipPath extends CustomClipper<Path> {
//   var radius = 5.0;
//   @override
//   Path getClip(Size size) {
//     Path path = Path();
//     path.lineTo(size.width / 2, size.height);
//     path.lineTo(size.width, 0.0);
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }
