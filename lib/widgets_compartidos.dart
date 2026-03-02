import 'package:flutter/material.dart';

class CustomHeader extends StatelessWidget {
  final bool mostrarIconos;

  const CustomHeader({super.key, this.mostrarIconos = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Encabezado Morado (Identidad Visual)
        Container(
          color: Colors.deepPurple,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: SafeArea(
            bottom: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Spacer(),
                Column(
                  children: const [
                    Text(
                      "EVENTOS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                      ),
                    ),
                    Text(
                      "POPLAS",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                const Expanded(
                  child: Text(
                    "Paola Ortega 6J",
                    textAlign: TextAlign.end,
                    style: TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ),

        // 2. Barra Rosa (Navegación y Perfil)
        Container(
          color: Colors.pinkAccent.shade100,
          width: double.infinity,
          height: 55, // Altura fija para consistencia
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: mostrarIconos
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Icono de Usuario a la izquierda
                    const IconButton(
                      icon: Icon(Icons.person, color: Colors.black, size: 28),
                      onPressed: null, // Puedes agregar una ruta de perfil aquí
                    ),
                    
                    // Espacio central (puedes poner un buscador pequeño aquí luego)
                    const Spacer(),

                    // Icono de Carrito (opcional, lo mantengo por utilidad)
                    const Icon(Icons.shopping_cart, color: Colors.black, size: 24),
                    const SizedBox(width: 10),

                    // Icono de 3 rayitas (Menú Hamburguesa) a la derecha
                    Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(Icons.menu, color: Colors.black, size: 28),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      ),
                    ),
                  ],
                )
              : const SizedBox(), // Se mantiene vacío en la página de Inicio/Login
        ),
      ],
    );
  }
}