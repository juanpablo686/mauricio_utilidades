// lib/screens/text_analyzer_screen.dart
// Pantalla para analizar texto

import 'package:flutter/material.dart';
import '../utils/text_analyzer.dart';

class TextAnalyzerScreen extends StatefulWidget {
  const TextAnalyzerScreen({Key? key}) : super(key: key);

  @override
  State<TextAnalyzerScreen> createState() => _TextAnalyzerScreenState();
}

class _TextAnalyzerScreenState extends State<TextAnalyzerScreen> {
  final _textController = TextEditingController();
  Map<String, dynamic>? _analysis;

  void _analyzeText() {
    setState(() {
      _analysis = analyzeText(_textController.text);
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analizador de Texto'),
        backgroundColor: Colors.teal.shade600,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Analiza las estadísticas de cualquier texto',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              flex: 2,
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  labelText: 'Escribe o pega tu texto aquí',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                onChanged: (value) => _analyzeText(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _analyzeText,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Analizar Texto', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 20),
            if (_analysis != null)
              Expanded(
                flex: 2,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Estadísticas:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                _buildStatItem(
                                  'Palabras',
                                  _analysis!['words'].toString(),
                                  Icons.text_fields,
                                  Colors.blue,
                                ),
                                _buildStatItem(
                                  'Caracteres (sin espacios)',
                                  _analysis!['characters'].toString(),
                                  Icons.keyboard,
                                  Colors.green,
                                ),
                                _buildStatItem(
                                  'Vocales',
                                  _analysis!['vowels'].toString(),
                                  Icons.record_voice_over,
                                  Colors.orange,
                                ),
                                _buildStatItem(
                                  'Consonantes',
                                  _analysis!['consonants'].toString(),
                                  Icons.hearing,
                                  Colors.purple,
                                ),
                                _buildStatItem(
                                  'Palabra más larga',
                                  _analysis!['longestWord'].toString().isEmpty 
                                      ? 'N/A' 
                                      : _analysis!['longestWord'].toString(),
                                  Icons.straighten,
                                  Colors.teal,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}