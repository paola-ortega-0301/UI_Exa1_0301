import 'package:flutter/material.dart';
import '../widgets_compartidos.dart';

class ListaServiciosPage extends StatelessWidget {
  const ListaServiciosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomHeader(), // Usa el encabezado con barra rosa
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text("BUSCAR BANQUETES", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Escribe tu platillo...",
                    prefixIcon: const Icon(Icons.search, color: Colors.pinkAccent),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildRow("Omelette de Huevo", "112 Cal"),
                _buildRow("Ensalada Veggie", "175 Cal"),
                _buildRow("Corte de Carne", "580 Cal"),
                _buildRow("Tacos de Pollo", "310 Cal"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Botón Volver (Regresa a la Pag 2)
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context), 
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey), 
                    child: const Text("VOLVER"),
                  ),
                ),
                const SizedBox(width: 10),
                // Botón Scanear (Regresa a la Pag 1 y limpia el historial)
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false),
                    child: const Text("SCANEAR", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRow(String n, String c) {
    return ListTile(
      title: Text(n),
      trailing: Text(c, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
      shape: const Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
    );
  }
}