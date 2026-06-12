class User{
  int ?id;
  String? photo;
  String? studentname;
  String ? contact;
  String?  email;
  String? password;
  
userMap(){
  
var mapping=<String,dynamic>{};
mapping ['photo']=photo!; 
mapping['id']=id;
mapping ['studentname']=studentname;
mapping ['contact']=contact!;
mapping ['email']=email!;
mapping ['password']=password!;


return mapping;
}


}