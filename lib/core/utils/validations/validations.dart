class Validations{
 static String? email(String? value){
    RegExp email=RegExp(r'^[^\s]+@[A-Za-z]+\.[A-Za-z]{2,3}$');
    if(value==null||value.isEmpty){
      return "email is required";
    }
    else if(!email.hasMatch(value)){
      return "please enter a valid email address";
    }
   return null;
  }
 static String? name(String? value){
    if(value==null||value.trim().isEmpty){
      return "name is required";
    }
    return null;
  }
 static String? password(String? value) {
   if (value == null || value.isEmpty) {
     return "Password is required";
   }
   if (!RegExp(r'[A-Z]').hasMatch(value)) {
     return "Password must contain at least 1 uppercase letter";
   }
   if (!RegExp(r'[a-z]').hasMatch(value)) {
     return "Password must contain at least 1 lowercase letter";
   }
   if (!RegExp(r'\d').hasMatch(value)) {
     return "Password must contain at least 1 number";
   }
   if (value.length < 8) {
     return "Password must be at least 8 characters long";
   }
   return null;
 }
}