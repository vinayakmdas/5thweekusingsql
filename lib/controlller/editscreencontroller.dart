import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getstudent/homescreen.dart';
import 'package:getstudent/service/userservice.dart';
import 'package:getstudent/user.dart';
import 'package:image_picker/image_picker.dart';

class Editscreencontroller extends GetxController {
  final User user;

  Editscreencontroller({required this.user});

  final formkey = GlobalKey<FormState>();

  var username = TextEditingController();
  var email = TextEditingController();
  var contact = TextEditingController();
  var fathername = TextEditingController();

  var image = ''.obs;
  final userservice=UserService();

  @override
  void onInit() {
    // TODO: implement onInit
    username.text = user.studentname ?? '';
    email.text = user.email ?? '';
    contact.text = user.contact ?? '';
    fathername.text = user.password ?? '';
    image.value = user.photo ?? '';
    super.onInit();
  }
    Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      image.value = pickedFile.path;
    }
  }

  saveuser()async{
if(formkey.currentState!.validate()){
  
  final user =User();
  user.id = this.user.id;
  user.studentname=  username.text;
user.contact=  contact.text;
user.email=  email.text;
user.password=  fathername.text;
user.photo=image.value;
 await userservice.UpdateUser(user);
        Get.snackbar("Success", "User Updated Successfully");
        Navigator.pushAndRemoveUntil(
          Get.context!,
          MaterialPageRoute(
            builder: (context) => Homescreen(),
          ),
          (route) => false,
        );
  }
}

clear(){
  username.clear();
  email.clear();
  contact.clear();
  fathername.clear();
  image.value = '';

}
}