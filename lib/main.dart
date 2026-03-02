import 'package:flutter/material.dart';
import 'mispantallas/login_poplas.dart';
import 'mispantallas/detalle_evento.dart';
import 'mispantallas/lista_servicios.dart';
// ... tus otros imports

void main() => runApp(const EventosPoplasApp());

class EventosPoplasApp extends StatelessWidget {
  const EventosPoplasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/login', // Iniciamos con la nueva pantalla de login
      routes: {
        '/login': (context) => const LoginPoplas(),
        '/detalle': (context) => const DetalleEventoPage(),
        '/lista': (context) => const ListaServiciosPage(),
        // ... el resto de tus rutas
      },
    );
  }
}