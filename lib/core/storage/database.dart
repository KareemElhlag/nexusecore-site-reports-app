import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';
part 'database.g.dart';

@DataClassName('StoredDraft')
class LocalDraftRows extends Table {
  TextColumn get scope => text()();
  TextColumn get localId => text()();
  TextColumn get payload => text()();
  IntColumn get updated => integer()();
  @override
  Set<Column<Object>> get primaryKey => {scope, localId};
}

@DataClassName('StoredPhoto')
class LocalPhotoRows extends Table {
  TextColumn get scope => text()();
  TextColumn get localId => text()();
  TextColumn get photoId => text()();
  TextColumn get name => text()();
  TextColumn get mime => text()();
  BlobColumn get bytes => blob()();
  @override
  Set<Column<Object>> get primaryKey => {scope, localId, photoId};
}

@DataClassName('StoredLookup')
class LookupRows extends Table {
  TextColumn get scope => text()();
  TextColumn get key => text()();
  TextColumn get payload => text()();
  @override
  Set<Column<Object>> get primaryKey => {scope, key};
}

@DriftDatabase(tables: [LocalDraftRows, LocalPhotoRows, LookupRows])
@lazySingleton
class ReportsDatabase extends _$ReportsDatabase {
  ReportsDatabase()
    : this.connect(
        driftDatabase(
          name: 'nexuse_site_reports',
          web: DriftWebOptions(
            sqlite3Wasm: Uri.base.resolve('sqlite3.wasm'),
            driftWorker: Uri.base.resolve('drift_worker.js'),
            onResult: (result) {
              if (result.chosenImplementation.name == 'inMemory') {
                throw StateError('Persistent browser database unavailable');
              }
            },
          ),
        ),
      );
  ReportsDatabase.connect(super.e);
  @override
  int get schemaVersion => 1;
}
