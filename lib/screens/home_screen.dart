import 'package:flutter/material.dart';
import 'package:contactos_app/models/contacto.dart';
import 'package:contactos_app/repository/contacto_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final ContactoRepository repository = ContactoRepository();

  List<Contacto> contactos = [];

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController telefonoController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    cargarContactos();
  }

  Future<void> cargarContactos() async {

    contactos = await repository.obtenerContactos();

    setState(() {});
  }

  Future<void> agregarContacto() async {

    Contacto nuevo = Contacto(
      nombre: nombreController.text,
      telefono: telefonoController.text,
    );

    await repository.insertarContacto(nuevo);

    nombreController.clear();
    telefonoController.clear();

    cargarContactos();
  }

  Future<void> eliminarContacto(int id) async {

    await repository.eliminarContacto(id);

    cargarContactos();
  }

  Future<void> editarContacto(Contacto contacto) async {

    nombreController.text = contacto.nombre;
    telefonoController.text = contacto.telefono;

    showDialog(
      context: context,
      builder: (_) {

        return AlertDialog(

          title: const Text("Editar contacto"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: nombreController,
                decoration:
                    const InputDecoration(labelText: 'Nombre'),
              ),

              TextField(
                controller: telefonoController,
                decoration:
                    const InputDecoration(labelText: 'Teléfono'),
              ),
            ],
          ),

          actions: [

            ElevatedButton(
              onPressed: () async {

                Contacto actualizado = Contacto(
                  id: contacto.id,
                  nombre: nombreController.text,
                  telefono: telefonoController.text,
                );

                await repository.actualizarContacto(actualizado);

                Navigator.pop(context);

                cargarContactos();
              },

              child: const Text("Actualizar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("CRUD SQLite"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: nombreController,
              decoration:
                  const InputDecoration(labelText: 'Nombre'),
            ),

            TextField(
              controller: telefonoController,
              decoration:
                  const InputDecoration(labelText: 'Teléfono'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: agregarContacto,
              child: const Text("Agregar Contacto"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(

                itemCount: contactos.length,

                itemBuilder: (context, index) {

                  Contacto contacto = contactos[index];

                  return Card(

                    child: ListTile(

                      title: Text(contacto.nombre),

                      subtitle: Text(contacto.telefono),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () =>
                                editarContacto(contacto),
                          ),

                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () =>
                                eliminarContacto(contacto.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}