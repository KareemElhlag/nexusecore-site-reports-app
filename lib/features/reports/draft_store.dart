import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../core/network/result.dart';
import '../../core/storage/database.dart';
import 'local_draft.dart';
import 'models.dart';

@lazySingleton
class DraftStore {
  DraftStore(this._db);
  final ReportsDatabase _db;

  LocalDraft _decode(StoredDraft row) =>
      LocalDraft.fromJson(jsonObject(jsonDecode(row.payload)));
  SimpleSelectStatement<LocalDraftRows, StoredDraft> _byScope(String scope) =>
      _db.select(_db.localDraftRows)
        ..where((r) => r.scope.equals(scope))
        ..orderBy([(r) => OrderingTerm.desc(r.updated)]);
  Future<List<LocalDraft>> list(String scope) async =>
      (await _byScope(scope).get()).map(_decode).toList();
  Stream<List<LocalDraft>> watch(String scope) =>
      _byScope(scope).watch().map((rows) => rows.map(_decode).toList());
  Future<LocalDraft?> get(String scope, String id) async {
    final row =
        await (_db.select(_db.localDraftRows)
              ..where((r) => r.scope.equals(scope) & r.localId.equals(id)))
            .getSingleOrNull();
    return row == null ? null : _decode(row);
  }

  Future<void> put(LocalDraft draft) => _db
      .into(_db.localDraftRows)
      .insertOnConflictUpdate(
        StoredDraft(
          scope: draft.scope,
          localId: draft.id,
          payload: jsonEncode(draft.toJson()),
          updated: draft.updated,
        ),
      );
  // Atomically claim an unchanged queued snapshot. Another browser tab cannot send the same step.
  Future<bool> claim(LocalDraft expected, LocalDraft marked) async {
    final count =
        await (_db.update(_db.localDraftRows)..where(
              (r) =>
                  r.scope.equals(expected.scope) &
                  r.localId.equals(expected.id) &
                  r.payload.equals(jsonEncode(expected.toJson())),
            ))
            .write(
              LocalDraftRowsCompanion(
                payload: Value(jsonEncode(marked.toJson())),
              ),
            );
    return count == 1;
  }

  Future<void> remove(String scope, String id) => _db.transaction(() async {
    await (_db.delete(
      _db.localPhotoRows,
    )..where((r) => r.scope.equals(scope) & r.localId.equals(id))).go();
    await (_db.delete(
      _db.localDraftRows,
    )..where((r) => r.scope.equals(scope) & r.localId.equals(id))).go();
  });
  Future<List<StoredPhoto>> photos(String scope, String id) =>
      (_db.select(_db.localPhotoRows)
            ..where((r) => r.scope.equals(scope) & r.localId.equals(id))
            ..orderBy([(r) => OrderingTerm.asc(r.photoId)]))
          .get();
  Future<void> addPhoto(
    LocalDraft value,
    String id,
    String name,
    String mime,
    Uint8List bytes,
  ) => _db.transaction(() async {
    final existing = await photos(value.scope, value.id);
    if (existing.length >= 10 ||
        existing.length + value.uploadedAttachmentIds.length >= 50) {
      throw const DeviceFailure(FailureKind.invalid);
    }
    await _db
        .into(_db.localPhotoRows)
        .insert(
          StoredPhoto(
            scope: value.scope,
            localId: value.id,
            photoId: id,
            name: name,
            mime: mime,
            bytes: bytes,
          ),
        );
    await put(value);
  });
  Future<void> clearPhoto(String scope, String id, String photoId) =>
      (_db.delete(_db.localPhotoRows)..where(
            (r) =>
                r.scope.equals(scope) &
                r.localId.equals(id) &
                r.photoId.equals(photoId),
          ))
          .go();
  Future<void> confirmPhoto(LocalDraft value, String photoId) =>
      _db.transaction(() async {
        await clearPhoto(value.scope, value.id, photoId);
        await put(value);
      });
  Future<void> cache(String scope, String key, Object? value) => _db
      .into(_db.lookupRows)
      .insertOnConflictUpdate(
        StoredLookup(scope: scope, key: key, payload: jsonEncode(value)),
      );
  Future<Object?> lookup(String scope, String key) async {
    final row =
        await (_db.select(_db.lookupRows)
              ..where((r) => r.scope.equals(scope) & r.key.equals(key)))
            .getSingleOrNull();
    return row == null ? null : jsonDecode(row.payload);
  }

  Future<List<NamedId>> cachedProjects(String scope) async =>
      jsonList(await lookup(scope, 'projects') ?? [], NamedId.fromJson);
  Future<NamedId?> cachedEngineer(String scope) async {
    final value = await lookup(scope, 'engineer');
    return value == null ? null : NamedId.fromJson(jsonObject(value));
  }
}
