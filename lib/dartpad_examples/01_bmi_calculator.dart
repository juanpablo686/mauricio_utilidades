// 01_bmi_calculator.dart - Para DartPad
String _bmiCategory(double bmi) {
  if (bmi < 18.5) return 'Bajo peso';
  if (bmi < 25) return 'Normal';
  if (bmi < 30) return 'Sobrepeso';
  return 'Obesidad';
}

Map<String, dynamic> calculateBMI(double weightKg, double heightM) {
  final bmi = weightKg / (heightM * heightM);
  return {'bmi': double.parse(bmi.toStringAsFixed(2)), 'category': _bmiCategory(bmi)};
}

void main() {
  final examples = [
    {'w': 70.0, 'h': 1.75},
    {'w': 80.0, 'h': 1.70},
    {'w': 50.0, 'h': 1.60},
  ];

  for (var ex in examples) {
    final r = calculateBMI(ex['w'] as double, ex['h'] as double);
    print('Peso: ${ex['w']} kg, Altura: ${ex['h']} m -> IMC: ${r['bmi']}, Categoría: ${r['category']}');
  }
}