
import 'package:get/get.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/user.dart';

class  Usercontroller  extends GetxController{

   var userList=<User>[].obs;

    final userservice=UserService();

    @override
    void onInit() {
      super.onInit();
      fetchUsers();


    }
    
    void fetchUsers() async {
  var users = await userservice.readAllUsers();
  // userList.assignAll(users);
  userList.clear();

  for (var user in users) {
    var userModel = User();
    userModel.id = user['id'];
    userModel.photo = user['photo'];
    userModel.studentname = user['studentname'];
    userModel.contact = user['contact'];
    userModel.email = user['email'];
    userModel.password = user['password'];

    userList.add(userModel);
  }
}


}
