

  String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return "Please enter your email";
  }
  if (!value.contains('@') || !value.contains('.')) {
    return "Please enter a valid email";
  }
  return null;
}

String? validateLength(String? value) {
  if (value == null || value.isEmpty) {
    return "Please enter a valid value";
  }
  if (value.length < 8 || value.length > 25) {
    return "Please enter a value between 8 and 25 characters";
  }
  return null;
}


String? valuedatename(String? value){
if (value == null || value.isEmpty) {
    return "Please enter your Name";
  }
   
  if (value.length < 6 || value.length > 25) {
    return "Please enter a value between 6 and 25 characters";
  }
return null;
}
