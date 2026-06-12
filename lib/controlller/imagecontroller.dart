
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class Imagecontroller extends GetxController{

  var image=''.obs;

  Future<void> imagePicker()async{
   
   final imagepicker = ImagePicker();

   final pikimage= await imagepicker.pickImage(source: ImageSource.gallery);

   if(pikimage != null){
     image.value = pikimage.path;
   }
  }
}