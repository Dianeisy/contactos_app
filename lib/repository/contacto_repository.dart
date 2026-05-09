import 'package:contactos_app/database/database_helper.dart';
import 'package:contactos_app/models/contacto.dart';

class ContactoRepository {

  // INSERT
  Future<int> insertarContacto(Contacto contacto) async {

    final db = await DatabaseHelper.database;

    return await db.insert(
      'contactos',
      contacto.toMap(),
    );
  }

  // READ
  Future<List<Contacto>> obtenerContactos() async {

    final db = await DatabaseHelper.database;

    final List<Map<String, dynamic>> maps =
        await db.query('contactos');

    return maps.map((e) => Contacto.fromMap(e)).toList();
  }

  // UPDATE
  Future<int> actualizarContacto(Contacto contacto) async {

    final db = await DatabaseHelper.database;

    return await db.update(
      'contactos',
      contacto.toMap(),
      where: 'id = ?',
      whereArgs: [contacto.id],
    );
  }

  // DELETE
  Future<int> eliminarContacto(int id) async {

    final db = await DatabaseHelper.database;

    return await db.delete(
      'contactos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}