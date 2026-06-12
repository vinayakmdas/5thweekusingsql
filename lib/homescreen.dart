import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:getstudent/controlller/searchcontroller.dart';
import 'package:getstudent/controlller/usercontroller%20.dart';
import 'package:getstudent/db_helper/student.dart';
import 'package:getstudent/details.dart';
import 'package:getstudent/edituser.dart';
import 'package:getstudent/gridview.dart';
import 'package:getstudent/searchscreen.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/student.dart';
import 'package:getstudent/user.dart';  

class Homescreen extends StatefulWidget{

   const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}
class _HomescreenState extends State<Homescreen> {
   final usercontrller= Get.put(Usercontroller());
      final searchcontroller= Get.put(Searchcontrollerwidget());
 late final List<User> _userList = [];

  final _userService = UserService();

  // showsnakbar(String message) {
  _deleteFornDiolog(BuildContext context, userId) {
    return showDialog(
        context: context,
        builder: (param) {
          return AlertDialog(
            backgroundColor: Color.fromARGB(255, 222, 18, 18),
            title: Text(
              ' Delete The Student ! ',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            actions: [
              ElevatedButton(
                  onPressed: () async {
                    var result = await _userService.deleteUser(userId);
                    if (result != null) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => Homescreen()),
                        (route) => false,
                      );
                      // deletesnalbar('Student Details Are Deleted');
                    }
                  },
                  child: Text(
                    'Delete',
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold),
                  )),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel',
                      style: TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold)))
            ],
          );
        });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    usercontrller.fetchUsers();
    searchcontroller.resetSearch();
    searchcontroller.fetchAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black38,
      appBar: AppBar(
          actions: [
            Row(
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Search()));
                    },
                    icon: Icon(
                      Icons.search_rounded,
                      color: Colors.white,
                    )),
                IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => GridViewScreen(
                                    // updateUserList: usercontrller.userList
                                  )));
                    },
                    icon: Icon(
                      Icons.grid_view,
                      color: Colors.white,
                    )),
              ],
            )
          ],
          backgroundColor: Colors.green,
          title: Text('Student Details',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white))),
      body: Obx((){
           if(usercontrller.userList.isEmpty){
          return  Center(
               child: Text("No Student add your list"),
            );
           }
           return ListView.builder(
              itemCount: usercontrller.userList.length,
              itemBuilder: (context, index) {

                final user= usercontrller.userList[index];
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
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Card(
                      elevation: 20,
                      child: ListTile(
                        leading: Column(
                          children: [
                           user.photo == null
                                ? const CircleAvatar(
                                    radius: 30,
                                    child: Icon(
                                      Icons.person,
                                      size: 25,
                                    ),
                                  )
                                : CircleAvatar(
                                    radius: 25,
                                    backgroundImage:
                                        FileImage(File( user.photo!)),
                                  )
                          ],
                        ),
                        title: Text(  user.studentname ?? ''),
                        subtitle: Text(user.contact ?? ''),
                        trailing: SizedBox(
                          width: 100,
                          child: Row(
                            children: [
                              IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Edituser(user: user),
                                ),
                              ).then((data) {
                                if (data != null) {
                                  usercontrller.fetchUsers();
                                }
                              });
                            },
                            icon: Icon(Icons.edit, color: Colors.green),
                          ),
                              IconButton(
                                  onPressed: () {
                                    _deleteFornDiolog(
                                        context, user.id);
                                  },
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  )),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              });
      },
      
    ),
    floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: ((context) => studnetdetails())))
              .then((data) {
            if (data != null) {
             usercontrller.fetchUsers();
              // showsnakbar(' Student Added Sucess');
            }
          });
        },
        backgroundColor: Colors.green,
        child: Icon(
          Icons.add,
          color: const Color.fromARGB(255, 237, 237, 237),
        ),
      ),
    );
  }
}