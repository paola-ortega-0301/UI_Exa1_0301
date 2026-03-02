import 'package:flutter/material.dart';

class DetalleEventoPage extends StatelessWidget {
  const DetalleEventoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Encabezado Morado con iconos integrados (Sin barra rosa)
          Container(
            color: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.person, color: Colors.white, size: 28), // Icono User Izquierda
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text("EVENTOS", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 3)),
                      Text("POPLAS", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w300)),
                    ],
                  ),
                  const Icon(Icons.menu, color: Colors.white, size: 28), // Icono 3 Rayitas Derecha
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          const Text("DETALLE DEL SERVICIO", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 20),
          
          Container(
            height: 250,
            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipOval(child: Image.network("https://i.ytimg.com/vi/3ju7KhLKShw/hq720.jpg?sqp=-oaymwE7CK4FEIIDSFryq4qpAy0IARUAAAAAGAElAADIQj0AgKJD8AEB-AH-CYAC0AWKAgwIABABGH8gIygTMA8=&rs=AOn4CLBhAvaxNZouZo3OoC-0e7vIY2AVBQ", fit: BoxFit.cover)),
                const Positioned(top: 40, right: 10, child: Text("350\nCALORÍAS", textAlign: TextAlign.center, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold))),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(25),
              children: [
                _itemInfo("PLATILLO", "Corte de Res Premium"),
                _itemInfo("GUARNICIÓN", "Ensalada César"),
                _itemInfo("POSTRE", "Pastel de Chocolate"),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text("ATRÁS"))),
                    const SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        // BOTÓN SCANEAR (CONTINUAR) -> DIRIGE A PÁGINA 3
                        onPressed: () => Navigator.pushNamed(context, '/lista'), 
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                        child: const Text("SCANEAR", style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _itemInfo(String t, String v) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(t), Text(v, style: const TextStyle(fontWeight: FontWeight.bold))]),
          const Divider(),
        ],
      ),
    );
  }
}