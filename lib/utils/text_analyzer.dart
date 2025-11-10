// lib/utils/text_analyzer.dart
// Utilidad para analizar texto

Map<String, dynamic> analyzeText(String text) {
  if (text.isEmpty) {
    return {
      'words': 0,
      'characters': 0,
      'vowels': 0,
      'consonants': 0,
      'longestWord': '',
    };
  }

  final normalized = text.replaceAll(RegExp(r'[^A-Za-zÁÉÍÓÚáéíóúÑñ\s]'), '');
  final words = normalized.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  final characters = text.replaceAll(RegExp(r'\s'), '').length;

  final vowelsRe = RegExp(r'[AEIOUaeiouÁÉÍÓÚáéíóú]');
  final lettersCount = RegExp(r'[A-Za-zÁÉÍÓÚáéíóúÑñ]').allMatches(text).length;
  final vowelsCount = vowelsRe.allMatches(text).length;
  final consonantsCount = lettersCount - vowelsCount;

  String longest = '';
  for (var w in words) {
    if (w.length > longest.length) longest = w;
  }

  return {
    'words': words.length,
    'characters': characters,
    'vowels': vowelsCount,
    'consonants': consonantsCount,
    'longestWord': longest,
  };
}