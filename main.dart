// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';
// Importa la pantalla de Login desde la carpeta lib/diseno/.
import 'diseno/login.dart';

// Punto de entrada de la aplicación; Flutter ejecuta esta función primero.
void main() {
  // Inicia la aplicación mostrando el widget raíz MiApp.
  runApp(const MiApp());
}

// Widget raíz de la aplicación.
class MiApp extends StatelessWidget {
  // Constructor constante del widget raíz.
  const MiApp({super.key});

  // Describe la estructura general de la aplicación.
  @override
  Widget build(BuildContext context) {
    // MaterialApp configura el tema y la navegación de la app.
    return MaterialApp(
      // Oculta la etiqueta roja "DEBUG" de la esquina.
      debugShowCheckedModeBanner: false,
      // Define la pantalla inicial: el Login.
      home: const LoginPage(),
    );
  }
}