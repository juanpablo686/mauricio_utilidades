# App Flutter - 5 Ejercicios Dart

Esta aplicación Flutter implementa 5 ejercicios Dart en pantallas separadas con navegación entre estados.

## Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la app
├── dartpad_examples/            # Ejercicios originales para DartPad  
│   ├── README.md               # Instrucciones para DartPad
│   ├── 01_bmi_calculator.dart  # Calculadora IMC (DartPad)
│   ├── 02_password_validator.dart # Validador contraseñas (DartPad)
│   ├── 03_todo_list.dart       # Lista tareas (DartPad)
│   ├── 04_temperature_converter.dart # Conversor temperatura (DartPad)
│   ├── 05_text_analyzer.dart   # Analizador texto (DartPad)
│   ├── 06_shopping_cart.dart   # Carrito compras (DartPad)
│   ├── 07_fibonacci_stream.dart # Fibonacci Stream (DartPad)
│   ├── 08_student_manager.dart # Gestor estudiantes (DartPad)
│   ├── 09_library_system.dart  # Sistema biblioteca (DartPad)
│   └── 10_api_simulator.dart   # Simulador API (DartPad)
├── models/                     # Modelos de datos
│   ├── task.dart              # Modelo Task
│   ├── todo_list.dart         # Modelo TodoList  
│   ├── product.dart           # Modelo Product
│   └── shopping_cart.dart     # Modelo ShoppingCart
├── utils/                     # Utilidades y lógica de negocio
│   ├── bmi_calculator.dart    # Lógica cálculo IMC
│   ├── password_validator.dart # Lógica validación contraseñas
│   └── text_analyzer.dart     # Lógica análisis texto
└── screens/                   # Pantallas de la aplicación
    ├── home_screen.dart       # Pantalla principal con navegación
    ├── bmi_screen.dart        # Pantalla calculadora IMC
    ├── password_screen.dart   # Pantalla validador contraseñas  
    ├── todo_screen.dart       # Pantalla lista de tareas
    ├── shopping_screen.dart   # Pantalla carrito de compras
    └── text_analyzer_screen.dart # Pantalla analizador de texto
```

## Ejercicios Implementados

### 1. Calculadora de IMC (`bmi_screen.dart`)
- **Modelo/Util**: `utils/bmi_calculator.dart`
- **Funcionalidad**: Calcula el Índice de Masa Corporal e indica categoría
- **UI**: Campos peso/altura, botón calcular, resultado con color por categoría

### 2. Validador de Contraseñas (`password_screen.dart`) 
- **Modelo/Util**: `utils/password_validator.dart`
- **Funcionalidad**: Valida contraseñas en tiempo real con RegExp
- **UI**: Campo contraseña con mostrar/ocultar, validación automática, lista requisitos

### 3. Lista de Tareas (`todo_screen.dart`)
- **Modelos**: `models/task.dart`, `models/todo_list.dart`
- **Funcionalidad**: Agregar, completar, eliminar tareas, filtros
- **UI**: Campo nueva tarea, lista con checkboxes, filtros (todas/completadas/pendientes)

### 4. Carrito de Compras (`shopping_screen.dart`)
- **Modelos**: `models/product.dart`, `models/shopping_cart.dart` 
- **Funcionalidad**: Agregar productos, calcular subtotal/descuentos/impuestos
- **UI**: Productos predefinidos, agregar personalizados, carrito con totales

### 5. Analizador de Texto (`text_analyzer_screen.dart`)
- **Modelo/Util**: `utils/text_analyzer.dart`
- **Funcionalidad**: Analiza palabras, caracteres, vocales, consonantes, palabra más larga
- **UI**: Campo texto grande, estadísticas en tiempo real con iconos

## Cómo ejecutar

### Opción 1: Aplicación Flutter completa
```bash
cd flutter_application_2
flutter run
```

### Opción 2: Ejercicios individuales en DartPad
1. Abre https://dartpad.dev
2. Copia el contenido de cualquier archivo `lib/dartpad_examples/*.dart`
3. Pega en DartPad y presiona "Run"

## Navegación

La aplicación usa `Navigator.push()` para navegar entre pantallas:
- **HomeScreen**: Pantalla principal con tarjetas para cada ejercicio
- Cada tarjeta navega a su pantalla correspondiente
- AppBar con botón de regreso automático

## Separación de Responsabilidades

- **Modelos** (`models/`): Clases de datos puros sin lógica UI
- **Utilidades** (`utils/`): Funciones puras para cálculos/validaciones  
- **Pantallas** (`screens/`): Widgets Scaffold con UI completa
- **Main** (`main.dart`): Configuración MaterialApp y rutas

## Material Design 3

- Usa `useMaterial3: true` y `ColorScheme.fromSeed()`
- Cada pantalla tiene colores temáticos diferenciados
- Iconos Material Design para cada ejercicio

## Estados Gestionados

Cada pantalla maneja su propio estado usando `StatefulWidget`:
- **BMI**: Resultado del cálculo
- **Password**: Validación en tiempo real  
- **Todo**: Lista de tareas y filtros
- **Shopping**: Carrito y totales
- **Text Analyzer**: Análisis en tiempo real

## Características Adicionales

- **Input validation**: Manejo de errores con SnackBar
- **Responsive UI**: Layouts que se adaptan al contenido
- **Real-time updates**: Validación y análisis en tiempo real
- **Material Icons**: Iconografía consistente
- **Color coding**: Estados visuales (válido/inválido, categorías, etc.)

¡La aplicación está lista para ejecutar con `flutter run`!