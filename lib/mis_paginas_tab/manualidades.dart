import 'package:flutter/material.dart';

class ManualidadesPage extends StatelessWidget {
  const ManualidadesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarCometa(),
      body: contenido(
        'MANUALIDADES',
        'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/manualidades.png',
      ),
      bottomNavigationBar: navBar(context, 4),
    );
  }
}
PreferredSizeWidget appBarCometa() {
  return AppBar(
    backgroundColor: const Color(0xFF0D47A1),
    centerTitle: true,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.network(
            'https://raw.githubusercontent.com/Alvarado-Ingrid-0456/Imagenes-para-Flutter-6to-I-Fecha-11-Feb-2026/refs/heads/main/logo.jpg',
            height: 30,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Papelería Cometa',
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  );
}

Widget contenido(String titulo, String imagen) {
  return Container(
    width: double.infinity,
    color: const Color(0xFFF3E5F5),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontSize: 22,
            color: Colors.purple,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Image.network(
          imagen,
          width: 200,
          height: 200,
        ),
      ],
    ),
  );
}

BottomNavigationBar navBar(BuildContext context, int indexActual) {
  final rutas = [
    '/impresiones',
    '/utiles',
    '/sucursales',
    '/arte',
    '/manualidades'
  ];

  return BottomNavigationBar(
    currentIndex: indexActual,
    onTap: (index) {
      Navigator.pushReplacementNamed(context, rutas[index]);
    },
    backgroundColor: const Color(0xFF0D47A1),
    selectedItemColor: Colors.purple,
    unselectedItemColor: Colors.white,
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.print), label: 'Impresiones'),
      BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Útiles'),
      BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Sucursales'),
      BottomNavigationBarItem(icon: Icon(Icons.palette), label: 'Arte'),
      BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Manualidades'),
    ],
  );
}