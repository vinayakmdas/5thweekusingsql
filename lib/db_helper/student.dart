// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:getstudent/homescreen.dart';
// import 'package:getstudent/service/userservice.dart';
// import 'package:getstudent/user.dart';
// import 'package:image_picker/image_picker.dart';

 
// class studnetdetails extends StatefulWidget {
//   const studnetdetails({super.key});

//   @override
//   State<studnetdetails> createState() => _studnetdetailsState();
// }

// class _studnetdetailsState extends State<studnetdetails> {
//   final _formkey = GlobalKey<FormState>();
//   var _usernamecontroller = TextEditingController();
//   var _Contactcontroller = TextEditingController();
//   var _emailcontroller = TextEditingController();
//   var _Passwordcontroller = TextEditingController();
//   // ==================

//   var _userService = UserService();

//   String? image;
//   bool _isObscure = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         foregroundColor: Colors.white,
//         title: Center(
//             child: Text(
//           ' ADD STUDENT DETAILS',
//           style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
//         )),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.only(right: 25, left: 25),
//           child: Form(
//             key: _formkey,
//             child: Column(
//               children: [
//                 SizedBox(
//                   height: 90,
//                 ),

//                 Column(
//                   children: [
//                     Stack(
//                       children: [
//                         image == null
//                             ? CircleAvatar(
//                                 radius: 80,
//                                 child: IconButton(
//                                     onPressed: () {},
//                                     icon: Icon(
//                                       Icons.person,
//                                       size: 90,
//                                     )),
//                               )
//                             : CircleAvatar(
//                                 radius: 80,
//                                 backgroundColor: Colors.white,
//                                 backgroundImage: FileImage(File(image!)),
//                               ),
//                         Positioned(
//                           child: IconButton(
//                               onPressed: () {
//                                 pickimage();
//                               },
//                               icon: Icon(
//                                 Icons.add_a_photo,
//                                 color: Color.fromARGB(255, 30, 4, 4),
//                                 size: 40,
//                               )),
//                           bottom: -8,
//                           left: 80,
//                         )
//                       ],
//                     ),
//                     SizedBox(
//                       height: 30,
//                     ),
//                     TextFormField(
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Enter the name';
//                         } else {
//                           return null;
//                         }
//                       },
//                       controller: _usernamecontroller,
//                       decoration: InputDecoration(
//                           border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(10)),
//                           focusedBorder: OutlineInputBorder(
//                               borderSide: BorderSide(
//                             color: Colors.green,
//                           )),
//                           hintText: 'Studentname',
//                           prefixIcon: Icon(Icons.person)),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 25,
//                 ),
//                 // ================================================================
//                 TextFormField(
//                   keyboardType: TextInputType.number,
//                   controller: _Contactcontroller,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Enter the contact number';
//                     } else {
//                       return null;
//                     }
//                   },
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                       focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                         color: Colors.green,
//                       )),
//                       hintText: ' Contact no:',
//                       prefixIcon: Icon(Icons.phone)),
//                 ),
//                 SizedBox(
//                   height: 25,
//                 ),

//                 // ======================================================================
//                 TextFormField(
//                   controller: _emailcontroller,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'nj the  mail';
//                     }
//                    else if (!value.endsWith('@gmail.com')) {
//                       return ' enter a correct E mail';
//                     } else {
//                       return null;
//                     }
//                   },
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                       focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                         color: Colors.green,
//                       )),
//                       hintText: ' Email:',
//                       prefixIcon: Icon(Icons.email)),
//                 ),
//                 SizedBox(
//                   height: 25,
//                 ),
//                 //  ============================================================
//                 TextFormField(
//                   controller: _Passwordcontroller,
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Enter the password';
//                     } else {
//                       return null;
//                     }
//                   },
//                   decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10)),
//                       focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(
//                         color: Colors.green,
//                       )),
//                       hintText: 'gaurdian',
//                       prefixIcon: Icon(Icons.lock),
//                       suffixIcon: IconButton(
//                         onPressed: () {
//                           setState(() {
//                             _isObscure = !_isObscure;
//                           });
//                         },
//                         icon: Icon(_isObscure
//                             ? Icons.visibility_off
//                             : Icons.visibility),
//                       )),
//                   obscureText: _isObscure,
                  
//                 ),
//                 SizedBox(
//                   height: 30,
//                 ),

//                 TextButton(
//                   onPressed: () async {
//                     if (_formkey.currentState!.validate()) {
//                       print('good');
//                       var _user = User();

//                       _user.studentname = _usernamecontroller.text;
//                       _user.contact = _Contactcontroller.text;
//                       _user.email = _emailcontroller.text;
//                       _user.password = _Passwordcontroller.text;
//                       _user.photo = image;
//                       var result = await _userService.SaveUser(_user);
//                       if (mounted) { 
//                         // ignore: use_build_context_synchronously
//                         // Navigator.of(context).pushReplacement(MaterialPageRoute(
//                         //     builder: (context) => Homescreen()));
//                         Navigator.pushAndRemoveUntil(
//                           context,
//                           MaterialPageRoute(builder: (context) => Homescreen()),
//                           (route) => false,
//                         );
//                       }
//                       if (result != null) {
//                         // ignore: use_build_context_synchronously
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text('Student added successfully'),
//                             backgroundColor: Colors.green,
//                           ),
//                         );
//                       }
//                     }
//                     // print(result);
//                   },
//                   child: Text('save Details'),
//                   style: TextButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   pickimage() async {
//     final imagePicker = ImagePicker();
//     final pickedimg = await imagePicker.pickImage(source: ImageSource.gallery);
//     if (pickedimg != null) {
//       setState(() {
//         image = pickedimg.path;
//       });
//     }
//   }
// }
