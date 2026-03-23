import 'package:flutter/material.dart';

import 'mis_paginas_tab/impresiones.dart';
import 'mis_paginas_tab/utiles.dart';
import 'mis_paginas_tab/sucursales.dart';
import 'mis_paginas_tab/arte.dart';
import 'mis_paginas_tab/manualidades.dart';

void main() {
  runApp(const CometaApp());
}

class CometaApp extends StatelessWidget {
  const CometaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Papelería Cometa',
      initialRoute: '/impresiones',
      routes: {
        '/impresiones': (context) => const ImpresionesPage(),
        '/utiles': (context) => const UtilesPage(),
        '/sucursales': (context) => const SucursalesPage(),
        '/arte': (context) => const ArtePage(),
        '/manualidades': (context) => const ManualidadesPage(),
      },
    );
  }
}