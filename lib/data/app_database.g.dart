// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalSettingsTable extends LocalSettings
    with TableInfo<$LocalSettingsTable, LocalSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  LocalSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalSettingsTable createAlias(String alias) {
    return $LocalSettingsTable(attachedDatabase, alias);
  }
}

class LocalSetting extends DataClass implements Insertable<LocalSetting> {
  final String key;
  final String value;
  const LocalSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  LocalSettingsCompanion toCompanion(bool nullToAbsent) {
    return LocalSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory LocalSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  LocalSetting copyWith({String? key, String? value}) =>
      LocalSetting(key: key ?? this.key, value: value ?? this.value);
  LocalSetting copyWithCompanion(LocalSettingsCompanion data) {
    return LocalSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class LocalSettingsCompanion extends UpdateCompanion<LocalSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const LocalSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<LocalSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return LocalSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeopleTable extends People with TableInfo<$PeopleTable, Person> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeopleTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _systemIdMeta = const VerificationMeta(
    'systemId',
  );
  @override
  late final GeneratedColumn<String> systemId = GeneratedColumn<String>(
    'system_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _whatsappMeta = const VerificationMeta(
    'whatsapp',
  );
  @override
  late final GeneratedColumn<bool> whatsapp = GeneratedColumn<bool>(
    'whatsapp',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("whatsapp" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Importance?, int> importance =
      GeneratedColumn<int>(
        'importance',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      ).withConverter<Importance?>($PeopleTable.$converterimportancen);
  static const VerificationMeta _pausedUntilMeta = const VerificationMeta(
    'pausedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> pausedUntil = GeneratedColumn<DateTime>(
    'paused_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _familyContactIdMeta = const VerificationMeta(
    'familyContactId',
  );
  @override
  late final GeneratedColumn<String> familyContactId = GeneratedColumn<String>(
    'family_contact_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    systemId,
    name,
    phone,
    whatsapp,
    importance,
    pausedUntil,
    note,
    archived,
    createdAt,
    updatedAt,
    profileId,
    familyContactId,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'people';
  @override
  VerificationContext validateIntegrity(
    Insertable<Person> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('system_id')) {
      context.handle(
        _systemIdMeta,
        systemId.isAcceptableOrUnknown(data['system_id']!, _systemIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('whatsapp')) {
      context.handle(
        _whatsappMeta,
        whatsapp.isAcceptableOrUnknown(data['whatsapp']!, _whatsappMeta),
      );
    }
    if (data.containsKey('paused_until')) {
      context.handle(
        _pausedUntilMeta,
        pausedUntil.isAcceptableOrUnknown(
          data['paused_until']!,
          _pausedUntilMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('family_contact_id')) {
      context.handle(
        _familyContactIdMeta,
        familyContactId.isAcceptableOrUnknown(
          data['family_contact_id']!,
          _familyContactIdMeta,
        ),
      );
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Person map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Person(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      systemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}system_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      whatsapp: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}whatsapp'],
      )!,
      importance: $PeopleTable.$converterimportancen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}importance'],
        ),
      ),
      pausedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paused_until'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      familyContactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_contact_id'],
      ),
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $PeopleTable createAlias(String alias) {
    return $PeopleTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Importance, int, int> $converterimportance =
      const EnumIndexConverter<Importance>(Importance.values);
  static JsonTypeConverter2<Importance?, int?, int?> $converterimportancen =
      JsonTypeConverter2.asNullable($converterimportance);
}

class Person extends DataClass implements Insertable<Person> {
  final String id;

  /// Schlüssel im Adressbuch des Geräts (Android: Lookup-Key, iOS:
  /// Identifier) zum Abgleich beim erneuten Import; `null` = von Hand.
  final String? systemId;
  final String name;
  final String? phone;

  /// WhatsApp-Knopf anbieten.
  final bool whatsapp;

  /// `null` = noch nicht eingeordnet (wird nicht vorgeschlagen).
  final Importance? importance;

  /// Pausiert bis einschließlich diesem Tag.
  final DateTime? pausedUntil;
  final String? note;

  /// Aus der App entfernt — bleibt, damit ein erneuter Import ihn nicht
  /// wieder hinzufügt und der Verlauf erhalten bleibt.
  final bool archived;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Profil, dem der Kontakt gehört (v2).
  final String profileId;

  /// Mit der Familie geteilt: ID des Familienkontakts (v2), sonst `null`.
  final String? familyContactId;
  final int hubHlc;
  final String hubNode;
  const Person({
    required this.id,
    this.systemId,
    required this.name,
    this.phone,
    required this.whatsapp,
    this.importance,
    this.pausedUntil,
    this.note,
    required this.archived,
    required this.createdAt,
    required this.updatedAt,
    required this.profileId,
    this.familyContactId,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || systemId != null) {
      map['system_id'] = Variable<String>(systemId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    map['whatsapp'] = Variable<bool>(whatsapp);
    if (!nullToAbsent || importance != null) {
      map['importance'] = Variable<int>(
        $PeopleTable.$converterimportancen.toSql(importance),
      );
    }
    if (!nullToAbsent || pausedUntil != null) {
      map['paused_until'] = Variable<DateTime>(pausedUntil);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['archived'] = Variable<bool>(archived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['profile_id'] = Variable<String>(profileId);
    if (!nullToAbsent || familyContactId != null) {
      map['family_contact_id'] = Variable<String>(familyContactId);
    }
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  PeopleCompanion toCompanion(bool nullToAbsent) {
    return PeopleCompanion(
      id: Value(id),
      systemId: systemId == null && nullToAbsent
          ? const Value.absent()
          : Value(systemId),
      name: Value(name),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      whatsapp: Value(whatsapp),
      importance: importance == null && nullToAbsent
          ? const Value.absent()
          : Value(importance),
      pausedUntil: pausedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(pausedUntil),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      archived: Value(archived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      profileId: Value(profileId),
      familyContactId: familyContactId == null && nullToAbsent
          ? const Value.absent()
          : Value(familyContactId),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory Person.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Person(
      id: serializer.fromJson<String>(json['id']),
      systemId: serializer.fromJson<String?>(json['systemId']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      whatsapp: serializer.fromJson<bool>(json['whatsapp']),
      importance: $PeopleTable.$converterimportancen.fromJson(
        serializer.fromJson<int?>(json['importance']),
      ),
      pausedUntil: serializer.fromJson<DateTime?>(json['pausedUntil']),
      note: serializer.fromJson<String?>(json['note']),
      archived: serializer.fromJson<bool>(json['archived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      profileId: serializer.fromJson<String>(json['profileId']),
      familyContactId: serializer.fromJson<String?>(json['familyContactId']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'systemId': serializer.toJson<String?>(systemId),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'whatsapp': serializer.toJson<bool>(whatsapp),
      'importance': serializer.toJson<int?>(
        $PeopleTable.$converterimportancen.toJson(importance),
      ),
      'pausedUntil': serializer.toJson<DateTime?>(pausedUntil),
      'note': serializer.toJson<String?>(note),
      'archived': serializer.toJson<bool>(archived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'profileId': serializer.toJson<String>(profileId),
      'familyContactId': serializer.toJson<String?>(familyContactId),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  Person copyWith({
    String? id,
    Value<String?> systemId = const Value.absent(),
    String? name,
    Value<String?> phone = const Value.absent(),
    bool? whatsapp,
    Value<Importance?> importance = const Value.absent(),
    Value<DateTime?> pausedUntil = const Value.absent(),
    Value<String?> note = const Value.absent(),
    bool? archived,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? profileId,
    Value<String?> familyContactId = const Value.absent(),
    int? hubHlc,
    String? hubNode,
  }) => Person(
    id: id ?? this.id,
    systemId: systemId.present ? systemId.value : this.systemId,
    name: name ?? this.name,
    phone: phone.present ? phone.value : this.phone,
    whatsapp: whatsapp ?? this.whatsapp,
    importance: importance.present ? importance.value : this.importance,
    pausedUntil: pausedUntil.present ? pausedUntil.value : this.pausedUntil,
    note: note.present ? note.value : this.note,
    archived: archived ?? this.archived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    profileId: profileId ?? this.profileId,
    familyContactId: familyContactId.present
        ? familyContactId.value
        : this.familyContactId,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  Person copyWithCompanion(PeopleCompanion data) {
    return Person(
      id: data.id.present ? data.id.value : this.id,
      systemId: data.systemId.present ? data.systemId.value : this.systemId,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      whatsapp: data.whatsapp.present ? data.whatsapp.value : this.whatsapp,
      importance: data.importance.present
          ? data.importance.value
          : this.importance,
      pausedUntil: data.pausedUntil.present
          ? data.pausedUntil.value
          : this.pausedUntil,
      note: data.note.present ? data.note.value : this.note,
      archived: data.archived.present ? data.archived.value : this.archived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      familyContactId: data.familyContactId.present
          ? data.familyContactId.value
          : this.familyContactId,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Person(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('importance: $importance, ')
          ..write('pausedUntil: $pausedUntil, ')
          ..write('note: $note, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('profileId: $profileId, ')
          ..write('familyContactId: $familyContactId, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    systemId,
    name,
    phone,
    whatsapp,
    importance,
    pausedUntil,
    note,
    archived,
    createdAt,
    updatedAt,
    profileId,
    familyContactId,
    hubHlc,
    hubNode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Person &&
          other.id == this.id &&
          other.systemId == this.systemId &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.whatsapp == this.whatsapp &&
          other.importance == this.importance &&
          other.pausedUntil == this.pausedUntil &&
          other.note == this.note &&
          other.archived == this.archived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.profileId == this.profileId &&
          other.familyContactId == this.familyContactId &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class PeopleCompanion extends UpdateCompanion<Person> {
  final Value<String> id;
  final Value<String?> systemId;
  final Value<String> name;
  final Value<String?> phone;
  final Value<bool> whatsapp;
  final Value<Importance?> importance;
  final Value<DateTime?> pausedUntil;
  final Value<String?> note;
  final Value<bool> archived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String> profileId;
  final Value<String?> familyContactId;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const PeopleCompanion({
    this.id = const Value.absent(),
    this.systemId = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.importance = const Value.absent(),
    this.pausedUntil = const Value.absent(),
    this.note = const Value.absent(),
    this.archived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.familyContactId = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeopleCompanion.insert({
    required String id,
    this.systemId = const Value.absent(),
    required String name,
    this.phone = const Value.absent(),
    this.whatsapp = const Value.absent(),
    this.importance = const Value.absent(),
    this.pausedUntil = const Value.absent(),
    this.note = const Value.absent(),
    this.archived = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.profileId = const Value.absent(),
    this.familyContactId = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Person> custom({
    Expression<String>? id,
    Expression<String>? systemId,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<bool>? whatsapp,
    Expression<int>? importance,
    Expression<DateTime>? pausedUntil,
    Expression<String>? note,
    Expression<bool>? archived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? profileId,
    Expression<String>? familyContactId,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (systemId != null) 'system_id': systemId,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (importance != null) 'importance': importance,
      if (pausedUntil != null) 'paused_until': pausedUntil,
      if (note != null) 'note': note,
      if (archived != null) 'archived': archived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (profileId != null) 'profile_id': profileId,
      if (familyContactId != null) 'family_contact_id': familyContactId,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeopleCompanion copyWith({
    Value<String>? id,
    Value<String?>? systemId,
    Value<String>? name,
    Value<String?>? phone,
    Value<bool>? whatsapp,
    Value<Importance?>? importance,
    Value<DateTime?>? pausedUntil,
    Value<String?>? note,
    Value<bool>? archived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String>? profileId,
    Value<String?>? familyContactId,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return PeopleCompanion(
      id: id ?? this.id,
      systemId: systemId ?? this.systemId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      importance: importance ?? this.importance,
      pausedUntil: pausedUntil ?? this.pausedUntil,
      note: note ?? this.note,
      archived: archived ?? this.archived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      profileId: profileId ?? this.profileId,
      familyContactId: familyContactId ?? this.familyContactId,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (systemId.present) {
      map['system_id'] = Variable<String>(systemId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (whatsapp.present) {
      map['whatsapp'] = Variable<bool>(whatsapp.value);
    }
    if (importance.present) {
      map['importance'] = Variable<int>(
        $PeopleTable.$converterimportancen.toSql(importance.value),
      );
    }
    if (pausedUntil.present) {
      map['paused_until'] = Variable<DateTime>(pausedUntil.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (familyContactId.present) {
      map['family_contact_id'] = Variable<String>(familyContactId.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeopleCompanion(')
          ..write('id: $id, ')
          ..write('systemId: $systemId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('whatsapp: $whatsapp, ')
          ..write('importance: $importance, ')
          ..write('pausedUntil: $pausedUntil, ')
          ..write('note: $note, ')
          ..write('archived: $archived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('profileId: $profileId, ')
          ..write('familyContactId: $familyContactId, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContactEventsTable extends ContactEvents
    with TableInfo<$ContactEventsTable, ContactEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContactEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EventKind, int> kind =
      GeneratedColumn<int>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<EventKind>($ContactEventsTable.$converterkind);
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _suggestionIdMeta = const VerificationMeta(
    'suggestionId',
  );
  @override
  late final GeneratedColumn<String> suggestionId = GeneratedColumn<String>(
    'suggestion_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personId,
    kind,
    at,
    suggestionId,
    deleted,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contact_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContactEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('suggestion_id')) {
      context.handle(
        _suggestionIdMeta,
        suggestionId.isAcceptableOrUnknown(
          data['suggestion_id']!,
          _suggestionIdMeta,
        ),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContactEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContactEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      )!,
      kind: $ContactEventsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}kind'],
        )!,
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      suggestionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}suggestion_id'],
      ),
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $ContactEventsTable createAlias(String alias) {
    return $ContactEventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EventKind, int, int> $converterkind =
      const EnumIndexConverter<EventKind>(EventKind.values);
}

class ContactEvent extends DataClass implements Insertable<ContactEvent> {
  final String id;
  final String personId;
  final EventKind kind;
  final DateTime at;

  /// Zugehöriger Tagesvorschlag, falls aus einem Vorschlag heraus.
  final String? suggestionId;

  /// Grabstein statt Löschen (v2, für den Abgleich).
  final bool deleted;
  final int hubHlc;
  final String hubNode;
  const ContactEvent({
    required this.id,
    required this.personId,
    required this.kind,
    required this.at,
    this.suggestionId,
    required this.deleted,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['person_id'] = Variable<String>(personId);
    {
      map['kind'] = Variable<int>(
        $ContactEventsTable.$converterkind.toSql(kind),
      );
    }
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || suggestionId != null) {
      map['suggestion_id'] = Variable<String>(suggestionId);
    }
    map['deleted'] = Variable<bool>(deleted);
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  ContactEventsCompanion toCompanion(bool nullToAbsent) {
    return ContactEventsCompanion(
      id: Value(id),
      personId: Value(personId),
      kind: Value(kind),
      at: Value(at),
      suggestionId: suggestionId == null && nullToAbsent
          ? const Value.absent()
          : Value(suggestionId),
      deleted: Value(deleted),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory ContactEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContactEvent(
      id: serializer.fromJson<String>(json['id']),
      personId: serializer.fromJson<String>(json['personId']),
      kind: $ContactEventsTable.$converterkind.fromJson(
        serializer.fromJson<int>(json['kind']),
      ),
      at: serializer.fromJson<DateTime>(json['at']),
      suggestionId: serializer.fromJson<String?>(json['suggestionId']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personId': serializer.toJson<String>(personId),
      'kind': serializer.toJson<int>(
        $ContactEventsTable.$converterkind.toJson(kind),
      ),
      'at': serializer.toJson<DateTime>(at),
      'suggestionId': serializer.toJson<String?>(suggestionId),
      'deleted': serializer.toJson<bool>(deleted),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  ContactEvent copyWith({
    String? id,
    String? personId,
    EventKind? kind,
    DateTime? at,
    Value<String?> suggestionId = const Value.absent(),
    bool? deleted,
    int? hubHlc,
    String? hubNode,
  }) => ContactEvent(
    id: id ?? this.id,
    personId: personId ?? this.personId,
    kind: kind ?? this.kind,
    at: at ?? this.at,
    suggestionId: suggestionId.present ? suggestionId.value : this.suggestionId,
    deleted: deleted ?? this.deleted,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  ContactEvent copyWithCompanion(ContactEventsCompanion data) {
    return ContactEvent(
      id: data.id.present ? data.id.value : this.id,
      personId: data.personId.present ? data.personId.value : this.personId,
      kind: data.kind.present ? data.kind.value : this.kind,
      at: data.at.present ? data.at.value : this.at,
      suggestionId: data.suggestionId.present
          ? data.suggestionId.value
          : this.suggestionId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContactEvent(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('suggestionId: $suggestionId, ')
          ..write('deleted: $deleted, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    personId,
    kind,
    at,
    suggestionId,
    deleted,
    hubHlc,
    hubNode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContactEvent &&
          other.id == this.id &&
          other.personId == this.personId &&
          other.kind == this.kind &&
          other.at == this.at &&
          other.suggestionId == this.suggestionId &&
          other.deleted == this.deleted &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class ContactEventsCompanion extends UpdateCompanion<ContactEvent> {
  final Value<String> id;
  final Value<String> personId;
  final Value<EventKind> kind;
  final Value<DateTime> at;
  final Value<String?> suggestionId;
  final Value<bool> deleted;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const ContactEventsCompanion({
    this.id = const Value.absent(),
    this.personId = const Value.absent(),
    this.kind = const Value.absent(),
    this.at = const Value.absent(),
    this.suggestionId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContactEventsCompanion.insert({
    required String id,
    required String personId,
    required EventKind kind,
    required DateTime at,
    this.suggestionId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       personId = Value(personId),
       kind = Value(kind),
       at = Value(at);
  static Insertable<ContactEvent> custom({
    Expression<String>? id,
    Expression<String>? personId,
    Expression<int>? kind,
    Expression<DateTime>? at,
    Expression<String>? suggestionId,
    Expression<bool>? deleted,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personId != null) 'person_id': personId,
      if (kind != null) 'kind': kind,
      if (at != null) 'at': at,
      if (suggestionId != null) 'suggestion_id': suggestionId,
      if (deleted != null) 'deleted': deleted,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContactEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? personId,
    Value<EventKind>? kind,
    Value<DateTime>? at,
    Value<String?>? suggestionId,
    Value<bool>? deleted,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return ContactEventsCompanion(
      id: id ?? this.id,
      personId: personId ?? this.personId,
      kind: kind ?? this.kind,
      at: at ?? this.at,
      suggestionId: suggestionId ?? this.suggestionId,
      deleted: deleted ?? this.deleted,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(
        $ContactEventsTable.$converterkind.toSql(kind.value),
      );
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (suggestionId.present) {
      map['suggestion_id'] = Variable<String>(suggestionId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContactEventsCompanion(')
          ..write('id: $id, ')
          ..write('personId: $personId, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('suggestionId: $suggestionId, ')
          ..write('deleted: $deleted, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DailySuggestionsTable extends DailySuggestions
    with TableInfo<$DailySuggestionsTable, DailySuggestion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailySuggestionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personIdMeta = const VerificationMeta(
    'personId',
  );
  @override
  late final GeneratedColumn<String> personId = GeneratedColumn<String>(
    'person_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SuggestionStatus, int> status =
      GeneratedColumn<int>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<SuggestionStatus>(
        $DailySuggestionsTable.$converterstatus,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    day,
    personId,
    status,
    createdAt,
    profileId,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_suggestions';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailySuggestion> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('person_id')) {
      context.handle(
        _personIdMeta,
        personId.isAcceptableOrUnknown(data['person_id']!, _personIdMeta),
      );
    } else if (isInserting) {
      context.missing(_personIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailySuggestion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailySuggestion(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      personId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}person_id'],
      )!,
      status: $DailySuggestionsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}status'],
        )!,
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $DailySuggestionsTable createAlias(String alias) {
    return $DailySuggestionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SuggestionStatus, int, int> $converterstatus =
      const EnumIndexConverter<SuggestionStatus>(SuggestionStatus.values);
}

class DailySuggestion extends DataClass implements Insertable<DailySuggestion> {
  final String id;

  /// Tagesschlüssel „2026-10-11“.
  final String day;
  final String personId;
  final SuggestionStatus status;
  final DateTime createdAt;

  /// Profil, für das gezogen wurde (v2).
  final String profileId;
  final int hubHlc;
  final String hubNode;
  const DailySuggestion({
    required this.id,
    required this.day,
    required this.personId,
    required this.status,
    required this.createdAt,
    required this.profileId,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['day'] = Variable<String>(day);
    map['person_id'] = Variable<String>(personId);
    {
      map['status'] = Variable<int>(
        $DailySuggestionsTable.$converterstatus.toSql(status),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['profile_id'] = Variable<String>(profileId);
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  DailySuggestionsCompanion toCompanion(bool nullToAbsent) {
    return DailySuggestionsCompanion(
      id: Value(id),
      day: Value(day),
      personId: Value(personId),
      status: Value(status),
      createdAt: Value(createdAt),
      profileId: Value(profileId),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory DailySuggestion.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailySuggestion(
      id: serializer.fromJson<String>(json['id']),
      day: serializer.fromJson<String>(json['day']),
      personId: serializer.fromJson<String>(json['personId']),
      status: $DailySuggestionsTable.$converterstatus.fromJson(
        serializer.fromJson<int>(json['status']),
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      profileId: serializer.fromJson<String>(json['profileId']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'day': serializer.toJson<String>(day),
      'personId': serializer.toJson<String>(personId),
      'status': serializer.toJson<int>(
        $DailySuggestionsTable.$converterstatus.toJson(status),
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'profileId': serializer.toJson<String>(profileId),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  DailySuggestion copyWith({
    String? id,
    String? day,
    String? personId,
    SuggestionStatus? status,
    DateTime? createdAt,
    String? profileId,
    int? hubHlc,
    String? hubNode,
  }) => DailySuggestion(
    id: id ?? this.id,
    day: day ?? this.day,
    personId: personId ?? this.personId,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    profileId: profileId ?? this.profileId,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  DailySuggestion copyWithCompanion(DailySuggestionsCompanion data) {
    return DailySuggestion(
      id: data.id.present ? data.id.value : this.id,
      day: data.day.present ? data.day.value : this.day,
      personId: data.personId.present ? data.personId.value : this.personId,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailySuggestion(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('personId: $personId, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('profileId: $profileId, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    day,
    personId,
    status,
    createdAt,
    profileId,
    hubHlc,
    hubNode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailySuggestion &&
          other.id == this.id &&
          other.day == this.day &&
          other.personId == this.personId &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.profileId == this.profileId &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class DailySuggestionsCompanion extends UpdateCompanion<DailySuggestion> {
  final Value<String> id;
  final Value<String> day;
  final Value<String> personId;
  final Value<SuggestionStatus> status;
  final Value<DateTime> createdAt;
  final Value<String> profileId;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const DailySuggestionsCompanion({
    this.id = const Value.absent(),
    this.day = const Value.absent(),
    this.personId = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.profileId = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailySuggestionsCompanion.insert({
    required String id,
    required String day,
    required String personId,
    required SuggestionStatus status,
    required DateTime createdAt,
    this.profileId = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       day = Value(day),
       personId = Value(personId),
       status = Value(status),
       createdAt = Value(createdAt);
  static Insertable<DailySuggestion> custom({
    Expression<String>? id,
    Expression<String>? day,
    Expression<String>? personId,
    Expression<int>? status,
    Expression<DateTime>? createdAt,
    Expression<String>? profileId,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (day != null) 'day': day,
      if (personId != null) 'person_id': personId,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (profileId != null) 'profile_id': profileId,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailySuggestionsCompanion copyWith({
    Value<String>? id,
    Value<String>? day,
    Value<String>? personId,
    Value<SuggestionStatus>? status,
    Value<DateTime>? createdAt,
    Value<String>? profileId,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return DailySuggestionsCompanion(
      id: id ?? this.id,
      day: day ?? this.day,
      personId: personId ?? this.personId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      profileId: profileId ?? this.profileId,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (personId.present) {
      map['person_id'] = Variable<String>(personId.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(
        $DailySuggestionsTable.$converterstatus.toSql(status.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailySuggestionsCompanion(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('personId: $personId, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('profileId: $profileId, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _shortMeta = const VerificationMeta('short');
  @override
  late final GeneratedColumn<String> short = GeneratedColumn<String>(
    'short',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('adult'),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _extraMeta = const VerificationMeta('extra');
  @override
  late final GeneratedColumn<String> extra = GeneratedColumn<String>(
    'extra',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    short,
    color,
    kind,
    userId,
    extra,
    deleted,
    createdAt,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('short')) {
      context.handle(
        _shortMeta,
        short.isAcceptableOrUnknown(data['short']!, _shortMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('extra')) {
      context.handle(
        _extraMeta,
        extra.isAcceptableOrUnknown(data['extra']!, _extraMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      short: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      extra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final String name;

  /// Kürzel für Avatar/Uhr (1–2 Zeichen), leer = aus dem Namen.
  final String short;

  /// Farbe als `#RRGGBB`, leer = automatisch.
  final String color;

  /// `adult`, `child` oder `pet` (Protokoll § 9).
  final String kind;

  /// Konto, dem das Profil gehört (`usr_…`); `null` = verwaltetes Profil.
  final String? userId;

  /// Unbekannte Felder anderer Apps (JSON), werden beim Hochladen erhalten.
  final String extra;
  final bool deleted;
  final DateTime createdAt;
  final int hubHlc;
  final String hubNode;
  const Profile({
    required this.id,
    required this.name,
    required this.short,
    required this.color,
    required this.kind,
    this.userId,
    required this.extra,
    required this.deleted,
    required this.createdAt,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['short'] = Variable<String>(short);
    map['color'] = Variable<String>(color);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['extra'] = Variable<String>(extra);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      name: Value(name),
      short: Value(short),
      color: Value(color),
      kind: Value(kind),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      extra: Value(extra),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      short: serializer.fromJson<String>(json['short']),
      color: serializer.fromJson<String>(json['color']),
      kind: serializer.fromJson<String>(json['kind']),
      userId: serializer.fromJson<String?>(json['userId']),
      extra: serializer.fromJson<String>(json['extra']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'short': serializer.toJson<String>(short),
      'color': serializer.toJson<String>(color),
      'kind': serializer.toJson<String>(kind),
      'userId': serializer.toJson<String?>(userId),
      'extra': serializer.toJson<String>(extra),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  Profile copyWith({
    String? id,
    String? name,
    String? short,
    String? color,
    String? kind,
    Value<String?> userId = const Value.absent(),
    String? extra,
    bool? deleted,
    DateTime? createdAt,
    int? hubHlc,
    String? hubNode,
  }) => Profile(
    id: id ?? this.id,
    name: name ?? this.name,
    short: short ?? this.short,
    color: color ?? this.color,
    kind: kind ?? this.kind,
    userId: userId.present ? userId.value : this.userId,
    extra: extra ?? this.extra,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      short: data.short.present ? data.short.value : this.short,
      color: data.color.present ? data.color.value : this.color,
      kind: data.kind.present ? data.kind.value : this.kind,
      userId: data.userId.present ? data.userId.value : this.userId,
      extra: data.extra.present ? data.extra.value : this.extra,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('userId: $userId, ')
          ..write('extra: $extra, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    short,
    color,
    kind,
    userId,
    extra,
    deleted,
    createdAt,
    hubHlc,
    hubNode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.name == this.name &&
          other.short == this.short &&
          other.color == this.color &&
          other.kind == this.kind &&
          other.userId == this.userId &&
          other.extra == this.extra &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> short;
  final Value<String> color;
  final Value<String> kind;
  final Value<String?> userId;
  final Value<String> extra;
  final Value<bool> deleted;
  final Value<DateTime> createdAt;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.short = const Value.absent(),
    this.color = const Value.absent(),
    this.kind = const Value.absent(),
    this.userId = const Value.absent(),
    this.extra = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String name,
    this.short = const Value.absent(),
    this.color = const Value.absent(),
    this.kind = const Value.absent(),
    this.userId = const Value.absent(),
    this.extra = const Value.absent(),
    this.deleted = const Value.absent(),
    required DateTime createdAt,
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? short,
    Expression<String>? color,
    Expression<String>? kind,
    Expression<String>? userId,
    Expression<String>? extra,
    Expression<bool>? deleted,
    Expression<DateTime>? createdAt,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (short != null) 'short': short,
      if (color != null) 'color': color,
      if (kind != null) 'kind': kind,
      if (userId != null) 'user_id': userId,
      if (extra != null) 'extra': extra,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? short,
    Value<String>? color,
    Value<String>? kind,
    Value<String?>? userId,
    Value<String>? extra,
    Value<bool>? deleted,
    Value<DateTime>? createdAt,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      short: short ?? this.short,
      color: color ?? this.color,
      kind: kind ?? this.kind,
      userId: userId ?? this.userId,
      extra: extra ?? this.extra,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (short.present) {
      map['short'] = Variable<String>(short.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (extra.present) {
      map['extra'] = Variable<String>(extra.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('userId: $userId, ')
          ..write('extra: $extra, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FamilyContactsTable extends FamilyContacts
    with TableInfo<$FamilyContactsTable, FamilyContact> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _sharedByMeta = const VerificationMeta(
    'sharedBy',
  );
  @override
  late final GeneratedColumn<String> sharedBy = GeneratedColumn<String>(
    'shared_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    sharedBy,
    deleted,
    createdAt,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyContact> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('shared_by')) {
      context.handle(
        _sharedByMeta,
        sharedBy.isAcceptableOrUnknown(data['shared_by']!, _sharedByMeta),
      );
    } else if (isInserting) {
      context.missing(_sharedByMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyContact map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyContact(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sharedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shared_by'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $FamilyContactsTable createAlias(String alias) {
    return $FamilyContactsTable(attachedDatabase, alias);
  }
}

class FamilyContact extends DataClass implements Insertable<FamilyContact> {
  final String id;
  final String name;

  /// Profil, das den Kontakt geteilt hat.
  final String sharedBy;
  final bool deleted;
  final DateTime createdAt;
  final int hubHlc;
  final String hubNode;
  const FamilyContact({
    required this.id,
    required this.name,
    required this.sharedBy,
    required this.deleted,
    required this.createdAt,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['shared_by'] = Variable<String>(sharedBy);
    map['deleted'] = Variable<bool>(deleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  FamilyContactsCompanion toCompanion(bool nullToAbsent) {
    return FamilyContactsCompanion(
      id: Value(id),
      name: Value(name),
      sharedBy: Value(sharedBy),
      deleted: Value(deleted),
      createdAt: Value(createdAt),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory FamilyContact.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyContact(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sharedBy: serializer.fromJson<String>(json['sharedBy']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'sharedBy': serializer.toJson<String>(sharedBy),
      'deleted': serializer.toJson<bool>(deleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  FamilyContact copyWith({
    String? id,
    String? name,
    String? sharedBy,
    bool? deleted,
    DateTime? createdAt,
    int? hubHlc,
    String? hubNode,
  }) => FamilyContact(
    id: id ?? this.id,
    name: name ?? this.name,
    sharedBy: sharedBy ?? this.sharedBy,
    deleted: deleted ?? this.deleted,
    createdAt: createdAt ?? this.createdAt,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  FamilyContact copyWithCompanion(FamilyContactsCompanion data) {
    return FamilyContact(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sharedBy: data.sharedBy.present ? data.sharedBy.value : this.sharedBy,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyContact(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sharedBy: $sharedBy, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, sharedBy, deleted, createdAt, hubHlc, hubNode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyContact &&
          other.id == this.id &&
          other.name == this.name &&
          other.sharedBy == this.sharedBy &&
          other.deleted == this.deleted &&
          other.createdAt == this.createdAt &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class FamilyContactsCompanion extends UpdateCompanion<FamilyContact> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> sharedBy;
  final Value<bool> deleted;
  final Value<DateTime> createdAt;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const FamilyContactsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sharedBy = const Value.absent(),
    this.deleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FamilyContactsCompanion.insert({
    required String id,
    required String name,
    required String sharedBy,
    this.deleted = const Value.absent(),
    required DateTime createdAt,
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       sharedBy = Value(sharedBy),
       createdAt = Value(createdAt);
  static Insertable<FamilyContact> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? sharedBy,
    Expression<bool>? deleted,
    Expression<DateTime>? createdAt,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sharedBy != null) 'shared_by': sharedBy,
      if (deleted != null) 'deleted': deleted,
      if (createdAt != null) 'created_at': createdAt,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FamilyContactsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? sharedBy,
    Value<bool>? deleted,
    Value<DateTime>? createdAt,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return FamilyContactsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sharedBy: sharedBy ?? this.sharedBy,
      deleted: deleted ?? this.deleted,
      createdAt: createdAt ?? this.createdAt,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sharedBy.present) {
      map['shared_by'] = Variable<String>(sharedBy.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyContactsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sharedBy: $sharedBy, ')
          ..write('deleted: $deleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FamilyEventsTable extends FamilyEvents
    with TableInfo<$FamilyEventsTable, FamilyEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FamilyEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _familyContactIdMeta = const VerificationMeta(
    'familyContactId',
  );
  @override
  late final GeneratedColumn<String> familyContactId = GeneratedColumn<String>(
    'family_contact_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EventKind, int> kind =
      GeneratedColumn<int>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      ).withConverter<EventKind>($FamilyEventsTable.$converterkind);
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubHlcMeta = const VerificationMeta('hubHlc');
  @override
  late final GeneratedColumn<int> hubHlc = GeneratedColumn<int>(
    'hub_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    familyContactId,
    profileId,
    kind,
    at,
    deleted,
    hubHlc,
    hubNode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'family_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<FamilyEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('family_contact_id')) {
      context.handle(
        _familyContactIdMeta,
        familyContactId.isAcceptableOrUnknown(
          data['family_contact_id']!,
          _familyContactIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_familyContactIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_hlc')) {
      context.handle(
        _hubHlcMeta,
        hubHlc.isAcceptableOrUnknown(data['hub_hlc']!, _hubHlcMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FamilyEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FamilyEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      familyContactId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_contact_id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      kind: $FamilyEventsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}kind'],
        )!,
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_hlc'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
    );
  }

  @override
  $FamilyEventsTable createAlias(String alias) {
    return $FamilyEventsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EventKind, int, int> $converterkind =
      const EnumIndexConverter<EventKind>(EventKind.values);
}

class FamilyEvent extends DataClass implements Insertable<FamilyEvent> {
  final String id;
  final String familyContactId;
  final String profileId;
  final EventKind kind;
  final DateTime at;
  final bool deleted;
  final int hubHlc;
  final String hubNode;
  const FamilyEvent({
    required this.id,
    required this.familyContactId,
    required this.profileId,
    required this.kind,
    required this.at,
    required this.deleted,
    required this.hubHlc,
    required this.hubNode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['family_contact_id'] = Variable<String>(familyContactId);
    map['profile_id'] = Variable<String>(profileId);
    {
      map['kind'] = Variable<int>(
        $FamilyEventsTable.$converterkind.toSql(kind),
      );
    }
    map['at'] = Variable<DateTime>(at);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_hlc'] = Variable<int>(hubHlc);
    map['hub_node'] = Variable<String>(hubNode);
    return map;
  }

  FamilyEventsCompanion toCompanion(bool nullToAbsent) {
    return FamilyEventsCompanion(
      id: Value(id),
      familyContactId: Value(familyContactId),
      profileId: Value(profileId),
      kind: Value(kind),
      at: Value(at),
      deleted: Value(deleted),
      hubHlc: Value(hubHlc),
      hubNode: Value(hubNode),
    );
  }

  factory FamilyEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FamilyEvent(
      id: serializer.fromJson<String>(json['id']),
      familyContactId: serializer.fromJson<String>(json['familyContactId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      kind: $FamilyEventsTable.$converterkind.fromJson(
        serializer.fromJson<int>(json['kind']),
      ),
      at: serializer.fromJson<DateTime>(json['at']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubHlc: serializer.fromJson<int>(json['hubHlc']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'familyContactId': serializer.toJson<String>(familyContactId),
      'profileId': serializer.toJson<String>(profileId),
      'kind': serializer.toJson<int>(
        $FamilyEventsTable.$converterkind.toJson(kind),
      ),
      'at': serializer.toJson<DateTime>(at),
      'deleted': serializer.toJson<bool>(deleted),
      'hubHlc': serializer.toJson<int>(hubHlc),
      'hubNode': serializer.toJson<String>(hubNode),
    };
  }

  FamilyEvent copyWith({
    String? id,
    String? familyContactId,
    String? profileId,
    EventKind? kind,
    DateTime? at,
    bool? deleted,
    int? hubHlc,
    String? hubNode,
  }) => FamilyEvent(
    id: id ?? this.id,
    familyContactId: familyContactId ?? this.familyContactId,
    profileId: profileId ?? this.profileId,
    kind: kind ?? this.kind,
    at: at ?? this.at,
    deleted: deleted ?? this.deleted,
    hubHlc: hubHlc ?? this.hubHlc,
    hubNode: hubNode ?? this.hubNode,
  );
  FamilyEvent copyWithCompanion(FamilyEventsCompanion data) {
    return FamilyEvent(
      id: data.id.present ? data.id.value : this.id,
      familyContactId: data.familyContactId.present
          ? data.familyContactId.value
          : this.familyContactId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      kind: data.kind.present ? data.kind.value : this.kind,
      at: data.at.present ? data.at.value : this.at,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubHlc: data.hubHlc.present ? data.hubHlc.value : this.hubHlc,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FamilyEvent(')
          ..write('id: $id, ')
          ..write('familyContactId: $familyContactId, ')
          ..write('profileId: $profileId, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('deleted: $deleted, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    familyContactId,
    profileId,
    kind,
    at,
    deleted,
    hubHlc,
    hubNode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FamilyEvent &&
          other.id == this.id &&
          other.familyContactId == this.familyContactId &&
          other.profileId == this.profileId &&
          other.kind == this.kind &&
          other.at == this.at &&
          other.deleted == this.deleted &&
          other.hubHlc == this.hubHlc &&
          other.hubNode == this.hubNode);
}

class FamilyEventsCompanion extends UpdateCompanion<FamilyEvent> {
  final Value<String> id;
  final Value<String> familyContactId;
  final Value<String> profileId;
  final Value<EventKind> kind;
  final Value<DateTime> at;
  final Value<bool> deleted;
  final Value<int> hubHlc;
  final Value<String> hubNode;
  final Value<int> rowid;
  const FamilyEventsCompanion({
    this.id = const Value.absent(),
    this.familyContactId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.kind = const Value.absent(),
    this.at = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FamilyEventsCompanion.insert({
    required String id,
    required String familyContactId,
    required String profileId,
    required EventKind kind,
    required DateTime at,
    this.deleted = const Value.absent(),
    this.hubHlc = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       familyContactId = Value(familyContactId),
       profileId = Value(profileId),
       kind = Value(kind),
       at = Value(at);
  static Insertable<FamilyEvent> custom({
    Expression<String>? id,
    Expression<String>? familyContactId,
    Expression<String>? profileId,
    Expression<int>? kind,
    Expression<DateTime>? at,
    Expression<bool>? deleted,
    Expression<int>? hubHlc,
    Expression<String>? hubNode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (familyContactId != null) 'family_contact_id': familyContactId,
      if (profileId != null) 'profile_id': profileId,
      if (kind != null) 'kind': kind,
      if (at != null) 'at': at,
      if (deleted != null) 'deleted': deleted,
      if (hubHlc != null) 'hub_hlc': hubHlc,
      if (hubNode != null) 'hub_node': hubNode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FamilyEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? familyContactId,
    Value<String>? profileId,
    Value<EventKind>? kind,
    Value<DateTime>? at,
    Value<bool>? deleted,
    Value<int>? hubHlc,
    Value<String>? hubNode,
    Value<int>? rowid,
  }) {
    return FamilyEventsCompanion(
      id: id ?? this.id,
      familyContactId: familyContactId ?? this.familyContactId,
      profileId: profileId ?? this.profileId,
      kind: kind ?? this.kind,
      at: at ?? this.at,
      deleted: deleted ?? this.deleted,
      hubHlc: hubHlc ?? this.hubHlc,
      hubNode: hubNode ?? this.hubNode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (familyContactId.present) {
      map['family_contact_id'] = Variable<String>(familyContactId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(
        $FamilyEventsTable.$converterkind.toSql(kind.value),
      );
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubHlc.present) {
      map['hub_hlc'] = Variable<int>(hubHlc.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FamilyEventsCompanion(')
          ..write('id: $id, ')
          ..write('familyContactId: $familyContactId, ')
          ..write('profileId: $profileId, ')
          ..write('kind: $kind, ')
          ..write('at: $at, ')
          ..write('deleted: $deleted, ')
          ..write('hubHlc: $hubHlc, ')
          ..write('hubNode: $hubNode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HubAccountsTable extends HubAccounts
    with TableInfo<$HubAccountsTable, HubAccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HubAccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, json];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hub_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<HubAccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HubAccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HubAccountRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
    );
  }

  @override
  $HubAccountsTable createAlias(String alias) {
    return $HubAccountsTable(attachedDatabase, alias);
  }
}

class HubAccountRow extends DataClass implements Insertable<HubAccountRow> {
  final int id;
  final String json;
  const HubAccountRow({required this.id, required this.json});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['json'] = Variable<String>(json);
    return map;
  }

  HubAccountsCompanion toCompanion(bool nullToAbsent) {
    return HubAccountsCompanion(id: Value(id), json: Value(json));
  }

  factory HubAccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HubAccountRow(
      id: serializer.fromJson<int>(json['id']),
      json: serializer.fromJson<String>(json['json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'json': serializer.toJson<String>(json),
    };
  }

  HubAccountRow copyWith({int? id, String? json}) =>
      HubAccountRow(id: id ?? this.id, json: json ?? this.json);
  HubAccountRow copyWithCompanion(HubAccountsCompanion data) {
    return HubAccountRow(
      id: data.id.present ? data.id.value : this.id,
      json: data.json.present ? data.json.value : this.json,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HubAccountRow(')
          ..write('id: $id, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, json);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HubAccountRow &&
          other.id == this.id &&
          other.json == this.json);
}

class HubAccountsCompanion extends UpdateCompanion<HubAccountRow> {
  final Value<int> id;
  final Value<String> json;
  const HubAccountsCompanion({
    this.id = const Value.absent(),
    this.json = const Value.absent(),
  });
  HubAccountsCompanion.insert({
    this.id = const Value.absent(),
    required String json,
  }) : json = Value(json);
  static Insertable<HubAccountRow> custom({
    Expression<int>? id,
    Expression<String>? json,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (json != null) 'json': json,
    });
  }

  HubAccountsCompanion copyWith({Value<int>? id, Value<String>? json}) {
    return HubAccountsCompanion(id: id ?? this.id, json: json ?? this.json);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HubAccountsCompanion(')
          ..write('id: $id, ')
          ..write('json: $json')
          ..write(')'))
        .toString();
  }
}

class $HubSpacesTable extends HubSpaces
    with TableInfo<$HubSpacesTable, HubSpaceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HubSpacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spaceIdMeta = const VerificationMeta(
    'spaceId',
  );
  @override
  late final GeneratedColumn<String> spaceId = GeneratedColumn<String>(
    'space_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appMeta = const VerificationMeta('app');
  @override
  late final GeneratedColumn<String> app = GeneratedColumn<String>(
    'app',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _familyIdMeta = const VerificationMeta(
    'familyId',
  );
  @override
  late final GeneratedColumn<String> familyId = GeneratedColumn<String>(
    'family_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cursorMeta = const VerificationMeta('cursor');
  @override
  late final GeneratedColumn<int> cursor = GeneratedColumn<int>(
    'cursor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [spaceId, app, kind, familyId, cursor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hub_spaces';
  @override
  VerificationContext validateIntegrity(
    Insertable<HubSpaceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('space_id')) {
      context.handle(
        _spaceIdMeta,
        spaceId.isAcceptableOrUnknown(data['space_id']!, _spaceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spaceIdMeta);
    }
    if (data.containsKey('app')) {
      context.handle(
        _appMeta,
        app.isAcceptableOrUnknown(data['app']!, _appMeta),
      );
    } else if (isInserting) {
      context.missing(_appMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('family_id')) {
      context.handle(
        _familyIdMeta,
        familyId.isAcceptableOrUnknown(data['family_id']!, _familyIdMeta),
      );
    }
    if (data.containsKey('cursor')) {
      context.handle(
        _cursorMeta,
        cursor.isAcceptableOrUnknown(data['cursor']!, _cursorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spaceId};
  @override
  HubSpaceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HubSpaceRow(
      spaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}space_id'],
      )!,
      app: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      familyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_id'],
      ),
      cursor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cursor'],
      )!,
    );
  }

  @override
  $HubSpacesTable createAlias(String alias) {
    return $HubSpacesTable(attachedDatabase, alias);
  }
}

class HubSpaceRow extends DataClass implements Insertable<HubSpaceRow> {
  final String spaceId;
  final String app;
  final String kind;
  final String? familyId;
  final int cursor;
  const HubSpaceRow({
    required this.spaceId,
    required this.app,
    required this.kind,
    this.familyId,
    required this.cursor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['space_id'] = Variable<String>(spaceId);
    map['app'] = Variable<String>(app);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || familyId != null) {
      map['family_id'] = Variable<String>(familyId);
    }
    map['cursor'] = Variable<int>(cursor);
    return map;
  }

  HubSpacesCompanion toCompanion(bool nullToAbsent) {
    return HubSpacesCompanion(
      spaceId: Value(spaceId),
      app: Value(app),
      kind: Value(kind),
      familyId: familyId == null && nullToAbsent
          ? const Value.absent()
          : Value(familyId),
      cursor: Value(cursor),
    );
  }

  factory HubSpaceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HubSpaceRow(
      spaceId: serializer.fromJson<String>(json['spaceId']),
      app: serializer.fromJson<String>(json['app']),
      kind: serializer.fromJson<String>(json['kind']),
      familyId: serializer.fromJson<String?>(json['familyId']),
      cursor: serializer.fromJson<int>(json['cursor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spaceId': serializer.toJson<String>(spaceId),
      'app': serializer.toJson<String>(app),
      'kind': serializer.toJson<String>(kind),
      'familyId': serializer.toJson<String?>(familyId),
      'cursor': serializer.toJson<int>(cursor),
    };
  }

  HubSpaceRow copyWith({
    String? spaceId,
    String? app,
    String? kind,
    Value<String?> familyId = const Value.absent(),
    int? cursor,
  }) => HubSpaceRow(
    spaceId: spaceId ?? this.spaceId,
    app: app ?? this.app,
    kind: kind ?? this.kind,
    familyId: familyId.present ? familyId.value : this.familyId,
    cursor: cursor ?? this.cursor,
  );
  HubSpaceRow copyWithCompanion(HubSpacesCompanion data) {
    return HubSpaceRow(
      spaceId: data.spaceId.present ? data.spaceId.value : this.spaceId,
      app: data.app.present ? data.app.value : this.app,
      kind: data.kind.present ? data.kind.value : this.kind,
      familyId: data.familyId.present ? data.familyId.value : this.familyId,
      cursor: data.cursor.present ? data.cursor.value : this.cursor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HubSpaceRow(')
          ..write('spaceId: $spaceId, ')
          ..write('app: $app, ')
          ..write('kind: $kind, ')
          ..write('familyId: $familyId, ')
          ..write('cursor: $cursor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spaceId, app, kind, familyId, cursor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HubSpaceRow &&
          other.spaceId == this.spaceId &&
          other.app == this.app &&
          other.kind == this.kind &&
          other.familyId == this.familyId &&
          other.cursor == this.cursor);
}

class HubSpacesCompanion extends UpdateCompanion<HubSpaceRow> {
  final Value<String> spaceId;
  final Value<String> app;
  final Value<String> kind;
  final Value<String?> familyId;
  final Value<int> cursor;
  final Value<int> rowid;
  const HubSpacesCompanion({
    this.spaceId = const Value.absent(),
    this.app = const Value.absent(),
    this.kind = const Value.absent(),
    this.familyId = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HubSpacesCompanion.insert({
    required String spaceId,
    required String app,
    required String kind,
    this.familyId = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : spaceId = Value(spaceId),
       app = Value(app),
       kind = Value(kind);
  static Insertable<HubSpaceRow> custom({
    Expression<String>? spaceId,
    Expression<String>? app,
    Expression<String>? kind,
    Expression<String>? familyId,
    Expression<int>? cursor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spaceId != null) 'space_id': spaceId,
      if (app != null) 'app': app,
      if (kind != null) 'kind': kind,
      if (familyId != null) 'family_id': familyId,
      if (cursor != null) 'cursor': cursor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HubSpacesCompanion copyWith({
    Value<String>? spaceId,
    Value<String>? app,
    Value<String>? kind,
    Value<String?>? familyId,
    Value<int>? cursor,
    Value<int>? rowid,
  }) {
    return HubSpacesCompanion(
      spaceId: spaceId ?? this.spaceId,
      app: app ?? this.app,
      kind: kind ?? this.kind,
      familyId: familyId ?? this.familyId,
      cursor: cursor ?? this.cursor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spaceId.present) {
      map['space_id'] = Variable<String>(spaceId.value);
    }
    if (app.present) {
      map['app'] = Variable<String>(app.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (familyId.present) {
      map['family_id'] = Variable<String>(familyId.value);
    }
    if (cursor.present) {
      map['cursor'] = Variable<int>(cursor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HubSpacesCompanion(')
          ..write('spaceId: $spaceId, ')
          ..write('app: $app, ')
          ..write('kind: $kind, ')
          ..write('familyId: $familyId, ')
          ..write('cursor: $cursor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HubRecordsTable extends HubRecords
    with TableInfo<$HubRecordsTable, HubRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HubRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spaceIdMeta = const VerificationMeta(
    'spaceId',
  );
  @override
  late final GeneratedColumn<String> spaceId = GeneratedColumn<String>(
    'space_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _collectionMeta = const VerificationMeta(
    'collection',
  );
  @override
  late final GeneratedColumn<String> collection = GeneratedColumn<String>(
    'collection',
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
  static const VerificationMeta _revMeta = const VerificationMeta('rev');
  @override
  late final GeneratedColumn<int> rev = GeneratedColumn<int>(
    'rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pushedHlcMeta = const VerificationMeta(
    'pushedHlc',
  );
  @override
  late final GeneratedColumn<int> pushedHlc = GeneratedColumn<int>(
    'pushed_hlc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    spaceId,
    collection,
    key,
    rev,
    pushedHlc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hub_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<HubRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('space_id')) {
      context.handle(
        _spaceIdMeta,
        spaceId.isAcceptableOrUnknown(data['space_id']!, _spaceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spaceIdMeta);
    }
    if (data.containsKey('collection')) {
      context.handle(
        _collectionMeta,
        collection.isAcceptableOrUnknown(data['collection']!, _collectionMeta),
      );
    } else if (isInserting) {
      context.missing(_collectionMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('rev')) {
      context.handle(
        _revMeta,
        rev.isAcceptableOrUnknown(data['rev']!, _revMeta),
      );
    }
    if (data.containsKey('pushed_hlc')) {
      context.handle(
        _pushedHlcMeta,
        pushedHlc.isAcceptableOrUnknown(data['pushed_hlc']!, _pushedHlcMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spaceId, collection, key};
  @override
  HubRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HubRecordRow(
      spaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}space_id'],
      )!,
      collection: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      rev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rev'],
      )!,
      pushedHlc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pushed_hlc'],
      )!,
    );
  }

  @override
  $HubRecordsTable createAlias(String alias) {
    return $HubRecordsTable(attachedDatabase, alias);
  }
}

class HubRecordRow extends DataClass implements Insertable<HubRecordRow> {
  final String spaceId;
  final String collection;
  final String key;
  final int rev;
  final int pushedHlc;
  const HubRecordRow({
    required this.spaceId,
    required this.collection,
    required this.key,
    required this.rev,
    required this.pushedHlc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['space_id'] = Variable<String>(spaceId);
    map['collection'] = Variable<String>(collection);
    map['key'] = Variable<String>(key);
    map['rev'] = Variable<int>(rev);
    map['pushed_hlc'] = Variable<int>(pushedHlc);
    return map;
  }

  HubRecordsCompanion toCompanion(bool nullToAbsent) {
    return HubRecordsCompanion(
      spaceId: Value(spaceId),
      collection: Value(collection),
      key: Value(key),
      rev: Value(rev),
      pushedHlc: Value(pushedHlc),
    );
  }

  factory HubRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HubRecordRow(
      spaceId: serializer.fromJson<String>(json['spaceId']),
      collection: serializer.fromJson<String>(json['collection']),
      key: serializer.fromJson<String>(json['key']),
      rev: serializer.fromJson<int>(json['rev']),
      pushedHlc: serializer.fromJson<int>(json['pushedHlc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spaceId': serializer.toJson<String>(spaceId),
      'collection': serializer.toJson<String>(collection),
      'key': serializer.toJson<String>(key),
      'rev': serializer.toJson<int>(rev),
      'pushedHlc': serializer.toJson<int>(pushedHlc),
    };
  }

  HubRecordRow copyWith({
    String? spaceId,
    String? collection,
    String? key,
    int? rev,
    int? pushedHlc,
  }) => HubRecordRow(
    spaceId: spaceId ?? this.spaceId,
    collection: collection ?? this.collection,
    key: key ?? this.key,
    rev: rev ?? this.rev,
    pushedHlc: pushedHlc ?? this.pushedHlc,
  );
  HubRecordRow copyWithCompanion(HubRecordsCompanion data) {
    return HubRecordRow(
      spaceId: data.spaceId.present ? data.spaceId.value : this.spaceId,
      collection: data.collection.present
          ? data.collection.value
          : this.collection,
      key: data.key.present ? data.key.value : this.key,
      rev: data.rev.present ? data.rev.value : this.rev,
      pushedHlc: data.pushedHlc.present ? data.pushedHlc.value : this.pushedHlc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HubRecordRow(')
          ..write('spaceId: $spaceId, ')
          ..write('collection: $collection, ')
          ..write('key: $key, ')
          ..write('rev: $rev, ')
          ..write('pushedHlc: $pushedHlc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spaceId, collection, key, rev, pushedHlc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HubRecordRow &&
          other.spaceId == this.spaceId &&
          other.collection == this.collection &&
          other.key == this.key &&
          other.rev == this.rev &&
          other.pushedHlc == this.pushedHlc);
}

class HubRecordsCompanion extends UpdateCompanion<HubRecordRow> {
  final Value<String> spaceId;
  final Value<String> collection;
  final Value<String> key;
  final Value<int> rev;
  final Value<int> pushedHlc;
  final Value<int> rowid;
  const HubRecordsCompanion({
    this.spaceId = const Value.absent(),
    this.collection = const Value.absent(),
    this.key = const Value.absent(),
    this.rev = const Value.absent(),
    this.pushedHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HubRecordsCompanion.insert({
    required String spaceId,
    required String collection,
    required String key,
    this.rev = const Value.absent(),
    this.pushedHlc = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : spaceId = Value(spaceId),
       collection = Value(collection),
       key = Value(key);
  static Insertable<HubRecordRow> custom({
    Expression<String>? spaceId,
    Expression<String>? collection,
    Expression<String>? key,
    Expression<int>? rev,
    Expression<int>? pushedHlc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spaceId != null) 'space_id': spaceId,
      if (collection != null) 'collection': collection,
      if (key != null) 'key': key,
      if (rev != null) 'rev': rev,
      if (pushedHlc != null) 'pushed_hlc': pushedHlc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HubRecordsCompanion copyWith({
    Value<String>? spaceId,
    Value<String>? collection,
    Value<String>? key,
    Value<int>? rev,
    Value<int>? pushedHlc,
    Value<int>? rowid,
  }) {
    return HubRecordsCompanion(
      spaceId: spaceId ?? this.spaceId,
      collection: collection ?? this.collection,
      key: key ?? this.key,
      rev: rev ?? this.rev,
      pushedHlc: pushedHlc ?? this.pushedHlc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spaceId.present) {
      map['space_id'] = Variable<String>(spaceId.value);
    }
    if (collection.present) {
      map['collection'] = Variable<String>(collection.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (rev.present) {
      map['rev'] = Variable<int>(rev.value);
    }
    if (pushedHlc.present) {
      map['pushed_hlc'] = Variable<int>(pushedHlc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HubRecordsCompanion(')
          ..write('spaceId: $spaceId, ')
          ..write('collection: $collection, ')
          ..write('key: $key, ')
          ..write('rev: $rev, ')
          ..write('pushedHlc: $pushedHlc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalSettingsTable localSettings = $LocalSettingsTable(this);
  late final $PeopleTable people = $PeopleTable(this);
  late final $ContactEventsTable contactEvents = $ContactEventsTable(this);
  late final $DailySuggestionsTable dailySuggestions = $DailySuggestionsTable(
    this,
  );
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $FamilyContactsTable familyContacts = $FamilyContactsTable(this);
  late final $FamilyEventsTable familyEvents = $FamilyEventsTable(this);
  late final $HubAccountsTable hubAccounts = $HubAccountsTable(this);
  late final $HubSpacesTable hubSpaces = $HubSpacesTable(this);
  late final $HubRecordsTable hubRecords = $HubRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localSettings,
    people,
    contactEvents,
    dailySuggestions,
    profiles,
    familyContacts,
    familyEvents,
    hubAccounts,
    hubSpaces,
    hubRecords,
  ];
}

typedef $$LocalSettingsTableCreateCompanionBuilder =
    LocalSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$LocalSettingsTableUpdateCompanionBuilder =
    LocalSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$LocalSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalSettingsTable,
          LocalSetting,
          $$LocalSettingsTableFilterComposer,
          $$LocalSettingsTableOrderingComposer,
          $$LocalSettingsTableAnnotationComposer,
          $$LocalSettingsTableCreateCompanionBuilder,
          $$LocalSettingsTableUpdateCompanionBuilder,
          (
            LocalSetting,
            BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
          ),
          LocalSetting,
          PrefetchHooks Function()
        > {
  $$LocalSettingsTableTableManager(_$AppDatabase db, $LocalSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LocalSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => LocalSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSettingsTable, LocalSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalSettingsTable,
                    LocalSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalSettingsTable,
      LocalSetting,
      $$LocalSettingsTableFilterComposer,
      $$LocalSettingsTableOrderingComposer,
      $$LocalSettingsTableAnnotationComposer,
      $$LocalSettingsTableCreateCompanionBuilder,
      $$LocalSettingsTableUpdateCompanionBuilder,
      (
        LocalSetting,
        BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
      ),
      LocalSetting,
      PrefetchHooks Function()
    >;
typedef $$PeopleTableCreateCompanionBuilder = PeopleCompanion Function({
  required String id,
  Value<String?> systemId,
  required String name,
  Value<String?> phone,
  Value<bool> whatsapp,
  Value<Importance?> importance,
  Value<DateTime?> pausedUntil,
  Value<String?> note,
  Value<bool> archived,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<String> profileId,
  Value<String?> familyContactId,
  Value<int> hubHlc,
  Value<String> hubNode,
  Value<int> rowid,
});
typedef $$PeopleTableUpdateCompanionBuilder = PeopleCompanion Function({
  Value<String> id,
  Value<String?> systemId,
  Value<String> name,
  Value<String?> phone,
  Value<bool> whatsapp,
  Value<Importance?> importance,
  Value<DateTime?> pausedUntil,
  Value<String?> note,
  Value<bool> archived,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<String> profileId,
  Value<String?> familyContactId,
  Value<int> hubHlc,
  Value<String> hubNode,
  Value<int> rowid,
});

class $$PeopleTableFilterComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get systemId => $composableBuilder(
    column: $table.systemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Importance?, Importance, int> get importance =>
      $composableBuilder(
        column: $table.importance,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeopleTableOrderingComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get systemId => $composableBuilder(
    column: $table.systemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get whatsapp => $composableBuilder(
    column: $table.whatsapp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importance => $composableBuilder(
    column: $table.importance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeopleTableAnnotationComposer
    extends Composer<_$AppDatabase, $PeopleTable> {
  $$PeopleTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get systemId =>
      $composableBuilder(column: $table.systemId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<bool> get whatsapp =>
      $composableBuilder(column: $table.whatsapp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Importance?, int> get importance =>
      $composableBuilder(
        column: $table.importance,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get pausedUntil => $composableBuilder(
    column: $table.pausedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$PeopleTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PeopleTable,
          Person,
          $$PeopleTableFilterComposer,
          $$PeopleTableOrderingComposer,
          $$PeopleTableAnnotationComposer,
          $$PeopleTableCreateCompanionBuilder,
          $$PeopleTableUpdateCompanionBuilder,
          (Person, BaseReferences<_$AppDatabase, $PeopleTable, Person>),
          Person,
          PrefetchHooks Function()
        > {
  $$PeopleTableTableManager(_$AppDatabase db, $PeopleTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeopleTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeopleTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeopleTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> systemId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<bool> whatsapp = const Value.absent(),
                Value<Importance?> importance = const Value.absent(),
                Value<DateTime?> pausedUntil = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String?> familyContactId = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeopleCompanion(
                id: id,
                systemId: systemId,
                name: name,
                phone: phone,
                whatsapp: whatsapp,
                importance: importance,
                pausedUntil: pausedUntil,
                note: note,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                profileId: profileId,
                familyContactId: familyContactId,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> systemId = const Value.absent(),
                required String name,
                Value<String?> phone = const Value.absent(),
                Value<bool> whatsapp = const Value.absent(),
                Value<Importance?> importance = const Value.absent(),
                Value<DateTime?> pausedUntil = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<String> profileId = const Value.absent(),
                Value<String?> familyContactId = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeopleCompanion.insert(
                id: id,
                systemId: systemId,
                name: name,
                phone: phone,
                whatsapp: whatsapp,
                importance: importance,
                pausedUntil: pausedUntil,
                note: note,
                archived: archived,
                createdAt: createdAt,
                updatedAt: updatedAt,
                profileId: profileId,
                familyContactId: familyContactId,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeopleTable, Person>(table),
                  BaseReferences<_$AppDatabase, $PeopleTable, Person>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeopleTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PeopleTable,
      Person,
      $$PeopleTableFilterComposer,
      $$PeopleTableOrderingComposer,
      $$PeopleTableAnnotationComposer,
      $$PeopleTableCreateCompanionBuilder,
      $$PeopleTableUpdateCompanionBuilder,
      (Person, BaseReferences<_$AppDatabase, $PeopleTable, Person>),
      Person,
      PrefetchHooks Function()
    >;
typedef $$ContactEventsTableCreateCompanionBuilder =
    ContactEventsCompanion Function({
      required String id,
      required String personId,
      required EventKind kind,
      required DateTime at,
      Value<String?> suggestionId,
      Value<bool> deleted,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });
typedef $$ContactEventsTableUpdateCompanionBuilder =
    ContactEventsCompanion Function({
      Value<String> id,
      Value<String> personId,
      Value<EventKind> kind,
      Value<DateTime> at,
      Value<String?> suggestionId,
      Value<bool> deleted,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });

class $$ContactEventsTableFilterComposer
    extends Composer<_$AppDatabase, $ContactEventsTable> {
  $$ContactEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EventKind, EventKind, int> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get suggestionId => $composableBuilder(
    column: $table.suggestionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContactEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $ContactEventsTable> {
  $$ContactEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suggestionId => $composableBuilder(
    column: $table.suggestionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContactEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContactEventsTable> {
  $$ContactEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EventKind, int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get suggestionId => $composableBuilder(
    column: $table.suggestionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$ContactEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContactEventsTable,
          ContactEvent,
          $$ContactEventsTableFilterComposer,
          $$ContactEventsTableOrderingComposer,
          $$ContactEventsTableAnnotationComposer,
          $$ContactEventsTableCreateCompanionBuilder,
          $$ContactEventsTableUpdateCompanionBuilder,
          (
            ContactEvent,
            BaseReferences<_$AppDatabase, $ContactEventsTable, ContactEvent>,
          ),
          ContactEvent,
          PrefetchHooks Function()
        > {
  $$ContactEventsTableTableManager(_$AppDatabase db, $ContactEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContactEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContactEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContactEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> personId = const Value.absent(),
                Value<EventKind> kind = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String?> suggestionId = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactEventsCompanion(
                id: id,
                personId: personId,
                kind: kind,
                at: at,
                suggestionId: suggestionId,
                deleted: deleted,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String personId,
                required EventKind kind,
                required DateTime at,
                Value<String?> suggestionId = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContactEventsCompanion.insert(
                id: id,
                personId: personId,
                kind: kind,
                at: at,
                suggestionId: suggestionId,
                deleted: deleted,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContactEventsTable, ContactEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ContactEventsTable,
                    ContactEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContactEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContactEventsTable,
      ContactEvent,
      $$ContactEventsTableFilterComposer,
      $$ContactEventsTableOrderingComposer,
      $$ContactEventsTableAnnotationComposer,
      $$ContactEventsTableCreateCompanionBuilder,
      $$ContactEventsTableUpdateCompanionBuilder,
      (
        ContactEvent,
        BaseReferences<_$AppDatabase, $ContactEventsTable, ContactEvent>,
      ),
      ContactEvent,
      PrefetchHooks Function()
    >;
typedef $$DailySuggestionsTableCreateCompanionBuilder =
    DailySuggestionsCompanion Function({
      required String id,
      required String day,
      required String personId,
      required SuggestionStatus status,
      required DateTime createdAt,
      Value<String> profileId,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });
typedef $$DailySuggestionsTableUpdateCompanionBuilder =
    DailySuggestionsCompanion Function({
      Value<String> id,
      Value<String> day,
      Value<String> personId,
      Value<SuggestionStatus> status,
      Value<DateTime> createdAt,
      Value<String> profileId,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });

class $$DailySuggestionsTableFilterComposer
    extends Composer<_$AppDatabase, $DailySuggestionsTable> {
  $$DailySuggestionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SuggestionStatus, SuggestionStatus, int>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailySuggestionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailySuggestionsTable> {
  $$DailySuggestionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get personId => $composableBuilder(
    column: $table.personId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailySuggestionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailySuggestionsTable> {
  $$DailySuggestionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get personId =>
      $composableBuilder(column: $table.personId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SuggestionStatus, int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$DailySuggestionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailySuggestionsTable,
          DailySuggestion,
          $$DailySuggestionsTableFilterComposer,
          $$DailySuggestionsTableOrderingComposer,
          $$DailySuggestionsTableAnnotationComposer,
          $$DailySuggestionsTableCreateCompanionBuilder,
          $$DailySuggestionsTableUpdateCompanionBuilder,
          (
            DailySuggestion,
            BaseReferences<
              _$AppDatabase,
              $DailySuggestionsTable,
              DailySuggestion
            >,
          ),
          DailySuggestion,
          PrefetchHooks Function()
        > {
  $$DailySuggestionsTableTableManager(
    _$AppDatabase db,
    $DailySuggestionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailySuggestionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailySuggestionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailySuggestionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String> personId = const Value.absent(),
                Value<SuggestionStatus> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySuggestionsCompanion(
                id: id,
                day: day,
                personId: personId,
                status: status,
                createdAt: createdAt,
                profileId: profileId,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String day,
                required String personId,
                required SuggestionStatus status,
                required DateTime createdAt,
                Value<String> profileId = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailySuggestionsCompanion.insert(
                id: id,
                day: day,
                personId: personId,
                status: status,
                createdAt: createdAt,
                profileId: profileId,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DailySuggestionsTable, DailySuggestion>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DailySuggestionsTable,
                    DailySuggestion
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailySuggestionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailySuggestionsTable,
      DailySuggestion,
      $$DailySuggestionsTableFilterComposer,
      $$DailySuggestionsTableOrderingComposer,
      $$DailySuggestionsTableAnnotationComposer,
      $$DailySuggestionsTableCreateCompanionBuilder,
      $$DailySuggestionsTableUpdateCompanionBuilder,
      (
        DailySuggestion,
        BaseReferences<_$AppDatabase, $DailySuggestionsTable, DailySuggestion>,
      ),
      DailySuggestion,
      PrefetchHooks Function()
    >;
typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required String name,
  Value<String> short,
  Value<String> color,
  Value<String> kind,
  Value<String?> userId,
  Value<String> extra,
  Value<bool> deleted,
  required DateTime createdAt,
  Value<int> hubHlc,
  Value<String> hubNode,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> short,
  Value<String> color,
  Value<String> kind,
  Value<String?> userId,
  Value<String> extra,
  Value<bool> deleted,
  Value<DateTime> createdAt,
  Value<int> hubHlc,
  Value<String> hubNode,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get short =>
      $composableBuilder(column: $table.short, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get extra =>
      $composableBuilder(column: $table.extra, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> short = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                name: name,
                short: short,
                color: color,
                kind: kind,
                userId: userId,
                extra: extra,
                deleted: deleted,
                createdAt: createdAt,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> short = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                required DateTime createdAt,
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                name: name,
                short: short,
                color: color,
                kind: kind,
                userId: userId,
                extra: extra,
                deleted: deleted,
                createdAt: createdAt,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, Profile>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$FamilyContactsTableCreateCompanionBuilder =
    FamilyContactsCompanion Function({
      required String id,
      required String name,
      required String sharedBy,
      Value<bool> deleted,
      required DateTime createdAt,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });
typedef $$FamilyContactsTableUpdateCompanionBuilder =
    FamilyContactsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> sharedBy,
      Value<bool> deleted,
      Value<DateTime> createdAt,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });

class $$FamilyContactsTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyContactsTable> {
  $$FamilyContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sharedBy => $composableBuilder(
    column: $table.sharedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FamilyContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyContactsTable> {
  $$FamilyContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sharedBy => $composableBuilder(
    column: $table.sharedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FamilyContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyContactsTable> {
  $$FamilyContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get sharedBy =>
      $composableBuilder(column: $table.sharedBy, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$FamilyContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamilyContactsTable,
          FamilyContact,
          $$FamilyContactsTableFilterComposer,
          $$FamilyContactsTableOrderingComposer,
          $$FamilyContactsTableAnnotationComposer,
          $$FamilyContactsTableCreateCompanionBuilder,
          $$FamilyContactsTableUpdateCompanionBuilder,
          (
            FamilyContact,
            BaseReferences<_$AppDatabase, $FamilyContactsTable, FamilyContact>,
          ),
          FamilyContact,
          PrefetchHooks Function()
        > {
  $$FamilyContactsTableTableManager(
    _$AppDatabase db,
    $FamilyContactsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyContactsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> sharedBy = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyContactsCompanion(
                id: id,
                name: name,
                sharedBy: sharedBy,
                deleted: deleted,
                createdAt: createdAt,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String sharedBy,
                Value<bool> deleted = const Value.absent(),
                required DateTime createdAt,
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyContactsCompanion.insert(
                id: id,
                name: name,
                sharedBy: sharedBy,
                deleted: deleted,
                createdAt: createdAt,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FamilyContactsTable, FamilyContact>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FamilyContactsTable,
                    FamilyContact
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FamilyContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamilyContactsTable,
      FamilyContact,
      $$FamilyContactsTableFilterComposer,
      $$FamilyContactsTableOrderingComposer,
      $$FamilyContactsTableAnnotationComposer,
      $$FamilyContactsTableCreateCompanionBuilder,
      $$FamilyContactsTableUpdateCompanionBuilder,
      (
        FamilyContact,
        BaseReferences<_$AppDatabase, $FamilyContactsTable, FamilyContact>,
      ),
      FamilyContact,
      PrefetchHooks Function()
    >;
typedef $$FamilyEventsTableCreateCompanionBuilder =
    FamilyEventsCompanion Function({
      required String id,
      required String familyContactId,
      required String profileId,
      required EventKind kind,
      required DateTime at,
      Value<bool> deleted,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });
typedef $$FamilyEventsTableUpdateCompanionBuilder =
    FamilyEventsCompanion Function({
      Value<String> id,
      Value<String> familyContactId,
      Value<String> profileId,
      Value<EventKind> kind,
      Value<DateTime> at,
      Value<bool> deleted,
      Value<int> hubHlc,
      Value<String> hubNode,
      Value<int> rowid,
    });

class $$FamilyEventsTableFilterComposer
    extends Composer<_$AppDatabase, $FamilyEventsTable> {
  $$FamilyEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EventKind, EventKind, int> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FamilyEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $FamilyEventsTable> {
  $$FamilyEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubHlc => $composableBuilder(
    column: $table.hubHlc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FamilyEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FamilyEventsTable> {
  $$FamilyEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get familyContactId => $composableBuilder(
    column: $table.familyContactId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EventKind, int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubHlc =>
      $composableBuilder(column: $table.hubHlc, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);
}

class $$FamilyEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FamilyEventsTable,
          FamilyEvent,
          $$FamilyEventsTableFilterComposer,
          $$FamilyEventsTableOrderingComposer,
          $$FamilyEventsTableAnnotationComposer,
          $$FamilyEventsTableCreateCompanionBuilder,
          $$FamilyEventsTableUpdateCompanionBuilder,
          (
            FamilyEvent,
            BaseReferences<_$AppDatabase, $FamilyEventsTable, FamilyEvent>,
          ),
          FamilyEvent,
          PrefetchHooks Function()
        > {
  $$FamilyEventsTableTableManager(_$AppDatabase db, $FamilyEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FamilyEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FamilyEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FamilyEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> familyContactId = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<EventKind> kind = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyEventsCompanion(
                id: id,
                familyContactId: familyContactId,
                profileId: profileId,
                kind: kind,
                at: at,
                deleted: deleted,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String familyContactId,
                required String profileId,
                required EventKind kind,
                required DateTime at,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubHlc = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FamilyEventsCompanion.insert(
                id: id,
                familyContactId: familyContactId,
                profileId: profileId,
                kind: kind,
                at: at,
                deleted: deleted,
                hubHlc: hubHlc,
                hubNode: hubNode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FamilyEventsTable, FamilyEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FamilyEventsTable,
                    FamilyEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FamilyEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FamilyEventsTable,
      FamilyEvent,
      $$FamilyEventsTableFilterComposer,
      $$FamilyEventsTableOrderingComposer,
      $$FamilyEventsTableAnnotationComposer,
      $$FamilyEventsTableCreateCompanionBuilder,
      $$FamilyEventsTableUpdateCompanionBuilder,
      (
        FamilyEvent,
        BaseReferences<_$AppDatabase, $FamilyEventsTable, FamilyEvent>,
      ),
      FamilyEvent,
      PrefetchHooks Function()
    >;
typedef $$HubAccountsTableCreateCompanionBuilder =
    HubAccountsCompanion Function({Value<int> id, required String json});
typedef $$HubAccountsTableUpdateCompanionBuilder =
    HubAccountsCompanion Function({Value<int> id, Value<String> json});

class $$HubAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $HubAccountsTable> {
  $$HubAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HubAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $HubAccountsTable> {
  $$HubAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HubAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HubAccountsTable> {
  $$HubAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);
}

class $$HubAccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HubAccountsTable,
          HubAccountRow,
          $$HubAccountsTableFilterComposer,
          $$HubAccountsTableOrderingComposer,
          $$HubAccountsTableAnnotationComposer,
          $$HubAccountsTableCreateCompanionBuilder,
          $$HubAccountsTableUpdateCompanionBuilder,
          (
            HubAccountRow,
            BaseReferences<_$AppDatabase, $HubAccountsTable, HubAccountRow>,
          ),
          HubAccountRow,
          PrefetchHooks Function()
        > {
  $$HubAccountsTableTableManager(_$AppDatabase db, $HubAccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HubAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HubAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HubAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> json = const Value.absent(),
          }) => HubAccountsCompanion(id: id, json: json),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String json,
          }) => HubAccountsCompanion.insert(id: id, json: json),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HubAccountsTable, HubAccountRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HubAccountsTable,
                    HubAccountRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HubAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HubAccountsTable,
      HubAccountRow,
      $$HubAccountsTableFilterComposer,
      $$HubAccountsTableOrderingComposer,
      $$HubAccountsTableAnnotationComposer,
      $$HubAccountsTableCreateCompanionBuilder,
      $$HubAccountsTableUpdateCompanionBuilder,
      (
        HubAccountRow,
        BaseReferences<_$AppDatabase, $HubAccountsTable, HubAccountRow>,
      ),
      HubAccountRow,
      PrefetchHooks Function()
    >;
typedef $$HubSpacesTableCreateCompanionBuilder = HubSpacesCompanion Function({
  required String spaceId,
  required String app,
  required String kind,
  Value<String?> familyId,
  Value<int> cursor,
  Value<int> rowid,
});
typedef $$HubSpacesTableUpdateCompanionBuilder = HubSpacesCompanion Function({
  Value<String> spaceId,
  Value<String> app,
  Value<String> kind,
  Value<String?> familyId,
  Value<int> cursor,
  Value<int> rowid,
});

class $$HubSpacesTableFilterComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get app => $composableBuilder(
    column: $table.app,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyId => $composableBuilder(
    column: $table.familyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HubSpacesTableOrderingComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get app => $composableBuilder(
    column: $table.app,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyId => $composableBuilder(
    column: $table.familyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HubSpacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spaceId =>
      $composableBuilder(column: $table.spaceId, builder: (column) => column);

  GeneratedColumn<String> get app =>
      $composableBuilder(column: $table.app, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get familyId =>
      $composableBuilder(column: $table.familyId, builder: (column) => column);

  GeneratedColumn<int> get cursor =>
      $composableBuilder(column: $table.cursor, builder: (column) => column);
}

class $$HubSpacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HubSpacesTable,
          HubSpaceRow,
          $$HubSpacesTableFilterComposer,
          $$HubSpacesTableOrderingComposer,
          $$HubSpacesTableAnnotationComposer,
          $$HubSpacesTableCreateCompanionBuilder,
          $$HubSpacesTableUpdateCompanionBuilder,
          (
            HubSpaceRow,
            BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpaceRow>,
          ),
          HubSpaceRow,
          PrefetchHooks Function()
        > {
  $$HubSpacesTableTableManager(_$AppDatabase db, $HubSpacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HubSpacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HubSpacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HubSpacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> spaceId = const Value.absent(),
                Value<String> app = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> familyId = const Value.absent(),
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubSpacesCompanion(
                spaceId: spaceId,
                app: app,
                kind: kind,
                familyId: familyId,
                cursor: cursor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String spaceId,
                required String app,
                required String kind,
                Value<String?> familyId = const Value.absent(),
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubSpacesCompanion.insert(
                spaceId: spaceId,
                app: app,
                kind: kind,
                familyId: familyId,
                cursor: cursor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HubSpacesTable, HubSpaceRow>(table),
                  BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpaceRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HubSpacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HubSpacesTable,
      HubSpaceRow,
      $$HubSpacesTableFilterComposer,
      $$HubSpacesTableOrderingComposer,
      $$HubSpacesTableAnnotationComposer,
      $$HubSpacesTableCreateCompanionBuilder,
      $$HubSpacesTableUpdateCompanionBuilder,
      (
        HubSpaceRow,
        BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpaceRow>,
      ),
      HubSpaceRow,
      PrefetchHooks Function()
    >;
typedef $$HubRecordsTableCreateCompanionBuilder = HubRecordsCompanion Function({
  required String spaceId,
  required String collection,
  required String key,
  Value<int> rev,
  Value<int> pushedHlc,
  Value<int> rowid,
});
typedef $$HubRecordsTableUpdateCompanionBuilder = HubRecordsCompanion Function({
  Value<String> spaceId,
  Value<String> collection,
  Value<String> key,
  Value<int> rev,
  Value<int> pushedHlc,
  Value<int> rowid,
});

class $$HubRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HubRecordsTable> {
  $$HubRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rev => $composableBuilder(
    column: $table.rev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pushedHlc => $composableBuilder(
    column: $table.pushedHlc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HubRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HubRecordsTable> {
  $$HubRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rev => $composableBuilder(
    column: $table.rev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pushedHlc => $composableBuilder(
    column: $table.pushedHlc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HubRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HubRecordsTable> {
  $$HubRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spaceId =>
      $composableBuilder(column: $table.spaceId, builder: (column) => column);

  GeneratedColumn<String> get collection => $composableBuilder(
    column: $table.collection,
    builder: (column) => column,
  );

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get rev =>
      $composableBuilder(column: $table.rev, builder: (column) => column);

  GeneratedColumn<int> get pushedHlc =>
      $composableBuilder(column: $table.pushedHlc, builder: (column) => column);
}

class $$HubRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HubRecordsTable,
          HubRecordRow,
          $$HubRecordsTableFilterComposer,
          $$HubRecordsTableOrderingComposer,
          $$HubRecordsTableAnnotationComposer,
          $$HubRecordsTableCreateCompanionBuilder,
          $$HubRecordsTableUpdateCompanionBuilder,
          (
            HubRecordRow,
            BaseReferences<_$AppDatabase, $HubRecordsTable, HubRecordRow>,
          ),
          HubRecordRow,
          PrefetchHooks Function()
        > {
  $$HubRecordsTableTableManager(_$AppDatabase db, $HubRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HubRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HubRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HubRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> spaceId = const Value.absent(),
                Value<String> collection = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<int> rev = const Value.absent(),
                Value<int> pushedHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubRecordsCompanion(
                spaceId: spaceId,
                collection: collection,
                key: key,
                rev: rev,
                pushedHlc: pushedHlc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String spaceId,
                required String collection,
                required String key,
                Value<int> rev = const Value.absent(),
                Value<int> pushedHlc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubRecordsCompanion.insert(
                spaceId: spaceId,
                collection: collection,
                key: key,
                rev: rev,
                pushedHlc: pushedHlc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HubRecordsTable, HubRecordRow>(table),
                  BaseReferences<_$AppDatabase, $HubRecordsTable, HubRecordRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HubRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HubRecordsTable,
      HubRecordRow,
      $$HubRecordsTableFilterComposer,
      $$HubRecordsTableOrderingComposer,
      $$HubRecordsTableAnnotationComposer,
      $$HubRecordsTableCreateCompanionBuilder,
      $$HubRecordsTableUpdateCompanionBuilder,
      (
        HubRecordRow,
        BaseReferences<_$AppDatabase, $HubRecordsTable, HubRecordRow>,
      ),
      HubRecordRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalSettingsTableTableManager get localSettings =>
      $$LocalSettingsTableTableManager(_db, _db.localSettings);
  $$PeopleTableTableManager get people =>
      $$PeopleTableTableManager(_db, _db.people);
  $$ContactEventsTableTableManager get contactEvents =>
      $$ContactEventsTableTableManager(_db, _db.contactEvents);
  $$DailySuggestionsTableTableManager get dailySuggestions =>
      $$DailySuggestionsTableTableManager(_db, _db.dailySuggestions);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$FamilyContactsTableTableManager get familyContacts =>
      $$FamilyContactsTableTableManager(_db, _db.familyContacts);
  $$FamilyEventsTableTableManager get familyEvents =>
      $$FamilyEventsTableTableManager(_db, _db.familyEvents);
  $$HubAccountsTableTableManager get hubAccounts =>
      $$HubAccountsTableTableManager(_db, _db.hubAccounts);
  $$HubSpacesTableTableManager get hubSpaces =>
      $$HubSpacesTableTableManager(_db, _db.hubSpaces);
  $$HubRecordsTableTableManager get hubRecords =>
      $$HubRecordsTableTableManager(_db, _db.hubRecords);
}
