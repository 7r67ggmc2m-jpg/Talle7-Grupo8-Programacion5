// Importa el paquete Material Design de Flutter (widgets visuales).
import 'package:flutter/material.dart';

// Pantalla Aplicación con AppBar y menú lateral (Drawer).
class Aplicacion extends StatelessWidget {
  // Constructor constante de la pantalla Aplicación.
  const Aplicacion({super.key});

  // Construye la interfaz visual de la pantalla Aplicación.
  @override
  Widget build(BuildContext context) {
    // Scaffold proporciona la estructura básica de la pantalla.
    return Scaffold(
      // Barra superior con el título "Aplicación"; Flutter agrega automáticamente el botón ☰ al tener drawer.
      appBar: AppBar(title: const Text('Aplicación')),
      // Menú lateral desplegable.
      drawer: Drawer(
        // Lista desplazable de opciones del menú.
        child: ListView(
          // Quita el espacio superior por defecto de la lista.
          padding: EdgeInsets.zero,
          // Opciones del menú.
          children: [
            // Opción Inicio con su ícono y su nombre.
            ListTile(
              // Ícono de casa a la izquierda.
              leading: const Icon(Icons.home),
              // Nombre de la opción.
              title: const Text('Inicio'),
              // Al tocar la opción, cierra el menú.
              onTap: () => Navigator.pop(context),
            ),
            // Opción Perfil con su ícono y su nombre.
            ListTile(
              // Ícono de persona a la izquierda.
              leading: const Icon(Icons.person),
              // Nombre de la opción.
              title: const Text('Perfil'),
              // Al tocar la opción, cierra el menú.
              onTap: () => Navigator.pop(context),
            ),
            // Opción Configuración con su ícono y su nombre.
            ListTile(
              // Ícono de engranaje a la izquierda.
              leading: const Icon(Icons.settings),
              // Nombre de la opción.
              title: const Text('Configuración'),
              // Al tocar la opción, cierra el menú.
              onTap: () => Navigator.pop(context),
            ),
            // Opción Cerrar sesión con su ícono y su nombre.
            ListTile(
              // Ícono de salida a la izquierda.
              leading: const Icon(Icons.logout),
              // Nombre de la opción.
              title: const Text('Cerrar sesión'),
              // Al tocar la opción, cierra el menú y regresa a la pantalla Login.
              onTap: () {
                // Cierra el Drawer.
                Navigator.pop(context);
                // Regresa a la pantalla anterior (Login).
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      // Cuerpo de la pantalla con el texto de bienvenida.
      body: const Center(
        // Texto de bienvenida centrado.
        child: Text('¡Bienvenido a la aplicación!'),
      ),
    );
  }
}