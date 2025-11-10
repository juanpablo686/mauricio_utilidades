// 02_password_validator.dart - Para DartPad
bool validatePassword(String password) {
  if (password.length < 8) return false;
  final upper = RegExp(r'[A-Z]');
  final lower = RegExp(r'[a-z]');
  final digit = RegExp(r'\d');
  final special = RegExp(r'[!@#\$%\^&\*(),.?":{}|<>\-_+=\\/\[\];]');
  
  return upper.hasMatch(password) && 
         lower.hasMatch(password) && 
         digit.hasMatch(password) && 
         special.hasMatch(password);
}

void main() {
  final tests = [
    'Abc123!@',
    'password', 
    'Short1!',
    'ValidPass123#',
    'NoSpecial123',
  ];

  for (var p in tests) {
    print('"$p" -> válido: ${validatePassword(p)}');
  }
}