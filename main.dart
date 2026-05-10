import 'package:flutter/material.dart';

void main() {
  runApp(const principal()); // Cambiado para llamar a la clase principal
}

// Clase renombrada a 'principal' según los videos de guía
class principal extends StatelessWidget {
  const principal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SebasCORP Curriculum',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Inicio(),
    );
  }
}

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  // --- TUS DATOS ---
  final List infoPer = [
    {"informacion": "Sebastian Ramos Martinez", "campo": "Nombre"},
    {"informacion": "s0597811@gmail.com", "campo": "Correo Electrónico"},
    {"informacion": "3115747676", "campo": "Número de Celular"},
  ];

  final List estudios = [
    {"informacion": "Bachiller Académico", "campo": "Nivel Educativo"},
    {
      "informacion": "Tecnología en Instrumentación Industrial",
      "campo": "En formación",
    },
  ];

  final List habilidades = [
    {"informacion": "Trabajo en Equipo", "campo": ""},
    {"informacion": "Comunicación Asertiva", "campo": ""},
    {"informacion": "Resolución de Problemas", "campo": ""},
  ];

  final List intereses = [
    {"informacion": "Electrónica y Robótica", "campo": ""},
    {"informacion": "Desarrollo de Software", "campo": ""},
    {"informacion": "Automatización Industrial", "campo": ""},
  ];

  void _abrirHojaDeDatos(String titulo, List listaDeDatos) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            title: Text(titulo),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          body: ListView.builder(
            itemCount: listaDeDatos.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const Icon(Icons.check_box, color: Colors.blue),
                title: Text(listaDeDatos[index]["informacion"]),
                subtitle: listaDeDatos[index]["campo"] != ""
                    ? Text(listaDeDatos[index]["campo"])
                    : null,
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SebasCORP"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              accountName: Text(
                "Menú",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              accountEmail: Text("Curriculum"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.blue),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.blue),
              title: const Text("Inicio"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.blue),
              title: const Text("Información personal"),
              onTap: () {
                Navigator.pop(context);
                _abrirHojaDeDatos("Información Personal", infoPer);
              },
            ),
            ListTile(
              leading: const Icon(Icons.school, color: Colors.blue),
              title: const Text("Estudios"),
              onTap: () {
                Navigator.pop(context);
                _abrirHojaDeDatos("Estudios Realizados", estudios);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.blue),
              title: const Text("Intereses"),
              onTap: () {
                Navigator.pop(context);
                _abrirHojaDeDatos("Intereses", intereses);
              },
            ),
            ListTile(
              leading: const Icon(Icons.star, color: Colors.blue),
              title: const Text("Habilidades"),
              onTap: () {
                Navigator.pop(context);
                _abrirHojaDeDatos("Habilidades", habilidades);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFE1D5F5),
              child: Icon(Icons.person, size: 80, color: Color(0xFF5D31B0)),
            ),
            const SizedBox(height: 20),
            const Text(
              "Sebastian Ramos Martinez",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Aprendiz SENA - Instrumentación Industrial",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
