import 'package:flutter/material.dart';
import 'screens/inicio_de_sesion.dart';
import 'screens/crear_cuenta.dart';
import 'screens/recuperar_contrasena.dart';
import 'screens/clientes.dart';
import 'screens/prestador.dart';
import 'screens/catalogo.dart';
import 'screens/mis_solicitudes.dart';
import 'screens/nueva_solicitud.dart';

void main() {
  runApp(const SerofApp());
}

class SerofApp extends StatelessWidget {
  const SerofApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SEROF APP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Color Psychology:
        // Blue represents trust, security, and professionalism.
        // White/Light Gray backgrounds represent cleanliness and clarity.
        primaryColor: const Color(0xFF0088FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0088FF),
          primary: const Color(0xFF0088FF),
          secondary: const Color(0xFF4ADE80), // Green for success/actions
          surface: const Color(0xFFF4F9FF),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F9FF),
        fontFamily: 'Inter', // A modern, clean typography
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Kanit', fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          displayMedium: TextStyle(fontFamily: 'Kanit', fontWeight: FontWeight.bold, color: Color(0xFF111827)),
          bodyLarge: TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280)),
          bodyMedium: TextStyle(fontFamily: 'Inter', color: Color(0xFF6B7280)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0088FF),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(
              fontSize: 20,
              fontFamily: 'Kanit',
              fontWeight: FontWeight.bold,
            )
          ),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const Scaffold(body: SingleChildScrollView(child: InicioDeSesion())),
        '/crear_cuenta': (context) => const Scaffold(body: SingleChildScrollView(child: CrearCuenta())),
        '/recuperar': (context) => const Scaffold(body: SingleChildScrollView(child: RecuperarContraseA())),
        '/home_cliente': (context) => const Scaffold(body: SingleChildScrollView(child: PantallaDeInicioCliente())),
        '/home_prestador': (context) => const Scaffold(body: SingleChildScrollView(child: PantallaDeInicioPrestador())),
        '/catalogo': (context) => const Scaffold(body: SingleChildScrollView(child: CatalogoDeServicios())),
        '/mis_solicitudes': (context) => const Scaffold(body: SingleChildScrollView(child: MisSolicitudes())),
        '/nueva_solicitud': (context) => const Scaffold(body: SingleChildScrollView(child: NuevaSolicitud())),
      },
    );
  }
}
