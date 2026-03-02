import 'package:flutter/material.dart';

class LoginPoplas extends StatelessWidget {
  const LoginPoplas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 1. Encabezado Morado ÚNICAMENTE (Sin barra rosa)
          Container(
            color: Colors.deepPurple,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: SafeArea(
              child: Column(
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
            ),
          ),

          // 2. Cuerpo de la página
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                // Imagen central
                Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTyVkEQUkvyv0eiBZQLP0lpzxxId1fdMXIveQ&s",
                  height: 200,
                ),
                const Spacer(),
                
                // 3. Contenedor de Formulario (MÁS OSCURO para distinguir)
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    // Cambiado a shade400 para mayor contraste
                    color: Colors.grey.shade400, 
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(40), 
                      topRight: Radius.circular(40)
                    ),
                  ),
                  child: Column(
                    children: [
                      // Campo Usuario
                      TextField(
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          hintText: "Usuario",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      
                      // Campo Contraseña
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          hintText: "Contraseña",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      
                      // Fila de Registro e IR
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "REGISTRARSE",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87, // Un poco más oscuro
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pushNamed(context, '/detalle'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                            ),
                            child: const Text(
                              "IR",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}