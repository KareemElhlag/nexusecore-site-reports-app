// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $LocalDraftRowsTable extends LocalDraftRows
    with TableInfo<$LocalDraftRowsTable, StoredDraft> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalDraftRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedMeta = const VerificationMeta(
    'updated',
  );
  @override
  late final GeneratedColumn<int> updated = GeneratedColumn<int>(
    'updated',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [scope, localId, payload, updated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_draft_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoredDraft> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('updated')) {
      context.handle(
        _updatedMeta,
        updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scope, localId};
  @override
  StoredDraft map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoredDraft(
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      updated: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated'],
      )!,
    );
  }

  @override
  $LocalDraftRowsTable createAlias(String alias) {
    return $LocalDraftRowsTable(attachedDatabase, alias);
  }
}

class StoredDraft extends DataClass implements Insertable<StoredDraft> {
  final String scope;
  final String localId;
  final String payload;
  final int updated;
  const StoredDraft({
    required this.scope,
    required this.localId,
    required this.payload,
    required this.updated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scope'] = Variable<String>(scope);
    map['local_id'] = Variable<String>(localId);
    map['payload'] = Variable<String>(payload);
    map['updated'] = Variable<int>(updated);
    return map;
  }

  LocalDraftRowsCompanion toCompanion(bool nullToAbsent) {
    return LocalDraftRowsCompanion(
      scope: Value(scope),
      localId: Value(localId),
      payload: Value(payload),
      updated: Value(updated),
    );
  }

  factory StoredDraft.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoredDraft(
      scope: serializer.fromJson<String>(json['scope']),
      localId: serializer.fromJson<String>(json['localId']),
      payload: serializer.fromJson<String>(json['payload']),
      updated: serializer.fromJson<int>(json['updated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scope': serializer.toJson<String>(scope),
      'localId': serializer.toJson<String>(localId),
      'payload': serializer.toJson<String>(payload),
      'updated': serializer.toJson<int>(updated),
    };
  }

  StoredDraft copyWith({
    String? scope,
    String? localId,
    String? payload,
    int? updated,
  }) => StoredDraft(
    scope: scope ?? this.scope,
    localId: localId ?? this.localId,
    payload: payload ?? this.payload,
    updated: updated ?? this.updated,
  );
  StoredDraft copyWithCompanion(LocalDraftRowsCompanion data) {
    return StoredDraft(
      scope: data.scope.present ? data.scope.value : this.scope,
      localId: data.localId.present ? data.localId.value : this.localId,
      payload: data.payload.present ? data.payload.value : this.payload,
      updated: data.updated.present ? data.updated.value : this.updated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoredDraft(')
          ..write('scope: $scope, ')
          ..write('localId: $localId, ')
          ..write('payload: $payload, ')
          ..write('updated: $updated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(scope, localId, payload, updated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoredDraft &&
          other.scope == this.scope &&
          other.localId == this.localId &&
          other.payload == this.payload &&
          other.updated == this.updated);
}

class LocalDraftRowsCompanion extends UpdateCompanion<StoredDraft> {
  final Value<String> scope;
  final Value<String> localId;
  final Value<String> payload;
  final Value<int> updated;
  final Value<int> rowid;
  const LocalDraftRowsCompanion({
    this.scope = const Value.absent(),
    this.localId = const Value.absent(),
    this.payload = const Value.absent(),
    this.updated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalDraftRowsCompanion.insert({
    required String scope,
    required String localId,
    required String payload,
    required int updated,
    this.rowid = const Value.absent(),
  }) : scope = Value(scope),
       localId = Value(localId),
       payload = Value(payload),
       updated = Value(updated);
  static Insertable<StoredDraft> custom({
    Expression<String>? scope,
    Expression<String>? localId,
    Expression<String>? payload,
    Expression<int>? updated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scope != null) 'scope': scope,
      if (localId != null) 'local_id': localId,
      if (payload != null) 'payload': payload,
      if (updated != null) 'updated': updated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalDraftRowsCompanion copyWith({
    Value<String>? scope,
    Value<String>? localId,
    Value<String>? payload,
    Value<int>? updated,
    Value<int>? rowid,
  }) {
    return LocalDraftRowsCompanion(
      scope: scope ?? this.scope,
      localId: localId ?? this.localId,
      payload: payload ?? this.payload,
      updated: updated ?? this.updated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (updated.present) {
      map['updated'] = Variable<int>(updated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalDraftRowsCompanion(')
          ..write('scope: $scope, ')
          ..write('localId: $localId, ')
          ..write('payload: $payload, ')
          ..write('updated: $updated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalPhotoRowsTable extends LocalPhotoRows
    with TableInfo<$LocalPhotoRowsTable, StoredPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalPhotoRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localIdMeta = const VerificationMeta(
    'localId',
  );
  @override
  late final GeneratedColumn<String> localId = GeneratedColumn<String>(
    'local_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _photoIdMeta = const VerificationMeta(
    'photoId',
  );
  @override
  late final GeneratedColumn<String> photoId = GeneratedColumn<String>(
    'photo_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeMeta = const VerificationMeta('mime');
  @override
  late final GeneratedColumn<String> mime = GeneratedColumn<String>(
    'mime',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bytesMeta = const VerificationMeta('bytes');
  @override
  late final GeneratedColumn<Uint8List> bytes = GeneratedColumn<Uint8List>(
    'bytes',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    scope,
    localId,
    photoId,
    name,
    mime,
    bytes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_photo_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoredPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('local_id')) {
      context.handle(
        _localIdMeta,
        localId.isAcceptableOrUnknown(data['local_id']!, _localIdMeta),
      );
    } else if (isInserting) {
      context.missing(_localIdMeta);
    }
    if (data.containsKey('photo_id')) {
      context.handle(
        _photoIdMeta,
        photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_photoIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('mime')) {
      context.handle(
        _mimeMeta,
        mime.isAcceptableOrUnknown(data['mime']!, _mimeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeMeta);
    }
    if (data.containsKey('bytes')) {
      context.handle(
        _bytesMeta,
        bytes.isAcceptableOrUnknown(data['bytes']!, _bytesMeta),
      );
    } else if (isInserting) {
      context.missing(_bytesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scope, localId, photoId};
  @override
  StoredPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoredPhoto(
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      localId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_id'],
      )!,
      photoId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      mime: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime'],
      )!,
      bytes: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}bytes'],
      )!,
    );
  }

  @override
  $LocalPhotoRowsTable createAlias(String alias) {
    return $LocalPhotoRowsTable(attachedDatabase, alias);
  }
}

class StoredPhoto extends DataClass implements Insertable<StoredPhoto> {
  final String scope;
  final String localId;
  final String photoId;
  final String name;
  final String mime;
  final Uint8List bytes;
  const StoredPhoto({
    required this.scope,
    required this.localId,
    required this.photoId,
    required this.name,
    required this.mime,
    required this.bytes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scope'] = Variable<String>(scope);
    map['local_id'] = Variable<String>(localId);
    map['photo_id'] = Variable<String>(photoId);
    map['name'] = Variable<String>(name);
    map['mime'] = Variable<String>(mime);
    map['bytes'] = Variable<Uint8List>(bytes);
    return map;
  }

  LocalPhotoRowsCompanion toCompanion(bool nullToAbsent) {
    return LocalPhotoRowsCompanion(
      scope: Value(scope),
      localId: Value(localId),
      photoId: Value(photoId),
      name: Value(name),
      mime: Value(mime),
      bytes: Value(bytes),
    );
  }

  factory StoredPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoredPhoto(
      scope: serializer.fromJson<String>(json['scope']),
      localId: serializer.fromJson<String>(json['localId']),
      photoId: serializer.fromJson<String>(json['photoId']),
      name: serializer.fromJson<String>(json['name']),
      mime: serializer.fromJson<String>(json['mime']),
      bytes: serializer.fromJson<Uint8List>(json['bytes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scope': serializer.toJson<String>(scope),
      'localId': serializer.toJson<String>(localId),
      'photoId': serializer.toJson<String>(photoId),
      'name': serializer.toJson<String>(name),
      'mime': serializer.toJson<String>(mime),
      'bytes': serializer.toJson<Uint8List>(bytes),
    };
  }

  StoredPhoto copyWith({
    String? scope,
    String? localId,
    String? photoId,
    String? name,
    String? mime,
    Uint8List? bytes,
  }) => StoredPhoto(
    scope: scope ?? this.scope,
    localId: localId ?? this.localId,
    photoId: photoId ?? this.photoId,
    name: name ?? this.name,
    mime: mime ?? this.mime,
    bytes: bytes ?? this.bytes,
  );
  StoredPhoto copyWithCompanion(LocalPhotoRowsCompanion data) {
    return StoredPhoto(
      scope: data.scope.present ? data.scope.value : this.scope,
      localId: data.localId.present ? data.localId.value : this.localId,
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
      name: data.name.present ? data.name.value : this.name,
      mime: data.mime.present ? data.mime.value : this.mime,
      bytes: data.bytes.present ? data.bytes.value : this.bytes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoredPhoto(')
          ..write('scope: $scope, ')
          ..write('localId: $localId, ')
          ..write('photoId: $photoId, ')
          ..write('name: $name, ')
          ..write('mime: $mime, ')
          ..write('bytes: $bytes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    scope,
    localId,
    photoId,
    name,
    mime,
    $driftBlobEquality.hash(bytes),
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoredPhoto &&
          other.scope == this.scope &&
          other.localId == this.localId &&
          other.photoId == this.photoId &&
          other.name == this.name &&
          other.mime == this.mime &&
          $driftBlobEquality.equals(other.bytes, this.bytes));
}

class LocalPhotoRowsCompanion extends UpdateCompanion<StoredPhoto> {
  final Value<String> scope;
  final Value<String> localId;
  final Value<String> photoId;
  final Value<String> name;
  final Value<String> mime;
  final Value<Uint8List> bytes;
  final Value<int> rowid;
  const LocalPhotoRowsCompanion({
    this.scope = const Value.absent(),
    this.localId = const Value.absent(),
    this.photoId = const Value.absent(),
    this.name = const Value.absent(),
    this.mime = const Value.absent(),
    this.bytes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalPhotoRowsCompanion.insert({
    required String scope,
    required String localId,
    required String photoId,
    required String name,
    required String mime,
    required Uint8List bytes,
    this.rowid = const Value.absent(),
  }) : scope = Value(scope),
       localId = Value(localId),
       photoId = Value(photoId),
       name = Value(name),
       mime = Value(mime),
       bytes = Value(bytes);
  static Insertable<StoredPhoto> custom({
    Expression<String>? scope,
    Expression<String>? localId,
    Expression<String>? photoId,
    Expression<String>? name,
    Expression<String>? mime,
    Expression<Uint8List>? bytes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scope != null) 'scope': scope,
      if (localId != null) 'local_id': localId,
      if (photoId != null) 'photo_id': photoId,
      if (name != null) 'name': name,
      if (mime != null) 'mime': mime,
      if (bytes != null) 'bytes': bytes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalPhotoRowsCompanion copyWith({
    Value<String>? scope,
    Value<String>? localId,
    Value<String>? photoId,
    Value<String>? name,
    Value<String>? mime,
    Value<Uint8List>? bytes,
    Value<int>? rowid,
  }) {
    return LocalPhotoRowsCompanion(
      scope: scope ?? this.scope,
      localId: localId ?? this.localId,
      photoId: photoId ?? this.photoId,
      name: name ?? this.name,
      mime: mime ?? this.mime,
      bytes: bytes ?? this.bytes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (localId.present) {
      map['local_id'] = Variable<String>(localId.value);
    }
    if (photoId.present) {
      map['photo_id'] = Variable<String>(photoId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (mime.present) {
      map['mime'] = Variable<String>(mime.value);
    }
    if (bytes.present) {
      map['bytes'] = Variable<Uint8List>(bytes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalPhotoRowsCompanion(')
          ..write('scope: $scope, ')
          ..write('localId: $localId, ')
          ..write('photoId: $photoId, ')
          ..write('name: $name, ')
          ..write('mime: $mime, ')
          ..write('bytes: $bytes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LookupRowsTable extends LookupRows
    with TableInfo<$LookupRowsTable, StoredLookup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LookupRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
    'scope',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [scope, key, payload];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lookup_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoredLookup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('scope')) {
      context.handle(
        _scopeMeta,
        scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta),
      );
    } else if (isInserting) {
      context.missing(_scopeMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {scope, key};
  @override
  StoredLookup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoredLookup(
      scope: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scope'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
    );
  }

  @override
  $LookupRowsTable createAlias(String alias) {
    return $LookupRowsTable(attachedDatabase, alias);
  }
}

class StoredLookup extends DataClass implements Insertable<StoredLookup> {
  final String scope;
  final String key;
  final String payload;
  const StoredLookup({
    required this.scope,
    required this.key,
    required this.payload,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['scope'] = Variable<String>(scope);
    map['key'] = Variable<String>(key);
    map['payload'] = Variable<String>(payload);
    return map;
  }

  LookupRowsCompanion toCompanion(bool nullToAbsent) {
    return LookupRowsCompanion(
      scope: Value(scope),
      key: Value(key),
      payload: Value(payload),
    );
  }

  factory StoredLookup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoredLookup(
      scope: serializer.fromJson<String>(json['scope']),
      key: serializer.fromJson<String>(json['key']),
      payload: serializer.fromJson<String>(json['payload']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'scope': serializer.toJson<String>(scope),
      'key': serializer.toJson<String>(key),
      'payload': serializer.toJson<String>(payload),
    };
  }

  StoredLookup copyWith({String? scope, String? key, String? payload}) =>
      StoredLookup(
        scope: scope ?? this.scope,
        key: key ?? this.key,
        payload: payload ?? this.payload,
      );
  StoredLookup copyWithCompanion(LookupRowsCompanion data) {
    return StoredLookup(
      scope: data.scope.present ? data.scope.value : this.scope,
      key: data.key.present ? data.key.value : this.key,
      payload: data.payload.present ? data.payload.value : this.payload,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoredLookup(')
          ..write('scope: $scope, ')
          ..write('key: $key, ')
          ..write('payload: $payload')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(scope, key, payload);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoredLookup &&
          other.scope == this.scope &&
          other.key == this.key &&
          other.payload == this.payload);
}

class LookupRowsCompanion extends UpdateCompanion<StoredLookup> {
  final Value<String> scope;
  final Value<String> key;
  final Value<String> payload;
  final Value<int> rowid;
  const LookupRowsCompanion({
    this.scope = const Value.absent(),
    this.key = const Value.absent(),
    this.payload = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LookupRowsCompanion.insert({
    required String scope,
    required String key,
    required String payload,
    this.rowid = const Value.absent(),
  }) : scope = Value(scope),
       key = Value(key),
       payload = Value(payload);
  static Insertable<StoredLookup> custom({
    Expression<String>? scope,
    Expression<String>? key,
    Expression<String>? payload,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (scope != null) 'scope': scope,
      if (key != null) 'key': key,
      if (payload != null) 'payload': payload,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LookupRowsCompanion copyWith({
    Value<String>? scope,
    Value<String>? key,
    Value<String>? payload,
    Value<int>? rowid,
  }) {
    return LookupRowsCompanion(
      scope: scope ?? this.scope,
      key: key ?? this.key,
      payload: payload ?? this.payload,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupRowsCompanion(')
          ..write('scope: $scope, ')
          ..write('key: $key, ')
          ..write('payload: $payload, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$ReportsDatabase extends GeneratedDatabase {
  _$ReportsDatabase(QueryExecutor e) : super(e);
  $ReportsDatabaseManager get managers => $ReportsDatabaseManager(this);
  late final $LocalDraftRowsTable localDraftRows = $LocalDraftRowsTable(this);
  late final $LocalPhotoRowsTable localPhotoRows = $LocalPhotoRowsTable(this);
  late final $LookupRowsTable lookupRows = $LookupRowsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localDraftRows,
    localPhotoRows,
    lookupRows,
  ];
}

typedef $$LocalDraftRowsTableCreateCompanionBuilder =
    LocalDraftRowsCompanion Function({
      required String scope,
      required String localId,
      required String payload,
      required int updated,
      Value<int> rowid,
    });
typedef $$LocalDraftRowsTableUpdateCompanionBuilder =
    LocalDraftRowsCompanion Function({
      Value<String> scope,
      Value<String> localId,
      Value<String> payload,
      Value<int> updated,
      Value<int> rowid,
    });

class $$LocalDraftRowsTableFilterComposer
    extends Composer<_$ReportsDatabase, $LocalDraftRowsTable> {
  $$LocalDraftRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updated => $composableBuilder(
    column: $table.updated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalDraftRowsTableOrderingComposer
    extends Composer<_$ReportsDatabase, $LocalDraftRowsTable> {
  $$LocalDraftRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updated => $composableBuilder(
    column: $table.updated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalDraftRowsTableAnnotationComposer
    extends Composer<_$ReportsDatabase, $LocalDraftRowsTable> {
  $$LocalDraftRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<int> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);
}

class $$LocalDraftRowsTableTableManager
    extends
        RootTableManager<
          _$ReportsDatabase,
          $LocalDraftRowsTable,
          StoredDraft,
          $$LocalDraftRowsTableFilterComposer,
          $$LocalDraftRowsTableOrderingComposer,
          $$LocalDraftRowsTableAnnotationComposer,
          $$LocalDraftRowsTableCreateCompanionBuilder,
          $$LocalDraftRowsTableUpdateCompanionBuilder,
          (
            StoredDraft,
            BaseReferences<
              _$ReportsDatabase,
              $LocalDraftRowsTable,
              StoredDraft
            >,
          ),
          StoredDraft,
          PrefetchHooks Function()
        > {
  $$LocalDraftRowsTableTableManager(
    _$ReportsDatabase db,
    $LocalDraftRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalDraftRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalDraftRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalDraftRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scope = const Value.absent(),
                Value<String> localId = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> updated = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalDraftRowsCompanion(
                scope: scope,
                localId: localId,
                payload: payload,
                updated: updated,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scope,
                required String localId,
                required String payload,
                required int updated,
                Value<int> rowid = const Value.absent(),
              }) => LocalDraftRowsCompanion.insert(
                scope: scope,
                localId: localId,
                payload: payload,
                updated: updated,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalDraftRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$ReportsDatabase,
      $LocalDraftRowsTable,
      StoredDraft,
      $$LocalDraftRowsTableFilterComposer,
      $$LocalDraftRowsTableOrderingComposer,
      $$LocalDraftRowsTableAnnotationComposer,
      $$LocalDraftRowsTableCreateCompanionBuilder,
      $$LocalDraftRowsTableUpdateCompanionBuilder,
      (
        StoredDraft,
        BaseReferences<_$ReportsDatabase, $LocalDraftRowsTable, StoredDraft>,
      ),
      StoredDraft,
      PrefetchHooks Function()
    >;
typedef $$LocalPhotoRowsTableCreateCompanionBuilder =
    LocalPhotoRowsCompanion Function({
      required String scope,
      required String localId,
      required String photoId,
      required String name,
      required String mime,
      required Uint8List bytes,
      Value<int> rowid,
    });
typedef $$LocalPhotoRowsTableUpdateCompanionBuilder =
    LocalPhotoRowsCompanion Function({
      Value<String> scope,
      Value<String> localId,
      Value<String> photoId,
      Value<String> name,
      Value<String> mime,
      Value<Uint8List> bytes,
      Value<int> rowid,
    });

class $$LocalPhotoRowsTableFilterComposer
    extends Composer<_$ReportsDatabase, $LocalPhotoRowsTable> {
  $$LocalPhotoRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoId => $composableBuilder(
    column: $table.photoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalPhotoRowsTableOrderingComposer
    extends Composer<_$ReportsDatabase, $LocalPhotoRowsTable> {
  $$LocalPhotoRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localId => $composableBuilder(
    column: $table.localId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoId => $composableBuilder(
    column: $table.photoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mime => $composableBuilder(
    column: $table.mime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get bytes => $composableBuilder(
    column: $table.bytes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalPhotoRowsTableAnnotationComposer
    extends Composer<_$ReportsDatabase, $LocalPhotoRowsTable> {
  $$LocalPhotoRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get localId =>
      $composableBuilder(column: $table.localId, builder: (column) => column);

  GeneratedColumn<String> get photoId =>
      $composableBuilder(column: $table.photoId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get mime =>
      $composableBuilder(column: $table.mime, builder: (column) => column);

  GeneratedColumn<Uint8List> get bytes =>
      $composableBuilder(column: $table.bytes, builder: (column) => column);
}

class $$LocalPhotoRowsTableTableManager
    extends
        RootTableManager<
          _$ReportsDatabase,
          $LocalPhotoRowsTable,
          StoredPhoto,
          $$LocalPhotoRowsTableFilterComposer,
          $$LocalPhotoRowsTableOrderingComposer,
          $$LocalPhotoRowsTableAnnotationComposer,
          $$LocalPhotoRowsTableCreateCompanionBuilder,
          $$LocalPhotoRowsTableUpdateCompanionBuilder,
          (
            StoredPhoto,
            BaseReferences<
              _$ReportsDatabase,
              $LocalPhotoRowsTable,
              StoredPhoto
            >,
          ),
          StoredPhoto,
          PrefetchHooks Function()
        > {
  $$LocalPhotoRowsTableTableManager(
    _$ReportsDatabase db,
    $LocalPhotoRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalPhotoRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalPhotoRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalPhotoRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scope = const Value.absent(),
                Value<String> localId = const Value.absent(),
                Value<String> photoId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> mime = const Value.absent(),
                Value<Uint8List> bytes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalPhotoRowsCompanion(
                scope: scope,
                localId: localId,
                photoId: photoId,
                name: name,
                mime: mime,
                bytes: bytes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scope,
                required String localId,
                required String photoId,
                required String name,
                required String mime,
                required Uint8List bytes,
                Value<int> rowid = const Value.absent(),
              }) => LocalPhotoRowsCompanion.insert(
                scope: scope,
                localId: localId,
                photoId: photoId,
                name: name,
                mime: mime,
                bytes: bytes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalPhotoRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$ReportsDatabase,
      $LocalPhotoRowsTable,
      StoredPhoto,
      $$LocalPhotoRowsTableFilterComposer,
      $$LocalPhotoRowsTableOrderingComposer,
      $$LocalPhotoRowsTableAnnotationComposer,
      $$LocalPhotoRowsTableCreateCompanionBuilder,
      $$LocalPhotoRowsTableUpdateCompanionBuilder,
      (
        StoredPhoto,
        BaseReferences<_$ReportsDatabase, $LocalPhotoRowsTable, StoredPhoto>,
      ),
      StoredPhoto,
      PrefetchHooks Function()
    >;
typedef $$LookupRowsTableCreateCompanionBuilder =
    LookupRowsCompanion Function({
      required String scope,
      required String key,
      required String payload,
      Value<int> rowid,
    });
typedef $$LookupRowsTableUpdateCompanionBuilder =
    LookupRowsCompanion Function({
      Value<String> scope,
      Value<String> key,
      Value<String> payload,
      Value<int> rowid,
    });

class $$LookupRowsTableFilterComposer
    extends Composer<_$ReportsDatabase, $LookupRowsTable> {
  $$LookupRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LookupRowsTableOrderingComposer
    extends Composer<_$ReportsDatabase, $LookupRowsTable> {
  $$LookupRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get scope => $composableBuilder(
    column: $table.scope,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LookupRowsTableAnnotationComposer
    extends Composer<_$ReportsDatabase, $LookupRowsTable> {
  $$LookupRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);
}

class $$LookupRowsTableTableManager
    extends
        RootTableManager<
          _$ReportsDatabase,
          $LookupRowsTable,
          StoredLookup,
          $$LookupRowsTableFilterComposer,
          $$LookupRowsTableOrderingComposer,
          $$LookupRowsTableAnnotationComposer,
          $$LookupRowsTableCreateCompanionBuilder,
          $$LookupRowsTableUpdateCompanionBuilder,
          (
            StoredLookup,
            BaseReferences<_$ReportsDatabase, $LookupRowsTable, StoredLookup>,
          ),
          StoredLookup,
          PrefetchHooks Function()
        > {
  $$LookupRowsTableTableManager(_$ReportsDatabase db, $LookupRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LookupRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LookupRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LookupRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> scope = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LookupRowsCompanion(
                scope: scope,
                key: key,
                payload: payload,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String scope,
                required String key,
                required String payload,
                Value<int> rowid = const Value.absent(),
              }) => LookupRowsCompanion.insert(
                scope: scope,
                key: key,
                payload: payload,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LookupRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$ReportsDatabase,
      $LookupRowsTable,
      StoredLookup,
      $$LookupRowsTableFilterComposer,
      $$LookupRowsTableOrderingComposer,
      $$LookupRowsTableAnnotationComposer,
      $$LookupRowsTableCreateCompanionBuilder,
      $$LookupRowsTableUpdateCompanionBuilder,
      (
        StoredLookup,
        BaseReferences<_$ReportsDatabase, $LookupRowsTable, StoredLookup>,
      ),
      StoredLookup,
      PrefetchHooks Function()
    >;

class $ReportsDatabaseManager {
  final _$ReportsDatabase _db;
  $ReportsDatabaseManager(this._db);
  $$LocalDraftRowsTableTableManager get localDraftRows =>
      $$LocalDraftRowsTableTableManager(_db, _db.localDraftRows);
  $$LocalPhotoRowsTableTableManager get localPhotoRows =>
      $$LocalPhotoRowsTableTableManager(_db, _db.localPhotoRows);
  $$LookupRowsTableTableManager get lookupRows =>
      $$LookupRowsTableTableManager(_db, _db.lookupRows);
}
