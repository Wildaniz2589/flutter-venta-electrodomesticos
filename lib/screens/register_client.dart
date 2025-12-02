import 'package:flutter/material.dart';

class RegisterClient extends StatefulWidget {
  @override
  State<RegisterClient> createState() => _RegisterClientState();
}

class _RegisterClientState extends State<RegisterClient> {
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final ciudadCtrl = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registro de Cliente')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: cedulaCtrl,
                decoration: InputDecoration(labelText: 'Cédula'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese la cédula' : null,
              ),
              TextFormField(
                controller: nombreCtrl,
                decoration: InputDecoration(labelText: 'Nombre completo'),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Ingrese el nombre' : null,
              ),
              TextFormField(
                controller: direccionCtrl,
                decoration: InputDecoration(labelText: 'Dirección'),
              ),
              TextFormField(
                controller: telefonoCtrl,
                decoration: InputDecoration(labelText: 'Teléfono'),
              ),
              TextFormField(
                controller: ciudadCtrl,
                decoration: InputDecoration(labelText: 'Ciudad'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Cliente registrado correctamente')),
                    );
                  }
                },
                child: Text('Registrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}