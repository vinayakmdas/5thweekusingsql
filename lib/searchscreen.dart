import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getstudent/controlller/searchcontroller.dart';
import 'package:getstudent/details.dart';
import 'package:getstudent/edituser.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final _SearchController = TextEditingController();

  final searchController = Get.put(Searchcontrollerwidget());
@override
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black12,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
        title: TextFormField(
          controller: _SearchController,
          onChanged: (value) {
            // Directly bind the search query to the controller
            searchController.searchQuery.value = value;
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
              borderRadius: BorderRadius.circular(25.7),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
              borderRadius: BorderRadius.circular(25.7),
            ),
            suffixIcon: IconButton(
              onPressed: () {
                _SearchController.text = "";
                searchController.resetSearch(); // Reset to fetch all users
              },
              icon: Icon(Icons.clear),
            ),
            hintText: 'Search...',
            contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          ),
        ),
      ),
      body: Obx(() {
        // Observe userList and rebuild the UI when it changes
        return searchController.userList.isEmpty
            ? Center(
              child: Text(
                'NO STUDENT DETAILS',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25),
              ),
            )
            : ListView.builder(
              itemCount: searchController.userList.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => details(
                              user: searchController.userList[index],
                              photo:
                                  searchController.userList[index].photo != null
                                      ? File(
                                        searchController.userList[index].photo!,
                                      )
                                      : null,
                            ),
                      ),
                    );
                  },
                  child: Card(
                    child: ListTile(
                      leading: Column(
                        children: [
                          searchController.userList[index].photo == null
                              ? const CircleAvatar(
                                radius: 30,
                                child: Icon(Icons.person, size: 25),
                              )
                              : CircleAvatar(
                                radius: 25,
                                backgroundImage: FileImage(
                                  File(searchController.userList[index].photo!),
                                ),
                              ),
                        ],
                      ),
                      title: Text(
                        searchController.userList[index].studentname ?? '',
                      ),
                      subtitle: Text(
                        searchController.userList[index].contact ?? '',
                      ),
                      trailing: SizedBox(
                        width: 100,
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => Edituser(
                                          user:
                                              searchController.userList[index],
                                        ),
                                  ),
                                ).then((data) {
                                  if (data != null) {
                                    searchController
                                        .fetchAllUsers(); // Refresh user list after update
                                    showsnakbar('Updated');
                                  }
                                });
                              },
                              icon: Icon(Icons.edit, color: Colors.green),
                            ),
                            IconButton(
                              onPressed: () {
                                // Implement delete functionality if needed
                                _deleteFornDiolog(
                                  context,
                                  searchController.userList[index].id,
                                );
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
      }),
    );
  }

  void showsnakbar(String message) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
        behavior: SnackBarBehavior.fixed,
        backgroundColor: Colors.green,
      ),
    );
  }

  void _deleteFornDiolog(BuildContext context, userId) {
    showDialog(
      context: context,
      builder: (param) {
        return AlertDialog(
          title: Text('Delete the student!'),
          actions: [
            TextButton(
              onPressed: () async {
                var result = await searchController.userService.deleteUser(
                  userId,
                );
                if (result != null) {
                  Navigator.pop(context);
                  searchController.fetchAllUsers();
                  showsnakbar('Student Details Are Deleted');
                }
              },
              child: Text('Delete'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
}
