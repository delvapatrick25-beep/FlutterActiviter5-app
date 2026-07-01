import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:activite5/services/database_manager.dart';
import 'package:activite5/modele/redacteur.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('Création de la base et insert/read/update/delete', () async {
    final manager = DatabaseManager();
    final db = await manager.database;

    expect(db.isOpen, true);

    final tables = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='redacteurs'",
    );
    expect(tables.length, 1);

    final id = await manager.insertRedacteur(
      Redacteur.withoutId(
        nom: 'Dupont',
        prenom: 'Jean',
        email: 'jean.dupont@email.com',
      ),
    );
    expect(id, greaterThan(0));

    final list = await manager.getAllRedacteurs();
    expect(list.length, 1);
    expect(list.first.nom, 'Dupont');

    await manager.updateRedacteur(
      Redacteur(
        id: id,
        nom: 'Dupont',
        prenom: 'Jean',
        email: 'jean.d@email.com',
      ),
    );

    final updated = await manager.getAllRedacteurs();
    expect(updated.first.email, 'jean.d@email.com');

    await manager.deleteRedacteur(id);
    final afterDelete = await manager.getAllRedacteurs();
    expect(afterDelete.length, 0);

    await db.close();
  });
}
