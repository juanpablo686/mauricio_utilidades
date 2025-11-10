// lib/screens/home_screen.dart
// Pantalla principal con navegación a los 5 ejercicios

import 'package:flutter/material.dart';
import 'bmi_screen.dart';
import 'password_screen.dart';
import 'todo_screen.dart';
import 'shopping_screen.dart';
import 'text_analyzer_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicios Dart'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '5 Ejercicios Implementados',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildExerciseCard(
                    context,
                    'Calculadora de IMC',
                    'Calcula tu Índice de Masa Corporal y categoría',
                    Icons.fitness_center,
                    Colors.green,
                    const BmiScreen(),
                  ),
                  _buildExerciseCard(
                    context,
                    'Validador de Contraseñas',
                    'Verifica si tu contraseña cumple los criterios',
                    Icons.security,
                    Colors.orange,
                    const PasswordScreen(),
                  ),
                  _buildExerciseCard(
                    context,
                    'Lista de Tareas',
                    'Gestiona tus tareas diarias',
                    Icons.checklist,
                    Colors.purple,
                    const TodoScreen(),
                  ),
                  _buildExerciseCard(
                    context,
                    'Carrito de Compras',
                    'Simula un carrito con productos y descuentos',
                    Icons.shopping_cart,
                    Colors.blue,
                    const ShoppingScreen(),
                  ),
                  _buildExerciseCard(
                    context,
                    'Analizador de Texto',
                    'Analiza estadísticas de cualquier texto',
                    Icons.text_fields,
                    Colors.teal,
                    const TextAnalyzerScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    Widget screen,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
      ),
    );
  }
}