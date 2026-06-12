import 'package:get/get.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/user.dart';

class Searchcontrollerwidget extends GetxController {
  var userList = <User>[].obs;
  var searchQuery = ''.obs;
  final userService = UserService();

  @override
  void onInit() {
    super.onInit();
    fetchAllUsers();
    ever(searchQuery, (_) => filterUsers());
  }


  void fetchAllUsers() async {
    var users = await userService.readAllUsers(); 

    userList.value = (users as List)   
        .map((userMap) => User()
          ..id = userMap['id']
          ..photo = userMap['photo']
          ..studentname = userMap['studentname']
          ..contact = userMap['contact']
          ..email = userMap['email']
          ..password = userMap['password'])
        .toList();
  }

  void filterUsers() {
    if (searchQuery.value.isEmpty) {
      fetchAllUsers();
    } else {
      userList.value = userList.where((user) {
        return user.studentname!.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
               user.contact!.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }
  }

  void resetSearch() {
    searchQuery.value = '';
    fetchAllUsers();
  }
}
