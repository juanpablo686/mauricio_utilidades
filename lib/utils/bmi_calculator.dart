// lib/utils/bmi_calculator.dart
// Utilidad para calcular IMC

String _bmiCategory(double bmi) {
  if (bmi < 18.5) return 'Bajo peso';
  if (bmi < 25) return 'Normal';
  if (bmi < 30) return 'Sobrepeso';
  return 'Obesidad';
}

Map<String, dynamic> calculateBMI(double weightKg, double heightM) {
  if (weightKg <= 0 || heightM <= 0) {
    throw ArgumentError('Peso y altura deben ser positivos');
  }
  final bmi = weightKg / (heightM * heightM);
  return {
    'bmi': double.parse(bmi.toStringAsFixed(2)), 
    'category': _bmiCategory(bmi)
  };
}