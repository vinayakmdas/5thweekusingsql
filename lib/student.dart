import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:getstudent/controlller/imagecontroller.dart';
import 'package:getstudent/homescreen.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/user.dart';



class studnetdetails extends StatefulWidget {
  const studnetdetails({super.key});

  @override
  State<studnetdetails> createState() => _studnetdetailsState();
}

class _studnetdetailsState extends State<studnetdetails> {

  final imagecontroller= Get.put(Imagecontroller());
  final _formkey = GlobalKey<FormState>();

  final _usernamecontroller = TextEditingController();
  final _Contactcontroller = TextEditingController();
  final _emailcontroller = TextEditingController();
  final _Passwordcontroller = TextEditingController();
  // ==================

  final _userService = UserService();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    imagecontroller.image.value = '';
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Center(
            child: Text(
          ' ADD STUDENT DETAILS',
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        )),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(right: 25, left: 25),
          child: Form(
            key: _formkey,
            child: Column(
              children: [
                SizedBox(
                  height: 90,
                ),

                Column(
                  children: [
                    Stack(
                      children: [
                          Obx(() {
                            return imagecontroller.image.value == ''
                            ? CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 80,
                                child: IconButton(
                                  
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.person,
                                      size: 90,
                                    )),
                              )
                            : CircleAvatar(
                                radius: 80,
                                backgroundColor: Colors.white,
                                backgroundImage: FileImage(File(imagecontroller.image.value)),
                              );

                          }),
                              
                        Positioned(
                          bottom: -8, 
                          left: 80,
                          child: IconButton(
                              onPressed: ()async {
                                
                              await imagecontroller.imagePicker();
                              
                              
                              
                              },
                              icon: Icon( 
                                Icons.add_a_photo,
                                color: Color.fromARGB(255, 30, 4, 4),
                                size: 40,
                              )),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter student name';
                        } else {
                          return null;
                        }
                      },
                      controller: _usernamecontroller,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                            color: Colors.green,
                          )),
                          hintText: 'Student name',
                          prefixIcon: Icon(Icons.person)),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[a-z,A-Z]')),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                // ================================================================
                TextFormField(
                  keyboardType: TextInputType.number,
                  controller: _Contactcontroller,
                  validator: (value) {
                    {
                      if (value == null || value.isEmpty) {
                        return 'Enter  Mobile number';
                      } else if (value.length != 10) {
                        return 'Please enter a valid Mobile number';
                      }
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                        color: Colors.green,
                      )),
                      hintText: ' 10-Digit mobile no:',
                      prefixIcon: Icon(Icons.phone)),
                ),
                SizedBox(
                  height: 25,
                ),

                // ======================================================================
                TextFormField(
                  controller: _emailcontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter  your  mail';
                    }
                    if (!value.endsWith('@gmail.com')) {
                      return ' enter a correct E mail';
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10)),
                      focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                        color: Colors.green,
                      )),
                      hintText: ' Email:',
                      prefixIcon: Icon(Icons.email)),
                ),
                SizedBox(
                  height: 25,
                ),
                //  ============================================================
                TextFormField(
                    controller: _Passwordcontroller,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter the Gaurdian name';
                      } else {
                        return null;
                      }
                    },
                    decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                          color: Colors.green,
                        )),
                        hintText: 'Gaurdian Name',
                        prefixIcon: Icon(Icons.supervisor_account_sharp)),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp('[a-z,A-Z]')),
                    ]),
                SizedBox(
                  height: 30,
                ),

                TextButton(
                  onPressed: () async {
                    if (_formkey.currentState!.validate()) {
                      print('good');
                      var user = User();

                      user.studentname = _usernamecontroller.text;
                      user.contact = _Contactcontroller.text;
                      user.email = _emailcontroller.text;
                      user.password = _Passwordcontroller.text;
                      user.photo = imagecontroller.image.value;
                  
                    if(user.photo==null){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.red,
                        content: Text('Please select a photo'),
                      ));

                    }
                    else{
                      
                      var result = await _userService.SaveUser(user);
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => Homescreen()),
                          (route) => false);
                      if (result != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Student added successfully'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    }
                    
                    }
                    // print(result);
                  },
                  style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white),
                  child: Text('save Details'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  
}
