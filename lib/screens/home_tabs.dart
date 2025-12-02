import 'package:flutter/material.dart';
import 'list_products.dart';

class HomeTabs extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // 3 pestañas
      child: Scaffold(
        appBar: AppBar(
          title: Text('Electrodomésticos'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Productos'),
              Tab(text: 'Ofertas'),
              Tab(text: 'Contacto'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ListProducts(),
            Center(child: Text('Ofertas especiales del mes')),
            Center(child: Text('Contáctanos: 0999999999')),
          ],
        ),
      ),
    );
  }
}