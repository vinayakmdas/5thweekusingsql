import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getstudent/controlller/usercontroller%20.dart';
import 'package:getstudent/details.dart';
import 'package:getstudent/edituser.dart';
import 'package:getstudent/homescreen.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/student.dart';


class GridViewScreen extends StatefulWidget {
  const GridViewScreen({super.key});

  @override
  State<GridViewScreen> createState() => _GridViewScreenState();
}

class _GridViewScreenState extends State<GridViewScreen> {
  final _userController = Get.put(Usercontroller());
  final UserService _userService = UserService();

  @override
  void initState() {
    super.initState();
    _userController.fetchUsers();
  }

  void _showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
        behavior: SnackBarBehavior.fixed,
        backgroundColor: Colors.red,
      ),
    );
  }

  void _deleteConfirmDialog(BuildContext context, int userId) {
    showDialog(
      context: context,
      builder: (param) {
        return AlertDialog(
          backgroundColor: Color.fromARGB(255, 222, 18, 18),
          title: Text(
            'Delete The Student!',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          actions: [
            ElevatedButton(
              onPressed: () async {
                var result = await _userService.deleteUser(userId);
                if (result != null) {
                  Navigator.pop(context); // Close dialog
                  _userController.fetchUsers(); // Refresh list
                  _showSnackbar(context, 'Student Details Are Deleted');
                }
              },
              child: Text(
                'Delete',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black12,
      appBar: AppBar(
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: ((context) => Homescreen ()))),
            icon: Icon(Icons.menu),
          ),
        ],
        backgroundColor: Colors.green,
        title: Text(
          'Student Details',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Obx(() {
        final userList = _userController.userList;

        if (userList.isEmpty) {
          return Center(
            child: Text(
              'NO STUDENT DETAILS',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25),
            ),
          );
        }

        return GridView.builder(
          padding: EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8.0,
            crossAxisSpacing: 8.0,
          ),
          itemCount: userList.length,
          itemBuilder: (context, index) {
            final user = userList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => details(
                      user: user,
                      photo: user.photo != null ? File(user.photo!) : null,
                    ),
                  ),
                );
              },
              child: Card(
                child: GridTile(
                  footer: GridTileBar(
                    backgroundColor: Colors.green,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                
                                builder: (context) => Edituser(user:user ,),
                              ),
                            ).then((data) {
                              if (data != null) {
                                _userController.fetchUsers();
                                _showSnackbar(context, 'Updated');
                              }
                            });
                          },
                          icon: Icon(Icons.edit, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () => _deleteConfirmDialog(context, user.id!),
                          icon: Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      user.photo == null
                          ? CircleAvatar(
                              radius: 30,
                              child: Icon(Icons.person, size: 25),
                            )
                          : CircleAvatar(
                              radius: 40,
                              backgroundImage: FileImage(File(user.photo!)),
                            ),
                      SizedBox(height: 8),
                      Text(user.studentname ?? ''),
                      Text(user.contact ?? ''),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: ((context) => studnetdetails())))
              .then((data) {
            if (data != null) {
              _userController.fetchUsers();
              _showSnackbar(context, 'Student Added Successfully');
            }
          });
        },
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: const Color.fromARGB(255, 237, 237, 237)),
      ),
    );
  }
}
