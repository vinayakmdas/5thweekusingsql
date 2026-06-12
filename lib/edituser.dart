import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
import 'package:getstudent/controlller/editscreencontroller.dart';
// import 'package:getstudent/controlller/usercontroller%20.dart';
// import 'package:getstudent/homescreen.dart';
// import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/user.dart';
// import 'package:image_picker/image_picker.dart';

class Edituser extends StatelessWidget {
  final User user;
   const Edituser({super.key, required this.user});



  //    final  _formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
        Get.delete<Editscreencontroller>();
      final editusercontroller = Get.put(Editscreencontroller(user: user));
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: Center(
          child: Text(
            ' EDIT YOUR DETAILS',
            style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(right: 25, left: 25),
          child: Form(
            key: editusercontroller.formkey,
            child: Column(
              children: [
                SizedBox(height: 90),

                Column(
                  children: [
                  Obx(()=>  Stack(
                      children: [
                        editusercontroller.image.value == ''
                            ? CircleAvatar(
                              radius: 80,
                              child: IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.person, size: 90),
                              ),
                            )
                            : CircleAvatar(
                              radius: 80,
                              backgroundColor: Colors.white,
                              backgroundImage: FileImage(File(editusercontroller.image.value)),
                            ),
                        Positioned(
                          bottom: -8,
                          left: 80,
                          child: IconButton(
                            onPressed: () {
                            editusercontroller.pickImage();
                            },
                            icon: Icon(
                              Icons.add_a_photo,
                              color: Color.fromARGB(255, 30, 4, 4),
                              size: 40,
                            ),
                          ),
                        ),
                      ],
                    )),
                    SizedBox(height: 30),
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter the name';
                        } else {
                          return null;
                        }
                      },

                      controller: editusercontroller.username,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.green),
                        ),
                        hintText: 'Studentname',

                        prefixIcon: Icon(Icons.person),
                      ),
                      keyboardType: TextInputType.name,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 25),
                // ================================================================
                TextFormField(
                  controller: editusercontroller.contact,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter the Mobile number';
                    } else if (value.length != 10) {
                      return 'Please enter a valid Mobile number';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                    hintText: ' 10-Digit mobile no:',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                  ],
                ),
                SizedBox(height: 25),

                // ======================================================================
                TextFormField(
                  controller: editusercontroller.email,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter the mail';
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                    hintText: ' Email:',
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                SizedBox(height: 25),
                //  ============================================================
                TextFormField(
                  controller: editusercontroller.fathername,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter the name';
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.green),
                    ),
                    hintText: '  Gaurdian Name',
                    prefixIcon: Icon(Icons.supervisor_account_sharp),
                  ),
                ),
                SizedBox(height: 30),

                Row(
                  children: [
                    TextButton(
                      onPressed: () async {
                        editusercontroller.saveuser();
                      },

                      style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('save Details'),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                editusercontroller.clear();
                      },
                      style: TextButton.styleFrom(backgroundColor: Colors.red),
                      child: Text(
                        ' Clear',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
