// lib/utils/password_validator.dart
// Utilidad para validar contraseñas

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

List<String> getPasswordRequirements() {
  return [
    'Mínimo 8 caracteres',
    'Al menos una letra mayúscula',
    'Al menos una letra minúscula', 
    'Al menos un número',
    'Al menos un carácter especial (!@#\$%^&*(),.?":{}|<>-_+=\\/[];)'
  ];
}