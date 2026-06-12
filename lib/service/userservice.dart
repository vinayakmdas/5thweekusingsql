import 'package:getstudent/db_helper/reporsitary.dart';
import 'package:getstudent/user.dart';



class UserService
{
  late Repository _repository;
  UserService(){
    _repository = Repository();
  }
  //Save User
  SaveUser(User user) async{
    return await _repository.insertData('users', user.userMap());
    
  }
  //Read All Users
  readAllUsers() async{
    return await _repository.readData('users');
  }
// edit user 
  UpdateUser(User user) async{
return await _repository.updateData('users', user.userMap());
  }
// delet user
  deleteUser(userId)async {
    return await _repository.deleteDataById('users', userId);
  } 
 
 

 

}
