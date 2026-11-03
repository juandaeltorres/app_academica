// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_datos.dart';

// ignore_for_file: type=lint
class $PerfilesTable extends Perfiles
    with TableInfo<$PerfilesTable, PerfilFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _institucionMeta = const VerificationMeta(
    'institucion',
  );
  @override
  late final GeneratedColumn<String> institucion = GeneratedColumn<String>(
    'institucion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programaMeta = const VerificationMeta(
    'programa',
  );
  @override
  late final GeneratedColumn<String> programa = GeneratedColumn<String>(
    'programa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notaMinimaMeta = const VerificationMeta(
    'notaMinima',
  );
  @override
  late final GeneratedColumn<int> notaMinima = GeneratedColumn<int>(
    'nota_minima',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notaMaximaMeta = const VerificationMeta(
    'notaMaxima',
  );
  @override
  late final GeneratedColumn<int> notaMaxima = GeneratedColumn<int>(
    'nota_maxima',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notaAprobatoriaMeta = const VerificationMeta(
    'notaAprobatoria',
  );
  @override
  late final GeneratedColumn<int> notaAprobatoria = GeneratedColumn<int>(
    'nota_aprobatoria',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _decimalesMeta = const VerificationMeta(
    'decimales',
  );
  @override
  late final GeneratedColumn<int> decimales = GeneratedColumn<int>(
    'decimales',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ModoRedondeo, String>
  modoRedondeo = GeneratedColumn<String>(
    'modo_redondeo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ModoRedondeo>($PerfilesTable.$convertermodoRedondeo);
  static const VerificationMeta _redondearIntermediasMeta =
      const VerificationMeta('redondearIntermedias');
  @override
  late final GeneratedColumn<bool> redondearIntermedias = GeneratedColumn<bool>(
    'redondear_intermedias',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("redondear_intermedias" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    institucion,
    programa,
    notaMinima,
    notaMaxima,
    notaAprobatoria,
    decimales,
    modoRedondeo,
    redondearIntermedias,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfilFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('institucion')) {
      context.handle(
        _institucionMeta,
        institucion.isAcceptableOrUnknown(
          data['institucion']!,
          _institucionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_institucionMeta);
    }
    if (data.containsKey('programa')) {
      context.handle(
        _programaMeta,
        programa.isAcceptableOrUnknown(data['programa']!, _programaMeta),
      );
    } else if (isInserting) {
      context.missing(_programaMeta);
    }
    if (data.containsKey('nota_minima')) {
      context.handle(
        _notaMinimaMeta,
        notaMinima.isAcceptableOrUnknown(data['nota_minima']!, _notaMinimaMeta),
      );
    } else if (isInserting) {
      context.missing(_notaMinimaMeta);
    }
    if (data.containsKey('nota_maxima')) {
      context.handle(
        _notaMaximaMeta,
        notaMaxima.isAcceptableOrUnknown(data['nota_maxima']!, _notaMaximaMeta),
      );
    } else if (isInserting) {
      context.missing(_notaMaximaMeta);
    }
    if (data.containsKey('nota_aprobatoria')) {
      context.handle(
        _notaAprobatoriaMeta,
        notaAprobatoria.isAcceptableOrUnknown(
          data['nota_aprobatoria']!,
          _notaAprobatoriaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_notaAprobatoriaMeta);
    }
    if (data.containsKey('decimales')) {
      context.handle(
        _decimalesMeta,
        decimales.isAcceptableOrUnknown(data['decimales']!, _decimalesMeta),
      );
    } else if (isInserting) {
      context.missing(_decimalesMeta);
    }
    if (data.containsKey('redondear_intermedias')) {
      context.handle(
        _redondearIntermediasMeta,
        redondearIntermedias.isAcceptableOrUnknown(
          data['redondear_intermedias']!,
          _redondearIntermediasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_redondearIntermediasMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PerfilFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfilFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      institucion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institucion'],
      )!,
      programa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}programa'],
      )!,
      notaMinima: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota_minima'],
      )!,
      notaMaxima: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota_maxima'],
      )!,
      notaAprobatoria: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota_aprobatoria'],
      )!,
      decimales: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}decimales'],
      )!,
      modoRedondeo: $PerfilesTable.$convertermodoRedondeo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}modo_redondeo'],
        )!,
      ),
      redondearIntermedias: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}redondear_intermedias'],
      )!,
    );
  }

  @override
  $PerfilesTable createAlias(String alias) {
    return $PerfilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ModoRedondeo, String, String>
  $convertermodoRedondeo = const EnumNameConverter<ModoRedondeo>(
    ModoRedondeo.values,
  );
}

class PerfilFila extends DataClass implements Insertable<PerfilFila> {
  final int id;
  final String nombre;
  final String institucion;
  final String programa;
  final int notaMinima;
  final int notaMaxima;
  final int notaAprobatoria;
  final int decimales;
  final ModoRedondeo modoRedondeo;
  final bool redondearIntermedias;
  const PerfilFila({
    required this.id,
    required this.nombre,
    required this.institucion,
    required this.programa,
    required this.notaMinima,
    required this.notaMaxima,
    required this.notaAprobatoria,
    required this.decimales,
    required this.modoRedondeo,
    required this.redondearIntermedias,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['institucion'] = Variable<String>(institucion);
    map['programa'] = Variable<String>(programa);
    map['nota_minima'] = Variable<int>(notaMinima);
    map['nota_maxima'] = Variable<int>(notaMaxima);
    map['nota_aprobatoria'] = Variable<int>(notaAprobatoria);
    map['decimales'] = Variable<int>(decimales);
    {
      map['modo_redondeo'] = Variable<String>(
        $PerfilesTable.$convertermodoRedondeo.toSql(modoRedondeo),
      );
    }
    map['redondear_intermedias'] = Variable<bool>(redondearIntermedias);
    return map;
  }

  PerfilesCompanion toCompanion(bool nullToAbsent) {
    return PerfilesCompanion(
      id: Value(id),
      nombre: Value(nombre),
      institucion: Value(institucion),
      programa: Value(programa),
      notaMinima: Value(notaMinima),
      notaMaxima: Value(notaMaxima),
      notaAprobatoria: Value(notaAprobatoria),
      decimales: Value(decimales),
      modoRedondeo: Value(modoRedondeo),
      redondearIntermedias: Value(redondearIntermedias),
    );
  }

  factory PerfilFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfilFila(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      institucion: serializer.fromJson<String>(json['institucion']),
      programa: serializer.fromJson<String>(json['programa']),
      notaMinima: serializer.fromJson<int>(json['notaMinima']),
      notaMaxima: serializer.fromJson<int>(json['notaMaxima']),
      notaAprobatoria: serializer.fromJson<int>(json['notaAprobatoria']),
      decimales: serializer.fromJson<int>(json['decimales']),
      modoRedondeo: $PerfilesTable.$convertermodoRedondeo.fromJson(
        serializer.fromJson<String>(json['modoRedondeo']),
      ),
      redondearIntermedias: serializer.fromJson<bool>(
        json['redondearIntermedias'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'institucion': serializer.toJson<String>(institucion),
      'programa': serializer.toJson<String>(programa),
      'notaMinima': serializer.toJson<int>(notaMinima),
      'notaMaxima': serializer.toJson<int>(notaMaxima),
      'notaAprobatoria': serializer.toJson<int>(notaAprobatoria),
      'decimales': serializer.toJson<int>(decimales),
      'modoRedondeo': serializer.toJson<String>(
        $PerfilesTable.$convertermodoRedondeo.toJson(modoRedondeo),
      ),
      'redondearIntermedias': serializer.toJson<bool>(redondearIntermedias),
    };
  }

  PerfilFila copyWith({
    int? id,
    String? nombre,
    String? institucion,
    String? programa,
    int? notaMinima,
    int? notaMaxima,
    int? notaAprobatoria,
    int? decimales,
    ModoRedondeo? modoRedondeo,
    bool? redondearIntermedias,
  }) => PerfilFila(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    institucion: institucion ?? this.institucion,
    programa: programa ?? this.programa,
    notaMinima: notaMinima ?? this.notaMinima,
    notaMaxima: notaMaxima ?? this.notaMaxima,
    notaAprobatoria: notaAprobatoria ?? this.notaAprobatoria,
    decimales: decimales ?? this.decimales,
    modoRedondeo: modoRedondeo ?? this.modoRedondeo,
    redondearIntermedias: redondearIntermedias ?? this.redondearIntermedias,
  );
  PerfilFila copyWithCompanion(PerfilesCompanion data) {
    return PerfilFila(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      institucion: data.institucion.present
          ? data.institucion.value
          : this.institucion,
      programa: data.programa.present ? data.programa.value : this.programa,
      notaMinima: data.notaMinima.present
          ? data.notaMinima.value
          : this.notaMinima,
      notaMaxima: data.notaMaxima.present
          ? data.notaMaxima.value
          : this.notaMaxima,
      notaAprobatoria: data.notaAprobatoria.present
          ? data.notaAprobatoria.value
          : this.notaAprobatoria,
      decimales: data.decimales.present ? data.decimales.value : this.decimales,
      modoRedondeo: data.modoRedondeo.present
          ? data.modoRedondeo.value
          : this.modoRedondeo,
      redondearIntermedias: data.redondearIntermedias.present
          ? data.redondearIntermedias.value
          : this.redondearIntermedias,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfilFila(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('institucion: $institucion, ')
          ..write('programa: $programa, ')
          ..write('notaMinima: $notaMinima, ')
          ..write('notaMaxima: $notaMaxima, ')
          ..write('notaAprobatoria: $notaAprobatoria, ')
          ..write('decimales: $decimales, ')
          ..write('modoRedondeo: $modoRedondeo, ')
          ..write('redondearIntermedias: $redondearIntermedias')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nombre,
    institucion,
    programa,
    notaMinima,
    notaMaxima,
    notaAprobatoria,
    decimales,
    modoRedondeo,
    redondearIntermedias,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfilFila &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.institucion == this.institucion &&
          other.programa == this.programa &&
          other.notaMinima == this.notaMinima &&
          other.notaMaxima == this.notaMaxima &&
          other.notaAprobatoria == this.notaAprobatoria &&
          other.decimales == this.decimales &&
          other.modoRedondeo == this.modoRedondeo &&
          other.redondearIntermedias == this.redondearIntermedias);
}

class PerfilesCompanion extends UpdateCompanion<PerfilFila> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<String> institucion;
  final Value<String> programa;
  final Value<int> notaMinima;
  final Value<int> notaMaxima;
  final Value<int> notaAprobatoria;
  final Value<int> decimales;
  final Value<ModoRedondeo> modoRedondeo;
  final Value<bool> redondearIntermedias;
  const PerfilesCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.institucion = const Value.absent(),
    this.programa = const Value.absent(),
    this.notaMinima = const Value.absent(),
    this.notaMaxima = const Value.absent(),
    this.notaAprobatoria = const Value.absent(),
    this.decimales = const Value.absent(),
    this.modoRedondeo = const Value.absent(),
    this.redondearIntermedias = const Value.absent(),
  });
  PerfilesCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    required String institucion,
    required String programa,
    required int notaMinima,
    required int notaMaxima,
    required int notaAprobatoria,
    required int decimales,
    required ModoRedondeo modoRedondeo,
    required bool redondearIntermedias,
  }) : nombre = Value(nombre),
       institucion = Value(institucion),
       programa = Value(programa),
       notaMinima = Value(notaMinima),
       notaMaxima = Value(notaMaxima),
       notaAprobatoria = Value(notaAprobatoria),
       decimales = Value(decimales),
       modoRedondeo = Value(modoRedondeo),
       redondearIntermedias = Value(redondearIntermedias);
  static Insertable<PerfilFila> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<String>? institucion,
    Expression<String>? programa,
    Expression<int>? notaMinima,
    Expression<int>? notaMaxima,
    Expression<int>? notaAprobatoria,
    Expression<int>? decimales,
    Expression<String>? modoRedondeo,
    Expression<bool>? redondearIntermedias,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (institucion != null) 'institucion': institucion,
      if (programa != null) 'programa': programa,
      if (notaMinima != null) 'nota_minima': notaMinima,
      if (notaMaxima != null) 'nota_maxima': notaMaxima,
      if (notaAprobatoria != null) 'nota_aprobatoria': notaAprobatoria,
      if (decimales != null) 'decimales': decimales,
      if (modoRedondeo != null) 'modo_redondeo': modoRedondeo,
      if (redondearIntermedias != null)
        'redondear_intermedias': redondearIntermedias,
    });
  }

  PerfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<String>? institucion,
    Value<String>? programa,
    Value<int>? notaMinima,
    Value<int>? notaMaxima,
    Value<int>? notaAprobatoria,
    Value<int>? decimales,
    Value<ModoRedondeo>? modoRedondeo,
    Value<bool>? redondearIntermedias,
  }) {
    return PerfilesCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      institucion: institucion ?? this.institucion,
      programa: programa ?? this.programa,
      notaMinima: notaMinima ?? this.notaMinima,
      notaMaxima: notaMaxima ?? this.notaMaxima,
      notaAprobatoria: notaAprobatoria ?? this.notaAprobatoria,
      decimales: decimales ?? this.decimales,
      modoRedondeo: modoRedondeo ?? this.modoRedondeo,
      redondearIntermedias: redondearIntermedias ?? this.redondearIntermedias,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (institucion.present) {
      map['institucion'] = Variable<String>(institucion.value);
    }
    if (programa.present) {
      map['programa'] = Variable<String>(programa.value);
    }
    if (notaMinima.present) {
      map['nota_minima'] = Variable<int>(notaMinima.value);
    }
    if (notaMaxima.present) {
      map['nota_maxima'] = Variable<int>(notaMaxima.value);
    }
    if (notaAprobatoria.present) {
      map['nota_aprobatoria'] = Variable<int>(notaAprobatoria.value);
    }
    if (decimales.present) {
      map['decimales'] = Variable<int>(decimales.value);
    }
    if (modoRedondeo.present) {
      map['modo_redondeo'] = Variable<String>(
        $PerfilesTable.$convertermodoRedondeo.toSql(modoRedondeo.value),
      );
    }
    if (redondearIntermedias.present) {
      map['redondear_intermedias'] = Variable<bool>(redondearIntermedias.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfilesCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('institucion: $institucion, ')
          ..write('programa: $programa, ')
          ..write('notaMinima: $notaMinima, ')
          ..write('notaMaxima: $notaMaxima, ')
          ..write('notaAprobatoria: $notaAprobatoria, ')
          ..write('decimales: $decimales, ')
          ..write('modoRedondeo: $modoRedondeo, ')
          ..write('redondearIntermedias: $redondearIntermedias')
          ..write(')'))
        .toString();
  }
}

class $SemestresTable extends Semestres
    with TableInfo<$SemestresTable, SemestreFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SemestresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaInicioMeta = const VerificationMeta(
    'fechaInicio',
  );
  @override
  late final GeneratedColumn<DateTime> fechaInicio = GeneratedColumn<DateTime>(
    'fecha_inicio',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaFinMeta = const VerificationMeta(
    'fechaFin',
  );
  @override
  late final GeneratedColumn<DateTime> fechaFin = GeneratedColumn<DateTime>(
    'fecha_fin',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nombre,
    fechaInicio,
    fechaFin,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'semestres';
  @override
  VerificationContext validateIntegrity(
    Insertable<SemestreFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('fecha_inicio')) {
      context.handle(
        _fechaInicioMeta,
        fechaInicio.isAcceptableOrUnknown(
          data['fecha_inicio']!,
          _fechaInicioMeta,
        ),
      );
    }
    if (data.containsKey('fecha_fin')) {
      context.handle(
        _fechaFinMeta,
        fechaFin.isAcceptableOrUnknown(data['fecha_fin']!, _fechaFinMeta),
      );
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SemestreFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SemestreFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      fechaInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_inicio'],
      ),
      fechaFin: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_fin'],
      ),
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $SemestresTable createAlias(String alias) {
    return $SemestresTable(attachedDatabase, alias);
  }
}

class SemestreFila extends DataClass implements Insertable<SemestreFila> {
  final int id;
  final String nombre;
  final DateTime? fechaInicio;
  final DateTime? fechaFin;
  final bool activo;
  const SemestreFila({
    required this.id,
    required this.nombre,
    this.fechaInicio,
    this.fechaFin,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || fechaInicio != null) {
      map['fecha_inicio'] = Variable<DateTime>(fechaInicio);
    }
    if (!nullToAbsent || fechaFin != null) {
      map['fecha_fin'] = Variable<DateTime>(fechaFin);
    }
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  SemestresCompanion toCompanion(bool nullToAbsent) {
    return SemestresCompanion(
      id: Value(id),
      nombre: Value(nombre),
      fechaInicio: fechaInicio == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaInicio),
      fechaFin: fechaFin == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaFin),
      activo: Value(activo),
    );
  }

  factory SemestreFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SemestreFila(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      fechaInicio: serializer.fromJson<DateTime?>(json['fechaInicio']),
      fechaFin: serializer.fromJson<DateTime?>(json['fechaFin']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'fechaInicio': serializer.toJson<DateTime?>(fechaInicio),
      'fechaFin': serializer.toJson<DateTime?>(fechaFin),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  SemestreFila copyWith({
    int? id,
    String? nombre,
    Value<DateTime?> fechaInicio = const Value.absent(),
    Value<DateTime?> fechaFin = const Value.absent(),
    bool? activo,
  }) => SemestreFila(
    id: id ?? this.id,
    nombre: nombre ?? this.nombre,
    fechaInicio: fechaInicio.present ? fechaInicio.value : this.fechaInicio,
    fechaFin: fechaFin.present ? fechaFin.value : this.fechaFin,
    activo: activo ?? this.activo,
  );
  SemestreFila copyWithCompanion(SemestresCompanion data) {
    return SemestreFila(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      fechaInicio: data.fechaInicio.present
          ? data.fechaInicio.value
          : this.fechaInicio,
      fechaFin: data.fechaFin.present ? data.fechaFin.value : this.fechaFin,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SemestreFila(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, fechaInicio, fechaFin, activo);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SemestreFila &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.fechaInicio == this.fechaInicio &&
          other.fechaFin == this.fechaFin &&
          other.activo == this.activo);
}

class SemestresCompanion extends UpdateCompanion<SemestreFila> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<DateTime?> fechaInicio;
  final Value<DateTime?> fechaFin;
  final Value<bool> activo;
  const SemestresCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.activo = const Value.absent(),
  });
  SemestresCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.fechaInicio = const Value.absent(),
    this.fechaFin = const Value.absent(),
    this.activo = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<SemestreFila> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<DateTime>? fechaInicio,
    Expression<DateTime>? fechaFin,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (fechaInicio != null) 'fecha_inicio': fechaInicio,
      if (fechaFin != null) 'fecha_fin': fechaFin,
      if (activo != null) 'activo': activo,
    });
  }

  SemestresCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<DateTime?>? fechaInicio,
    Value<DateTime?>? fechaFin,
    Value<bool>? activo,
  }) {
    return SemestresCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      fechaFin: fechaFin ?? this.fechaFin,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (fechaInicio.present) {
      map['fecha_inicio'] = Variable<DateTime>(fechaInicio.value);
    }
    if (fechaFin.present) {
      map['fecha_fin'] = Variable<DateTime>(fechaFin.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SemestresCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('fechaInicio: $fechaInicio, ')
          ..write('fechaFin: $fechaFin, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $PensumsTable extends Pensums with TableInfo<$PensumsTable, PensumFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PensumsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _institucionMeta = const VerificationMeta(
    'institucion',
  );
  @override
  late final GeneratedColumn<String> institucion = GeneratedColumn<String>(
    'institucion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programaMeta = const VerificationMeta(
    'programa',
  );
  @override
  late final GeneratedColumn<String> programa = GeneratedColumn<String>(
    'programa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<String> fecha = GeneratedColumn<String>(
    'fecha',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _formatoVersionMeta = const VerificationMeta(
    'formatoVersion',
  );
  @override
  late final GeneratedColumn<int> formatoVersion = GeneratedColumn<int>(
    'formato_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ciclosMeta = const VerificationMeta('ciclos');
  @override
  late final GeneratedColumn<String> ciclos = GeneratedColumn<String>(
    'ciclos',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areasMeta = const VerificationMeta('areas');
  @override
  late final GeneratedColumn<String> areas = GeneratedColumn<String>(
    'areas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activoMeta = const VerificationMeta('activo');
  @override
  late final GeneratedColumn<bool> activo = GeneratedColumn<bool>(
    'activo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("activo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    institucion,
    programa,
    version,
    fecha,
    formatoVersion,
    ciclos,
    areas,
    activo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pensums';
  @override
  VerificationContext validateIntegrity(
    Insertable<PensumFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('institucion')) {
      context.handle(
        _institucionMeta,
        institucion.isAcceptableOrUnknown(
          data['institucion']!,
          _institucionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_institucionMeta);
    }
    if (data.containsKey('programa')) {
      context.handle(
        _programaMeta,
        programa.isAcceptableOrUnknown(data['programa']!, _programaMeta),
      );
    } else if (isInserting) {
      context.missing(_programaMeta);
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    }
    if (data.containsKey('formato_version')) {
      context.handle(
        _formatoVersionMeta,
        formatoVersion.isAcceptableOrUnknown(
          data['formato_version']!,
          _formatoVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_formatoVersionMeta);
    }
    if (data.containsKey('ciclos')) {
      context.handle(
        _ciclosMeta,
        ciclos.isAcceptableOrUnknown(data['ciclos']!, _ciclosMeta),
      );
    } else if (isInserting) {
      context.missing(_ciclosMeta);
    }
    if (data.containsKey('areas')) {
      context.handle(
        _areasMeta,
        areas.isAcceptableOrUnknown(data['areas']!, _areasMeta),
      );
    } else if (isInserting) {
      context.missing(_areasMeta);
    }
    if (data.containsKey('activo')) {
      context.handle(
        _activoMeta,
        activo.isAcceptableOrUnknown(data['activo']!, _activoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PensumFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PensumFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      institucion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}institucion'],
      )!,
      programa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}programa'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fecha'],
      ),
      formatoVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}formato_version'],
      )!,
      ciclos: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ciclos'],
      )!,
      areas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}areas'],
      )!,
      activo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}activo'],
      )!,
    );
  }

  @override
  $PensumsTable createAlias(String alias) {
    return $PensumsTable(attachedDatabase, alias);
  }
}

class PensumFila extends DataClass implements Insertable<PensumFila> {
  final int id;
  final String institucion;
  final String programa;
  final String version;
  final String? fecha;
  final int formatoVersion;
  final String ciclos;
  final String areas;
  final bool activo;
  const PensumFila({
    required this.id,
    required this.institucion,
    required this.programa,
    required this.version,
    this.fecha,
    required this.formatoVersion,
    required this.ciclos,
    required this.areas,
    required this.activo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['institucion'] = Variable<String>(institucion);
    map['programa'] = Variable<String>(programa);
    map['version'] = Variable<String>(version);
    if (!nullToAbsent || fecha != null) {
      map['fecha'] = Variable<String>(fecha);
    }
    map['formato_version'] = Variable<int>(formatoVersion);
    map['ciclos'] = Variable<String>(ciclos);
    map['areas'] = Variable<String>(areas);
    map['activo'] = Variable<bool>(activo);
    return map;
  }

  PensumsCompanion toCompanion(bool nullToAbsent) {
    return PensumsCompanion(
      id: Value(id),
      institucion: Value(institucion),
      programa: Value(programa),
      version: Value(version),
      fecha: fecha == null && nullToAbsent
          ? const Value.absent()
          : Value(fecha),
      formatoVersion: Value(formatoVersion),
      ciclos: Value(ciclos),
      areas: Value(areas),
      activo: Value(activo),
    );
  }

  factory PensumFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PensumFila(
      id: serializer.fromJson<int>(json['id']),
      institucion: serializer.fromJson<String>(json['institucion']),
      programa: serializer.fromJson<String>(json['programa']),
      version: serializer.fromJson<String>(json['version']),
      fecha: serializer.fromJson<String?>(json['fecha']),
      formatoVersion: serializer.fromJson<int>(json['formatoVersion']),
      ciclos: serializer.fromJson<String>(json['ciclos']),
      areas: serializer.fromJson<String>(json['areas']),
      activo: serializer.fromJson<bool>(json['activo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'institucion': serializer.toJson<String>(institucion),
      'programa': serializer.toJson<String>(programa),
      'version': serializer.toJson<String>(version),
      'fecha': serializer.toJson<String?>(fecha),
      'formatoVersion': serializer.toJson<int>(formatoVersion),
      'ciclos': serializer.toJson<String>(ciclos),
      'areas': serializer.toJson<String>(areas),
      'activo': serializer.toJson<bool>(activo),
    };
  }

  PensumFila copyWith({
    int? id,
    String? institucion,
    String? programa,
    String? version,
    Value<String?> fecha = const Value.absent(),
    int? formatoVersion,
    String? ciclos,
    String? areas,
    bool? activo,
  }) => PensumFila(
    id: id ?? this.id,
    institucion: institucion ?? this.institucion,
    programa: programa ?? this.programa,
    version: version ?? this.version,
    fecha: fecha.present ? fecha.value : this.fecha,
    formatoVersion: formatoVersion ?? this.formatoVersion,
    ciclos: ciclos ?? this.ciclos,
    areas: areas ?? this.areas,
    activo: activo ?? this.activo,
  );
  PensumFila copyWithCompanion(PensumsCompanion data) {
    return PensumFila(
      id: data.id.present ? data.id.value : this.id,
      institucion: data.institucion.present
          ? data.institucion.value
          : this.institucion,
      programa: data.programa.present ? data.programa.value : this.programa,
      version: data.version.present ? data.version.value : this.version,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      formatoVersion: data.formatoVersion.present
          ? data.formatoVersion.value
          : this.formatoVersion,
      ciclos: data.ciclos.present ? data.ciclos.value : this.ciclos,
      areas: data.areas.present ? data.areas.value : this.areas,
      activo: data.activo.present ? data.activo.value : this.activo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PensumFila(')
          ..write('id: $id, ')
          ..write('institucion: $institucion, ')
          ..write('programa: $programa, ')
          ..write('version: $version, ')
          ..write('fecha: $fecha, ')
          ..write('formatoVersion: $formatoVersion, ')
          ..write('ciclos: $ciclos, ')
          ..write('areas: $areas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    institucion,
    programa,
    version,
    fecha,
    formatoVersion,
    ciclos,
    areas,
    activo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PensumFila &&
          other.id == this.id &&
          other.institucion == this.institucion &&
          other.programa == this.programa &&
          other.version == this.version &&
          other.fecha == this.fecha &&
          other.formatoVersion == this.formatoVersion &&
          other.ciclos == this.ciclos &&
          other.areas == this.areas &&
          other.activo == this.activo);
}

class PensumsCompanion extends UpdateCompanion<PensumFila> {
  final Value<int> id;
  final Value<String> institucion;
  final Value<String> programa;
  final Value<String> version;
  final Value<String?> fecha;
  final Value<int> formatoVersion;
  final Value<String> ciclos;
  final Value<String> areas;
  final Value<bool> activo;
  const PensumsCompanion({
    this.id = const Value.absent(),
    this.institucion = const Value.absent(),
    this.programa = const Value.absent(),
    this.version = const Value.absent(),
    this.fecha = const Value.absent(),
    this.formatoVersion = const Value.absent(),
    this.ciclos = const Value.absent(),
    this.areas = const Value.absent(),
    this.activo = const Value.absent(),
  });
  PensumsCompanion.insert({
    this.id = const Value.absent(),
    required String institucion,
    required String programa,
    required String version,
    this.fecha = const Value.absent(),
    required int formatoVersion,
    required String ciclos,
    required String areas,
    this.activo = const Value.absent(),
  }) : institucion = Value(institucion),
       programa = Value(programa),
       version = Value(version),
       formatoVersion = Value(formatoVersion),
       ciclos = Value(ciclos),
       areas = Value(areas);
  static Insertable<PensumFila> custom({
    Expression<int>? id,
    Expression<String>? institucion,
    Expression<String>? programa,
    Expression<String>? version,
    Expression<String>? fecha,
    Expression<int>? formatoVersion,
    Expression<String>? ciclos,
    Expression<String>? areas,
    Expression<bool>? activo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (institucion != null) 'institucion': institucion,
      if (programa != null) 'programa': programa,
      if (version != null) 'version': version,
      if (fecha != null) 'fecha': fecha,
      if (formatoVersion != null) 'formato_version': formatoVersion,
      if (ciclos != null) 'ciclos': ciclos,
      if (areas != null) 'areas': areas,
      if (activo != null) 'activo': activo,
    });
  }

  PensumsCompanion copyWith({
    Value<int>? id,
    Value<String>? institucion,
    Value<String>? programa,
    Value<String>? version,
    Value<String?>? fecha,
    Value<int>? formatoVersion,
    Value<String>? ciclos,
    Value<String>? areas,
    Value<bool>? activo,
  }) {
    return PensumsCompanion(
      id: id ?? this.id,
      institucion: institucion ?? this.institucion,
      programa: programa ?? this.programa,
      version: version ?? this.version,
      fecha: fecha ?? this.fecha,
      formatoVersion: formatoVersion ?? this.formatoVersion,
      ciclos: ciclos ?? this.ciclos,
      areas: areas ?? this.areas,
      activo: activo ?? this.activo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (institucion.present) {
      map['institucion'] = Variable<String>(institucion.value);
    }
    if (programa.present) {
      map['programa'] = Variable<String>(programa.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<String>(fecha.value);
    }
    if (formatoVersion.present) {
      map['formato_version'] = Variable<int>(formatoVersion.value);
    }
    if (ciclos.present) {
      map['ciclos'] = Variable<String>(ciclos.value);
    }
    if (areas.present) {
      map['areas'] = Variable<String>(areas.value);
    }
    if (activo.present) {
      map['activo'] = Variable<bool>(activo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PensumsCompanion(')
          ..write('id: $id, ')
          ..write('institucion: $institucion, ')
          ..write('programa: $programa, ')
          ..write('version: $version, ')
          ..write('fecha: $fecha, ')
          ..write('formatoVersion: $formatoVersion, ')
          ..write('ciclos: $ciclos, ')
          ..write('areas: $areas, ')
          ..write('activo: $activo')
          ..write(')'))
        .toString();
  }
}

class $MateriasPensumTable extends MateriasPensum
    with TableInfo<$MateriasPensumTable, MateriaPensumFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MateriasPensumTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _pensumIdMeta = const VerificationMeta(
    'pensumId',
  );
  @override
  late final GeneratedColumn<int> pensumId = GeneratedColumn<int>(
    'pensum_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pensums (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _claveMeta = const VerificationMeta('clave');
  @override
  late final GeneratedColumn<String> clave = GeneratedColumn<String>(
    'clave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codigoMeta = const VerificationMeta('codigo');
  @override
  late final GeneratedColumn<String> codigo = GeneratedColumn<String>(
    'codigo',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nivelMeta = const VerificationMeta('nivel');
  @override
  late final GeneratedColumn<int> nivel = GeneratedColumn<int>(
    'nivel',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _creditosMeta = const VerificationMeta(
    'creditos',
  );
  @override
  late final GeneratedColumn<int> creditos = GeneratedColumn<int>(
    'creditos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaMeta = const VerificationMeta('area');
  @override
  late final GeneratedColumn<String> area = GeneratedColumn<String>(
    'area',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoMateriaPensum, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoMateriaPensum>($MateriasPensumTable.$convertertipo);
  static const VerificationMeta _cicloMeta = const VerificationMeta('ciclo');
  @override
  late final GeneratedColumn<String> ciclo = GeneratedColumn<String>(
    'ciclo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horasPresencialesMeta = const VerificationMeta(
    'horasPresenciales',
  );
  @override
  late final GeneratedColumn<int> horasPresenciales = GeneratedColumn<int>(
    'horas_presenciales',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _horasIndependientesMeta =
      const VerificationMeta('horasIndependientes');
  @override
  late final GeneratedColumn<int> horasIndependientes = GeneratedColumn<int>(
    'horas_independientes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ordenMeta = const VerificationMeta('orden');
  @override
  late final GeneratedColumn<int> orden = GeneratedColumn<int>(
    'orden',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pensumId,
    clave,
    codigo,
    nombre,
    nivel,
    creditos,
    area,
    tipo,
    ciclo,
    horasPresenciales,
    horasIndependientes,
    orden,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materias_pensum';
  @override
  VerificationContext validateIntegrity(
    Insertable<MateriaPensumFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pensum_id')) {
      context.handle(
        _pensumIdMeta,
        pensumId.isAcceptableOrUnknown(data['pensum_id']!, _pensumIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pensumIdMeta);
    }
    if (data.containsKey('clave')) {
      context.handle(
        _claveMeta,
        clave.isAcceptableOrUnknown(data['clave']!, _claveMeta),
      );
    } else if (isInserting) {
      context.missing(_claveMeta);
    }
    if (data.containsKey('codigo')) {
      context.handle(
        _codigoMeta,
        codigo.isAcceptableOrUnknown(data['codigo']!, _codigoMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('nivel')) {
      context.handle(
        _nivelMeta,
        nivel.isAcceptableOrUnknown(data['nivel']!, _nivelMeta),
      );
    }
    if (data.containsKey('creditos')) {
      context.handle(
        _creditosMeta,
        creditos.isAcceptableOrUnknown(data['creditos']!, _creditosMeta),
      );
    } else if (isInserting) {
      context.missing(_creditosMeta);
    }
    if (data.containsKey('area')) {
      context.handle(
        _areaMeta,
        area.isAcceptableOrUnknown(data['area']!, _areaMeta),
      );
    } else if (isInserting) {
      context.missing(_areaMeta);
    }
    if (data.containsKey('ciclo')) {
      context.handle(
        _cicloMeta,
        ciclo.isAcceptableOrUnknown(data['ciclo']!, _cicloMeta),
      );
    } else if (isInserting) {
      context.missing(_cicloMeta);
    }
    if (data.containsKey('horas_presenciales')) {
      context.handle(
        _horasPresencialesMeta,
        horasPresenciales.isAcceptableOrUnknown(
          data['horas_presenciales']!,
          _horasPresencialesMeta,
        ),
      );
    }
    if (data.containsKey('horas_independientes')) {
      context.handle(
        _horasIndependientesMeta,
        horasIndependientes.isAcceptableOrUnknown(
          data['horas_independientes']!,
          _horasIndependientesMeta,
        ),
      );
    }
    if (data.containsKey('orden')) {
      context.handle(
        _ordenMeta,
        orden.isAcceptableOrUnknown(data['orden']!, _ordenMeta),
      );
    } else if (isInserting) {
      context.missing(_ordenMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {pensumId, clave},
  ];
  @override
  MateriaPensumFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MateriaPensumFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      pensumId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pensum_id'],
      )!,
      clave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clave'],
      )!,
      codigo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}codigo'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      nivel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nivel'],
      ),
      creditos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creditos'],
      )!,
      area: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area'],
      )!,
      tipo: $MateriasPensumTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      ciclo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ciclo'],
      )!,
      horasPresenciales: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}horas_presenciales'],
      ),
      horasIndependientes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}horas_independientes'],
      ),
      orden: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}orden'],
      )!,
    );
  }

  @override
  $MateriasPensumTable createAlias(String alias) {
    return $MateriasPensumTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoMateriaPensum, String, String> $convertertipo =
      const EnumNameConverter<TipoMateriaPensum>(TipoMateriaPensum.values);
}

class MateriaPensumFila extends DataClass
    implements Insertable<MateriaPensumFila> {
  final int id;
  final int pensumId;
  final String clave;
  final String? codigo;
  final String nombre;

  /// null en las propedéuticas.
  final int? nivel;
  final int creditos;
  final String area;
  final TipoMateriaPensum tipo;
  final String ciclo;

  /// Semanales (`tps` y `tis` en el JSON del ITM).
  final int? horasPresenciales;
  final int? horasIndependientes;

  /// Posición en el archivo, para listar igual que la malla.
  final int orden;
  const MateriaPensumFila({
    required this.id,
    required this.pensumId,
    required this.clave,
    this.codigo,
    required this.nombre,
    this.nivel,
    required this.creditos,
    required this.area,
    required this.tipo,
    required this.ciclo,
    this.horasPresenciales,
    this.horasIndependientes,
    required this.orden,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pensum_id'] = Variable<int>(pensumId);
    map['clave'] = Variable<String>(clave);
    if (!nullToAbsent || codigo != null) {
      map['codigo'] = Variable<String>(codigo);
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || nivel != null) {
      map['nivel'] = Variable<int>(nivel);
    }
    map['creditos'] = Variable<int>(creditos);
    map['area'] = Variable<String>(area);
    {
      map['tipo'] = Variable<String>(
        $MateriasPensumTable.$convertertipo.toSql(tipo),
      );
    }
    map['ciclo'] = Variable<String>(ciclo);
    if (!nullToAbsent || horasPresenciales != null) {
      map['horas_presenciales'] = Variable<int>(horasPresenciales);
    }
    if (!nullToAbsent || horasIndependientes != null) {
      map['horas_independientes'] = Variable<int>(horasIndependientes);
    }
    map['orden'] = Variable<int>(orden);
    return map;
  }

  MateriasPensumCompanion toCompanion(bool nullToAbsent) {
    return MateriasPensumCompanion(
      id: Value(id),
      pensumId: Value(pensumId),
      clave: Value(clave),
      codigo: codigo == null && nullToAbsent
          ? const Value.absent()
          : Value(codigo),
      nombre: Value(nombre),
      nivel: nivel == null && nullToAbsent
          ? const Value.absent()
          : Value(nivel),
      creditos: Value(creditos),
      area: Value(area),
      tipo: Value(tipo),
      ciclo: Value(ciclo),
      horasPresenciales: horasPresenciales == null && nullToAbsent
          ? const Value.absent()
          : Value(horasPresenciales),
      horasIndependientes: horasIndependientes == null && nullToAbsent
          ? const Value.absent()
          : Value(horasIndependientes),
      orden: Value(orden),
    );
  }

  factory MateriaPensumFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MateriaPensumFila(
      id: serializer.fromJson<int>(json['id']),
      pensumId: serializer.fromJson<int>(json['pensumId']),
      clave: serializer.fromJson<String>(json['clave']),
      codigo: serializer.fromJson<String?>(json['codigo']),
      nombre: serializer.fromJson<String>(json['nombre']),
      nivel: serializer.fromJson<int?>(json['nivel']),
      creditos: serializer.fromJson<int>(json['creditos']),
      area: serializer.fromJson<String>(json['area']),
      tipo: $MateriasPensumTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      ciclo: serializer.fromJson<String>(json['ciclo']),
      horasPresenciales: serializer.fromJson<int?>(json['horasPresenciales']),
      horasIndependientes: serializer.fromJson<int?>(
        json['horasIndependientes'],
      ),
      orden: serializer.fromJson<int>(json['orden']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pensumId': serializer.toJson<int>(pensumId),
      'clave': serializer.toJson<String>(clave),
      'codigo': serializer.toJson<String?>(codigo),
      'nombre': serializer.toJson<String>(nombre),
      'nivel': serializer.toJson<int?>(nivel),
      'creditos': serializer.toJson<int>(creditos),
      'area': serializer.toJson<String>(area),
      'tipo': serializer.toJson<String>(
        $MateriasPensumTable.$convertertipo.toJson(tipo),
      ),
      'ciclo': serializer.toJson<String>(ciclo),
      'horasPresenciales': serializer.toJson<int?>(horasPresenciales),
      'horasIndependientes': serializer.toJson<int?>(horasIndependientes),
      'orden': serializer.toJson<int>(orden),
    };
  }

  MateriaPensumFila copyWith({
    int? id,
    int? pensumId,
    String? clave,
    Value<String?> codigo = const Value.absent(),
    String? nombre,
    Value<int?> nivel = const Value.absent(),
    int? creditos,
    String? area,
    TipoMateriaPensum? tipo,
    String? ciclo,
    Value<int?> horasPresenciales = const Value.absent(),
    Value<int?> horasIndependientes = const Value.absent(),
    int? orden,
  }) => MateriaPensumFila(
    id: id ?? this.id,
    pensumId: pensumId ?? this.pensumId,
    clave: clave ?? this.clave,
    codigo: codigo.present ? codigo.value : this.codigo,
    nombre: nombre ?? this.nombre,
    nivel: nivel.present ? nivel.value : this.nivel,
    creditos: creditos ?? this.creditos,
    area: area ?? this.area,
    tipo: tipo ?? this.tipo,
    ciclo: ciclo ?? this.ciclo,
    horasPresenciales: horasPresenciales.present
        ? horasPresenciales.value
        : this.horasPresenciales,
    horasIndependientes: horasIndependientes.present
        ? horasIndependientes.value
        : this.horasIndependientes,
    orden: orden ?? this.orden,
  );
  MateriaPensumFila copyWithCompanion(MateriasPensumCompanion data) {
    return MateriaPensumFila(
      id: data.id.present ? data.id.value : this.id,
      pensumId: data.pensumId.present ? data.pensumId.value : this.pensumId,
      clave: data.clave.present ? data.clave.value : this.clave,
      codigo: data.codigo.present ? data.codigo.value : this.codigo,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      nivel: data.nivel.present ? data.nivel.value : this.nivel,
      creditos: data.creditos.present ? data.creditos.value : this.creditos,
      area: data.area.present ? data.area.value : this.area,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      ciclo: data.ciclo.present ? data.ciclo.value : this.ciclo,
      horasPresenciales: data.horasPresenciales.present
          ? data.horasPresenciales.value
          : this.horasPresenciales,
      horasIndependientes: data.horasIndependientes.present
          ? data.horasIndependientes.value
          : this.horasIndependientes,
      orden: data.orden.present ? data.orden.value : this.orden,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MateriaPensumFila(')
          ..write('id: $id, ')
          ..write('pensumId: $pensumId, ')
          ..write('clave: $clave, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('nivel: $nivel, ')
          ..write('creditos: $creditos, ')
          ..write('area: $area, ')
          ..write('tipo: $tipo, ')
          ..write('ciclo: $ciclo, ')
          ..write('horasPresenciales: $horasPresenciales, ')
          ..write('horasIndependientes: $horasIndependientes, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pensumId,
    clave,
    codigo,
    nombre,
    nivel,
    creditos,
    area,
    tipo,
    ciclo,
    horasPresenciales,
    horasIndependientes,
    orden,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MateriaPensumFila &&
          other.id == this.id &&
          other.pensumId == this.pensumId &&
          other.clave == this.clave &&
          other.codigo == this.codigo &&
          other.nombre == this.nombre &&
          other.nivel == this.nivel &&
          other.creditos == this.creditos &&
          other.area == this.area &&
          other.tipo == this.tipo &&
          other.ciclo == this.ciclo &&
          other.horasPresenciales == this.horasPresenciales &&
          other.horasIndependientes == this.horasIndependientes &&
          other.orden == this.orden);
}

class MateriasPensumCompanion extends UpdateCompanion<MateriaPensumFila> {
  final Value<int> id;
  final Value<int> pensumId;
  final Value<String> clave;
  final Value<String?> codigo;
  final Value<String> nombre;
  final Value<int?> nivel;
  final Value<int> creditos;
  final Value<String> area;
  final Value<TipoMateriaPensum> tipo;
  final Value<String> ciclo;
  final Value<int?> horasPresenciales;
  final Value<int?> horasIndependientes;
  final Value<int> orden;
  const MateriasPensumCompanion({
    this.id = const Value.absent(),
    this.pensumId = const Value.absent(),
    this.clave = const Value.absent(),
    this.codigo = const Value.absent(),
    this.nombre = const Value.absent(),
    this.nivel = const Value.absent(),
    this.creditos = const Value.absent(),
    this.area = const Value.absent(),
    this.tipo = const Value.absent(),
    this.ciclo = const Value.absent(),
    this.horasPresenciales = const Value.absent(),
    this.horasIndependientes = const Value.absent(),
    this.orden = const Value.absent(),
  });
  MateriasPensumCompanion.insert({
    this.id = const Value.absent(),
    required int pensumId,
    required String clave,
    this.codigo = const Value.absent(),
    required String nombre,
    this.nivel = const Value.absent(),
    required int creditos,
    required String area,
    required TipoMateriaPensum tipo,
    required String ciclo,
    this.horasPresenciales = const Value.absent(),
    this.horasIndependientes = const Value.absent(),
    required int orden,
  }) : pensumId = Value(pensumId),
       clave = Value(clave),
       nombre = Value(nombre),
       creditos = Value(creditos),
       area = Value(area),
       tipo = Value(tipo),
       ciclo = Value(ciclo),
       orden = Value(orden);
  static Insertable<MateriaPensumFila> custom({
    Expression<int>? id,
    Expression<int>? pensumId,
    Expression<String>? clave,
    Expression<String>? codigo,
    Expression<String>? nombre,
    Expression<int>? nivel,
    Expression<int>? creditos,
    Expression<String>? area,
    Expression<String>? tipo,
    Expression<String>? ciclo,
    Expression<int>? horasPresenciales,
    Expression<int>? horasIndependientes,
    Expression<int>? orden,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pensumId != null) 'pensum_id': pensumId,
      if (clave != null) 'clave': clave,
      if (codigo != null) 'codigo': codigo,
      if (nombre != null) 'nombre': nombre,
      if (nivel != null) 'nivel': nivel,
      if (creditos != null) 'creditos': creditos,
      if (area != null) 'area': area,
      if (tipo != null) 'tipo': tipo,
      if (ciclo != null) 'ciclo': ciclo,
      if (horasPresenciales != null) 'horas_presenciales': horasPresenciales,
      if (horasIndependientes != null)
        'horas_independientes': horasIndependientes,
      if (orden != null) 'orden': orden,
    });
  }

  MateriasPensumCompanion copyWith({
    Value<int>? id,
    Value<int>? pensumId,
    Value<String>? clave,
    Value<String?>? codigo,
    Value<String>? nombre,
    Value<int?>? nivel,
    Value<int>? creditos,
    Value<String>? area,
    Value<TipoMateriaPensum>? tipo,
    Value<String>? ciclo,
    Value<int?>? horasPresenciales,
    Value<int?>? horasIndependientes,
    Value<int>? orden,
  }) {
    return MateriasPensumCompanion(
      id: id ?? this.id,
      pensumId: pensumId ?? this.pensumId,
      clave: clave ?? this.clave,
      codigo: codigo ?? this.codigo,
      nombre: nombre ?? this.nombre,
      nivel: nivel ?? this.nivel,
      creditos: creditos ?? this.creditos,
      area: area ?? this.area,
      tipo: tipo ?? this.tipo,
      ciclo: ciclo ?? this.ciclo,
      horasPresenciales: horasPresenciales ?? this.horasPresenciales,
      horasIndependientes: horasIndependientes ?? this.horasIndependientes,
      orden: orden ?? this.orden,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pensumId.present) {
      map['pensum_id'] = Variable<int>(pensumId.value);
    }
    if (clave.present) {
      map['clave'] = Variable<String>(clave.value);
    }
    if (codigo.present) {
      map['codigo'] = Variable<String>(codigo.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (nivel.present) {
      map['nivel'] = Variable<int>(nivel.value);
    }
    if (creditos.present) {
      map['creditos'] = Variable<int>(creditos.value);
    }
    if (area.present) {
      map['area'] = Variable<String>(area.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $MateriasPensumTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (ciclo.present) {
      map['ciclo'] = Variable<String>(ciclo.value);
    }
    if (horasPresenciales.present) {
      map['horas_presenciales'] = Variable<int>(horasPresenciales.value);
    }
    if (horasIndependientes.present) {
      map['horas_independientes'] = Variable<int>(horasIndependientes.value);
    }
    if (orden.present) {
      map['orden'] = Variable<int>(orden.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MateriasPensumCompanion(')
          ..write('id: $id, ')
          ..write('pensumId: $pensumId, ')
          ..write('clave: $clave, ')
          ..write('codigo: $codigo, ')
          ..write('nombre: $nombre, ')
          ..write('nivel: $nivel, ')
          ..write('creditos: $creditos, ')
          ..write('area: $area, ')
          ..write('tipo: $tipo, ')
          ..write('ciclo: $ciclo, ')
          ..write('horasPresenciales: $horasPresenciales, ')
          ..write('horasIndependientes: $horasIndependientes, ')
          ..write('orden: $orden')
          ..write(')'))
        .toString();
  }
}

class $MateriasTable extends Materias
    with TableInfo<$MateriasTable, MateriaFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MateriasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _semestreIdMeta = const VerificationMeta(
    'semestreId',
  );
  @override
  late final GeneratedColumn<int> semestreId = GeneratedColumn<int>(
    'semestre_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES semestres (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _docenteMeta = const VerificationMeta(
    'docente',
  );
  @override
  late final GeneratedColumn<String> docente = GeneratedColumn<String>(
    'docente',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _creditosMeta = const VerificationMeta(
    'creditos',
  );
  @override
  late final GeneratedColumn<int> creditos = GeneratedColumn<int>(
    'creditos',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EstadoMateria, String> estado =
      GeneratedColumn<String>(
        'estado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EstadoMateria>($MateriasTable.$converterestado);
  static const VerificationMeta _fechaCancelacionMeta = const VerificationMeta(
    'fechaCancelacion',
  );
  @override
  late final GeneratedColumn<DateTime> fechaCancelacion =
      GeneratedColumn<DateTime>(
        'fecha_cancelacion',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notaFinalMeta = const VerificationMeta(
    'notaFinal',
  );
  @override
  late final GeneratedColumn<int> notaFinal = GeneratedColumn<int>(
    'nota_final',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _materiaPensumIdMeta = const VerificationMeta(
    'materiaPensumId',
  );
  @override
  late final GeneratedColumn<int> materiaPensumId = GeneratedColumn<int>(
    'materia_pensum_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materias_pensum (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    semestreId,
    nombre,
    docente,
    creditos,
    color,
    estado,
    fechaCancelacion,
    notaFinal,
    materiaPensumId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'materias';
  @override
  VerificationContext validateIntegrity(
    Insertable<MateriaFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('semestre_id')) {
      context.handle(
        _semestreIdMeta,
        semestreId.isAcceptableOrUnknown(data['semestre_id']!, _semestreIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semestreIdMeta);
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('docente')) {
      context.handle(
        _docenteMeta,
        docente.isAcceptableOrUnknown(data['docente']!, _docenteMeta),
      );
    }
    if (data.containsKey('creditos')) {
      context.handle(
        _creditosMeta,
        creditos.isAcceptableOrUnknown(data['creditos']!, _creditosMeta),
      );
    } else if (isInserting) {
      context.missing(_creditosMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('fecha_cancelacion')) {
      context.handle(
        _fechaCancelacionMeta,
        fechaCancelacion.isAcceptableOrUnknown(
          data['fecha_cancelacion']!,
          _fechaCancelacionMeta,
        ),
      );
    }
    if (data.containsKey('nota_final')) {
      context.handle(
        _notaFinalMeta,
        notaFinal.isAcceptableOrUnknown(data['nota_final']!, _notaFinalMeta),
      );
    }
    if (data.containsKey('materia_pensum_id')) {
      context.handle(
        _materiaPensumIdMeta,
        materiaPensumId.isAcceptableOrUnknown(
          data['materia_pensum_id']!,
          _materiaPensumIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MateriaFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MateriaFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      semestreId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}semestre_id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      docente: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}docente'],
      )!,
      creditos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}creditos'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      estado: $MateriasTable.$converterestado.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estado'],
        )!,
      ),
      fechaCancelacion: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha_cancelacion'],
      ),
      notaFinal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota_final'],
      ),
      materiaPensumId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}materia_pensum_id'],
      ),
    );
  }

  @override
  $MateriasTable createAlias(String alias) {
    return $MateriasTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EstadoMateria, String, String> $converterestado =
      const EnumNameConverter<EstadoMateria>(EstadoMateria.values);
}

class MateriaFila extends DataClass implements Insertable<MateriaFila> {
  final int id;
  final int semestreId;
  final String nombre;
  final String docente;
  final int creditos;
  final int color;
  final EstadoMateria estado;
  final DateTime? fechaCancelacion;

  /// En centésimas; solo en materias aprobadas o reprobadas.
  final int? notaFinal;

  /// Materia del pensum que se cursa (esquema 6); null = fuera del pensum.
  /// Si se borra el pensum, queda en null y la materia no se pierde.
  final int? materiaPensumId;
  const MateriaFila({
    required this.id,
    required this.semestreId,
    required this.nombre,
    required this.docente,
    required this.creditos,
    required this.color,
    required this.estado,
    this.fechaCancelacion,
    this.notaFinal,
    this.materiaPensumId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['semestre_id'] = Variable<int>(semestreId);
    map['nombre'] = Variable<String>(nombre);
    map['docente'] = Variable<String>(docente);
    map['creditos'] = Variable<int>(creditos);
    map['color'] = Variable<int>(color);
    {
      map['estado'] = Variable<String>(
        $MateriasTable.$converterestado.toSql(estado),
      );
    }
    if (!nullToAbsent || fechaCancelacion != null) {
      map['fecha_cancelacion'] = Variable<DateTime>(fechaCancelacion);
    }
    if (!nullToAbsent || notaFinal != null) {
      map['nota_final'] = Variable<int>(notaFinal);
    }
    if (!nullToAbsent || materiaPensumId != null) {
      map['materia_pensum_id'] = Variable<int>(materiaPensumId);
    }
    return map;
  }

  MateriasCompanion toCompanion(bool nullToAbsent) {
    return MateriasCompanion(
      id: Value(id),
      semestreId: Value(semestreId),
      nombre: Value(nombre),
      docente: Value(docente),
      creditos: Value(creditos),
      color: Value(color),
      estado: Value(estado),
      fechaCancelacion: fechaCancelacion == null && nullToAbsent
          ? const Value.absent()
          : Value(fechaCancelacion),
      notaFinal: notaFinal == null && nullToAbsent
          ? const Value.absent()
          : Value(notaFinal),
      materiaPensumId: materiaPensumId == null && nullToAbsent
          ? const Value.absent()
          : Value(materiaPensumId),
    );
  }

  factory MateriaFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MateriaFila(
      id: serializer.fromJson<int>(json['id']),
      semestreId: serializer.fromJson<int>(json['semestreId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      docente: serializer.fromJson<String>(json['docente']),
      creditos: serializer.fromJson<int>(json['creditos']),
      color: serializer.fromJson<int>(json['color']),
      estado: $MateriasTable.$converterestado.fromJson(
        serializer.fromJson<String>(json['estado']),
      ),
      fechaCancelacion: serializer.fromJson<DateTime?>(
        json['fechaCancelacion'],
      ),
      notaFinal: serializer.fromJson<int?>(json['notaFinal']),
      materiaPensumId: serializer.fromJson<int?>(json['materiaPensumId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'semestreId': serializer.toJson<int>(semestreId),
      'nombre': serializer.toJson<String>(nombre),
      'docente': serializer.toJson<String>(docente),
      'creditos': serializer.toJson<int>(creditos),
      'color': serializer.toJson<int>(color),
      'estado': serializer.toJson<String>(
        $MateriasTable.$converterestado.toJson(estado),
      ),
      'fechaCancelacion': serializer.toJson<DateTime?>(fechaCancelacion),
      'notaFinal': serializer.toJson<int?>(notaFinal),
      'materiaPensumId': serializer.toJson<int?>(materiaPensumId),
    };
  }

  MateriaFila copyWith({
    int? id,
    int? semestreId,
    String? nombre,
    String? docente,
    int? creditos,
    int? color,
    EstadoMateria? estado,
    Value<DateTime?> fechaCancelacion = const Value.absent(),
    Value<int?> notaFinal = const Value.absent(),
    Value<int?> materiaPensumId = const Value.absent(),
  }) => MateriaFila(
    id: id ?? this.id,
    semestreId: semestreId ?? this.semestreId,
    nombre: nombre ?? this.nombre,
    docente: docente ?? this.docente,
    creditos: creditos ?? this.creditos,
    color: color ?? this.color,
    estado: estado ?? this.estado,
    fechaCancelacion: fechaCancelacion.present
        ? fechaCancelacion.value
        : this.fechaCancelacion,
    notaFinal: notaFinal.present ? notaFinal.value : this.notaFinal,
    materiaPensumId: materiaPensumId.present
        ? materiaPensumId.value
        : this.materiaPensumId,
  );
  MateriaFila copyWithCompanion(MateriasCompanion data) {
    return MateriaFila(
      id: data.id.present ? data.id.value : this.id,
      semestreId: data.semestreId.present
          ? data.semestreId.value
          : this.semestreId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      docente: data.docente.present ? data.docente.value : this.docente,
      creditos: data.creditos.present ? data.creditos.value : this.creditos,
      color: data.color.present ? data.color.value : this.color,
      estado: data.estado.present ? data.estado.value : this.estado,
      fechaCancelacion: data.fechaCancelacion.present
          ? data.fechaCancelacion.value
          : this.fechaCancelacion,
      notaFinal: data.notaFinal.present ? data.notaFinal.value : this.notaFinal,
      materiaPensumId: data.materiaPensumId.present
          ? data.materiaPensumId.value
          : this.materiaPensumId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MateriaFila(')
          ..write('id: $id, ')
          ..write('semestreId: $semestreId, ')
          ..write('nombre: $nombre, ')
          ..write('docente: $docente, ')
          ..write('creditos: $creditos, ')
          ..write('color: $color, ')
          ..write('estado: $estado, ')
          ..write('fechaCancelacion: $fechaCancelacion, ')
          ..write('notaFinal: $notaFinal, ')
          ..write('materiaPensumId: $materiaPensumId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    semestreId,
    nombre,
    docente,
    creditos,
    color,
    estado,
    fechaCancelacion,
    notaFinal,
    materiaPensumId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MateriaFila &&
          other.id == this.id &&
          other.semestreId == this.semestreId &&
          other.nombre == this.nombre &&
          other.docente == this.docente &&
          other.creditos == this.creditos &&
          other.color == this.color &&
          other.estado == this.estado &&
          other.fechaCancelacion == this.fechaCancelacion &&
          other.notaFinal == this.notaFinal &&
          other.materiaPensumId == this.materiaPensumId);
}

class MateriasCompanion extends UpdateCompanion<MateriaFila> {
  final Value<int> id;
  final Value<int> semestreId;
  final Value<String> nombre;
  final Value<String> docente;
  final Value<int> creditos;
  final Value<int> color;
  final Value<EstadoMateria> estado;
  final Value<DateTime?> fechaCancelacion;
  final Value<int?> notaFinal;
  final Value<int?> materiaPensumId;
  const MateriasCompanion({
    this.id = const Value.absent(),
    this.semestreId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.docente = const Value.absent(),
    this.creditos = const Value.absent(),
    this.color = const Value.absent(),
    this.estado = const Value.absent(),
    this.fechaCancelacion = const Value.absent(),
    this.notaFinal = const Value.absent(),
    this.materiaPensumId = const Value.absent(),
  });
  MateriasCompanion.insert({
    this.id = const Value.absent(),
    required int semestreId,
    required String nombre,
    this.docente = const Value.absent(),
    required int creditos,
    required int color,
    required EstadoMateria estado,
    this.fechaCancelacion = const Value.absent(),
    this.notaFinal = const Value.absent(),
    this.materiaPensumId = const Value.absent(),
  }) : semestreId = Value(semestreId),
       nombre = Value(nombre),
       creditos = Value(creditos),
       color = Value(color),
       estado = Value(estado);
  static Insertable<MateriaFila> custom({
    Expression<int>? id,
    Expression<int>? semestreId,
    Expression<String>? nombre,
    Expression<String>? docente,
    Expression<int>? creditos,
    Expression<int>? color,
    Expression<String>? estado,
    Expression<DateTime>? fechaCancelacion,
    Expression<int>? notaFinal,
    Expression<int>? materiaPensumId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (semestreId != null) 'semestre_id': semestreId,
      if (nombre != null) 'nombre': nombre,
      if (docente != null) 'docente': docente,
      if (creditos != null) 'creditos': creditos,
      if (color != null) 'color': color,
      if (estado != null) 'estado': estado,
      if (fechaCancelacion != null) 'fecha_cancelacion': fechaCancelacion,
      if (notaFinal != null) 'nota_final': notaFinal,
      if (materiaPensumId != null) 'materia_pensum_id': materiaPensumId,
    });
  }

  MateriasCompanion copyWith({
    Value<int>? id,
    Value<int>? semestreId,
    Value<String>? nombre,
    Value<String>? docente,
    Value<int>? creditos,
    Value<int>? color,
    Value<EstadoMateria>? estado,
    Value<DateTime?>? fechaCancelacion,
    Value<int?>? notaFinal,
    Value<int?>? materiaPensumId,
  }) {
    return MateriasCompanion(
      id: id ?? this.id,
      semestreId: semestreId ?? this.semestreId,
      nombre: nombre ?? this.nombre,
      docente: docente ?? this.docente,
      creditos: creditos ?? this.creditos,
      color: color ?? this.color,
      estado: estado ?? this.estado,
      fechaCancelacion: fechaCancelacion ?? this.fechaCancelacion,
      notaFinal: notaFinal ?? this.notaFinal,
      materiaPensumId: materiaPensumId ?? this.materiaPensumId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (semestreId.present) {
      map['semestre_id'] = Variable<int>(semestreId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (docente.present) {
      map['docente'] = Variable<String>(docente.value);
    }
    if (creditos.present) {
      map['creditos'] = Variable<int>(creditos.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (estado.present) {
      map['estado'] = Variable<String>(
        $MateriasTable.$converterestado.toSql(estado.value),
      );
    }
    if (fechaCancelacion.present) {
      map['fecha_cancelacion'] = Variable<DateTime>(fechaCancelacion.value);
    }
    if (notaFinal.present) {
      map['nota_final'] = Variable<int>(notaFinal.value);
    }
    if (materiaPensumId.present) {
      map['materia_pensum_id'] = Variable<int>(materiaPensumId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MateriasCompanion(')
          ..write('id: $id, ')
          ..write('semestreId: $semestreId, ')
          ..write('nombre: $nombre, ')
          ..write('docente: $docente, ')
          ..write('creditos: $creditos, ')
          ..write('color: $color, ')
          ..write('estado: $estado, ')
          ..write('fechaCancelacion: $fechaCancelacion, ')
          ..write('notaFinal: $notaFinal, ')
          ..write('materiaPensumId: $materiaPensumId')
          ..write(')'))
        .toString();
  }
}

class $EvaluacionesTable extends Evaluaciones
    with TableInfo<$EvaluacionesTable, EvaluacionFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvaluacionesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _materiaIdMeta = const VerificationMeta(
    'materiaId',
  );
  @override
  late final GeneratedColumn<int> materiaId = GeneratedColumn<int>(
    'materia_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materias (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _padreIdMeta = const VerificationMeta(
    'padreId',
  );
  @override
  late final GeneratedColumn<int> padreId = GeneratedColumn<int>(
    'padre_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _porcentajeMeta = const VerificationMeta(
    'porcentaje',
  );
  @override
  late final GeneratedColumn<int> porcentaje = GeneratedColumn<int>(
    'porcentaje',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notaMeta = const VerificationMeta('nota');
  @override
  late final GeneratedColumn<int> nota = GeneratedColumn<int>(
    'nota',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notaSupuestaMeta = const VerificationMeta(
    'notaSupuesta',
  );
  @override
  late final GeneratedColumn<int> notaSupuesta = GeneratedColumn<int>(
    'nota_supuesta',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _horaMeta = const VerificationMeta('hora');
  @override
  late final GeneratedColumn<int> hora = GeneratedColumn<int>(
    'hora',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ModoAvisos, String> avisos =
      GeneratedColumn<String>(
        'avisos',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('global'),
      ).withConverter<ModoAvisos>($EvaluacionesTable.$converteravisos);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materiaId,
    padreId,
    nombre,
    porcentaje,
    nota,
    fecha,
    notaSupuesta,
    hora,
    avisos,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evaluaciones';
  @override
  VerificationContext validateIntegrity(
    Insertable<EvaluacionFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('materia_id')) {
      context.handle(
        _materiaIdMeta,
        materiaId.isAcceptableOrUnknown(data['materia_id']!, _materiaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materiaIdMeta);
    }
    if (data.containsKey('padre_id')) {
      context.handle(
        _padreIdMeta,
        padreId.isAcceptableOrUnknown(data['padre_id']!, _padreIdMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('porcentaje')) {
      context.handle(
        _porcentajeMeta,
        porcentaje.isAcceptableOrUnknown(data['porcentaje']!, _porcentajeMeta),
      );
    }
    if (data.containsKey('nota')) {
      context.handle(
        _notaMeta,
        nota.isAcceptableOrUnknown(data['nota']!, _notaMeta),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    }
    if (data.containsKey('nota_supuesta')) {
      context.handle(
        _notaSupuestaMeta,
        notaSupuesta.isAcceptableOrUnknown(
          data['nota_supuesta']!,
          _notaSupuestaMeta,
        ),
      );
    }
    if (data.containsKey('hora')) {
      context.handle(
        _horaMeta,
        hora.isAcceptableOrUnknown(data['hora']!, _horaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EvaluacionFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvaluacionFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}materia_id'],
      )!,
      padreId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}padre_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      porcentaje: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}porcentaje'],
      ),
      nota: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota'],
      ),
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      ),
      notaSupuesta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nota_supuesta'],
      ),
      hora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hora'],
      ),
      avisos: $EvaluacionesTable.$converteravisos.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}avisos'],
        )!,
      ),
    );
  }

  @override
  $EvaluacionesTable createAlias(String alias) {
    return $EvaluacionesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ModoAvisos, String, String> $converteravisos =
      const EnumNameConverter<ModoAvisos>(ModoAvisos.values);
}

class EvaluacionFila extends DataClass implements Insertable<EvaluacionFila> {
  final int id;
  final int materiaId;

  /// Evaluación compuesta a la que pertenece; null en el primer nivel.
  final int? padreId;
  final String nombre;

  /// En centésimas de % (30 % = 3000).
  final int? porcentaje;

  /// En centésimas (3.5 = 350).
  final int? nota;
  final DateTime? fecha;
  final int? notaSupuesta;

  /// Minutos desde medianoche; null = sin hora (esquema 5).
  final int? hora;

  /// Modo de avisos (esquema 5). Solo lo cambia `fijarModoAvisos`.
  final ModoAvisos avisos;
  const EvaluacionFila({
    required this.id,
    required this.materiaId,
    this.padreId,
    required this.nombre,
    this.porcentaje,
    this.nota,
    this.fecha,
    this.notaSupuesta,
    this.hora,
    required this.avisos,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['materia_id'] = Variable<int>(materiaId);
    if (!nullToAbsent || padreId != null) {
      map['padre_id'] = Variable<int>(padreId);
    }
    map['nombre'] = Variable<String>(nombre);
    if (!nullToAbsent || porcentaje != null) {
      map['porcentaje'] = Variable<int>(porcentaje);
    }
    if (!nullToAbsent || nota != null) {
      map['nota'] = Variable<int>(nota);
    }
    if (!nullToAbsent || fecha != null) {
      map['fecha'] = Variable<DateTime>(fecha);
    }
    if (!nullToAbsent || notaSupuesta != null) {
      map['nota_supuesta'] = Variable<int>(notaSupuesta);
    }
    if (!nullToAbsent || hora != null) {
      map['hora'] = Variable<int>(hora);
    }
    {
      map['avisos'] = Variable<String>(
        $EvaluacionesTable.$converteravisos.toSql(avisos),
      );
    }
    return map;
  }

  EvaluacionesCompanion toCompanion(bool nullToAbsent) {
    return EvaluacionesCompanion(
      id: Value(id),
      materiaId: Value(materiaId),
      padreId: padreId == null && nullToAbsent
          ? const Value.absent()
          : Value(padreId),
      nombre: Value(nombre),
      porcentaje: porcentaje == null && nullToAbsent
          ? const Value.absent()
          : Value(porcentaje),
      nota: nota == null && nullToAbsent ? const Value.absent() : Value(nota),
      fecha: fecha == null && nullToAbsent
          ? const Value.absent()
          : Value(fecha),
      notaSupuesta: notaSupuesta == null && nullToAbsent
          ? const Value.absent()
          : Value(notaSupuesta),
      hora: hora == null && nullToAbsent ? const Value.absent() : Value(hora),
      avisos: Value(avisos),
    );
  }

  factory EvaluacionFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvaluacionFila(
      id: serializer.fromJson<int>(json['id']),
      materiaId: serializer.fromJson<int>(json['materiaId']),
      padreId: serializer.fromJson<int?>(json['padreId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      porcentaje: serializer.fromJson<int?>(json['porcentaje']),
      nota: serializer.fromJson<int?>(json['nota']),
      fecha: serializer.fromJson<DateTime?>(json['fecha']),
      notaSupuesta: serializer.fromJson<int?>(json['notaSupuesta']),
      hora: serializer.fromJson<int?>(json['hora']),
      avisos: $EvaluacionesTable.$converteravisos.fromJson(
        serializer.fromJson<String>(json['avisos']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materiaId': serializer.toJson<int>(materiaId),
      'padreId': serializer.toJson<int?>(padreId),
      'nombre': serializer.toJson<String>(nombre),
      'porcentaje': serializer.toJson<int?>(porcentaje),
      'nota': serializer.toJson<int?>(nota),
      'fecha': serializer.toJson<DateTime?>(fecha),
      'notaSupuesta': serializer.toJson<int?>(notaSupuesta),
      'hora': serializer.toJson<int?>(hora),
      'avisos': serializer.toJson<String>(
        $EvaluacionesTable.$converteravisos.toJson(avisos),
      ),
    };
  }

  EvaluacionFila copyWith({
    int? id,
    int? materiaId,
    Value<int?> padreId = const Value.absent(),
    String? nombre,
    Value<int?> porcentaje = const Value.absent(),
    Value<int?> nota = const Value.absent(),
    Value<DateTime?> fecha = const Value.absent(),
    Value<int?> notaSupuesta = const Value.absent(),
    Value<int?> hora = const Value.absent(),
    ModoAvisos? avisos,
  }) => EvaluacionFila(
    id: id ?? this.id,
    materiaId: materiaId ?? this.materiaId,
    padreId: padreId.present ? padreId.value : this.padreId,
    nombre: nombre ?? this.nombre,
    porcentaje: porcentaje.present ? porcentaje.value : this.porcentaje,
    nota: nota.present ? nota.value : this.nota,
    fecha: fecha.present ? fecha.value : this.fecha,
    notaSupuesta: notaSupuesta.present ? notaSupuesta.value : this.notaSupuesta,
    hora: hora.present ? hora.value : this.hora,
    avisos: avisos ?? this.avisos,
  );
  EvaluacionFila copyWithCompanion(EvaluacionesCompanion data) {
    return EvaluacionFila(
      id: data.id.present ? data.id.value : this.id,
      materiaId: data.materiaId.present ? data.materiaId.value : this.materiaId,
      padreId: data.padreId.present ? data.padreId.value : this.padreId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      porcentaje: data.porcentaje.present
          ? data.porcentaje.value
          : this.porcentaje,
      nota: data.nota.present ? data.nota.value : this.nota,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      notaSupuesta: data.notaSupuesta.present
          ? data.notaSupuesta.value
          : this.notaSupuesta,
      hora: data.hora.present ? data.hora.value : this.hora,
      avisos: data.avisos.present ? data.avisos.value : this.avisos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvaluacionFila(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('padreId: $padreId, ')
          ..write('nombre: $nombre, ')
          ..write('porcentaje: $porcentaje, ')
          ..write('nota: $nota, ')
          ..write('fecha: $fecha, ')
          ..write('notaSupuesta: $notaSupuesta, ')
          ..write('hora: $hora, ')
          ..write('avisos: $avisos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materiaId,
    padreId,
    nombre,
    porcentaje,
    nota,
    fecha,
    notaSupuesta,
    hora,
    avisos,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvaluacionFila &&
          other.id == this.id &&
          other.materiaId == this.materiaId &&
          other.padreId == this.padreId &&
          other.nombre == this.nombre &&
          other.porcentaje == this.porcentaje &&
          other.nota == this.nota &&
          other.fecha == this.fecha &&
          other.notaSupuesta == this.notaSupuesta &&
          other.hora == this.hora &&
          other.avisos == this.avisos);
}

class EvaluacionesCompanion extends UpdateCompanion<EvaluacionFila> {
  final Value<int> id;
  final Value<int> materiaId;
  final Value<int?> padreId;
  final Value<String> nombre;
  final Value<int?> porcentaje;
  final Value<int?> nota;
  final Value<DateTime?> fecha;
  final Value<int?> notaSupuesta;
  final Value<int?> hora;
  final Value<ModoAvisos> avisos;
  const EvaluacionesCompanion({
    this.id = const Value.absent(),
    this.materiaId = const Value.absent(),
    this.padreId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.porcentaje = const Value.absent(),
    this.nota = const Value.absent(),
    this.fecha = const Value.absent(),
    this.notaSupuesta = const Value.absent(),
    this.hora = const Value.absent(),
    this.avisos = const Value.absent(),
  });
  EvaluacionesCompanion.insert({
    this.id = const Value.absent(),
    required int materiaId,
    this.padreId = const Value.absent(),
    required String nombre,
    this.porcentaje = const Value.absent(),
    this.nota = const Value.absent(),
    this.fecha = const Value.absent(),
    this.notaSupuesta = const Value.absent(),
    this.hora = const Value.absent(),
    this.avisos = const Value.absent(),
  }) : materiaId = Value(materiaId),
       nombre = Value(nombre);
  static Insertable<EvaluacionFila> custom({
    Expression<int>? id,
    Expression<int>? materiaId,
    Expression<int>? padreId,
    Expression<String>? nombre,
    Expression<int>? porcentaje,
    Expression<int>? nota,
    Expression<DateTime>? fecha,
    Expression<int>? notaSupuesta,
    Expression<int>? hora,
    Expression<String>? avisos,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materiaId != null) 'materia_id': materiaId,
      if (padreId != null) 'padre_id': padreId,
      if (nombre != null) 'nombre': nombre,
      if (porcentaje != null) 'porcentaje': porcentaje,
      if (nota != null) 'nota': nota,
      if (fecha != null) 'fecha': fecha,
      if (notaSupuesta != null) 'nota_supuesta': notaSupuesta,
      if (hora != null) 'hora': hora,
      if (avisos != null) 'avisos': avisos,
    });
  }

  EvaluacionesCompanion copyWith({
    Value<int>? id,
    Value<int>? materiaId,
    Value<int?>? padreId,
    Value<String>? nombre,
    Value<int?>? porcentaje,
    Value<int?>? nota,
    Value<DateTime?>? fecha,
    Value<int?>? notaSupuesta,
    Value<int?>? hora,
    Value<ModoAvisos>? avisos,
  }) {
    return EvaluacionesCompanion(
      id: id ?? this.id,
      materiaId: materiaId ?? this.materiaId,
      padreId: padreId ?? this.padreId,
      nombre: nombre ?? this.nombre,
      porcentaje: porcentaje ?? this.porcentaje,
      nota: nota ?? this.nota,
      fecha: fecha ?? this.fecha,
      notaSupuesta: notaSupuesta ?? this.notaSupuesta,
      hora: hora ?? this.hora,
      avisos: avisos ?? this.avisos,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materiaId.present) {
      map['materia_id'] = Variable<int>(materiaId.value);
    }
    if (padreId.present) {
      map['padre_id'] = Variable<int>(padreId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (porcentaje.present) {
      map['porcentaje'] = Variable<int>(porcentaje.value);
    }
    if (nota.present) {
      map['nota'] = Variable<int>(nota.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (notaSupuesta.present) {
      map['nota_supuesta'] = Variable<int>(notaSupuesta.value);
    }
    if (hora.present) {
      map['hora'] = Variable<int>(hora.value);
    }
    if (avisos.present) {
      map['avisos'] = Variable<String>(
        $EvaluacionesTable.$converteravisos.toSql(avisos.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvaluacionesCompanion(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('padreId: $padreId, ')
          ..write('nombre: $nombre, ')
          ..write('porcentaje: $porcentaje, ')
          ..write('nota: $nota, ')
          ..write('fecha: $fecha, ')
          ..write('notaSupuesta: $notaSupuesta, ')
          ..write('hora: $hora, ')
          ..write('avisos: $avisos')
          ..write(')'))
        .toString();
  }
}

class $BloquesHorarioTable extends BloquesHorario
    with TableInfo<$BloquesHorarioTable, BloqueFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BloquesHorarioTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _materiaIdMeta = const VerificationMeta(
    'materiaId',
  );
  @override
  late final GeneratedColumn<int> materiaId = GeneratedColumn<int>(
    'materia_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materias (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _diaMeta = const VerificationMeta('dia');
  @override
  late final GeneratedColumn<int> dia = GeneratedColumn<int>(
    'dia',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inicioMeta = const VerificationMeta('inicio');
  @override
  late final GeneratedColumn<int> inicio = GeneratedColumn<int>(
    'inicio',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finMeta = const VerificationMeta('fin');
  @override
  late final GeneratedColumn<int> fin = GeneratedColumn<int>(
    'fin',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salonMeta = const VerificationMeta('salon');
  @override
  late final GeneratedColumn<String> salon = GeneratedColumn<String>(
    'salon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materiaId,
    dia,
    inicio,
    fin,
    salon,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bloques_horario';
  @override
  VerificationContext validateIntegrity(
    Insertable<BloqueFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('materia_id')) {
      context.handle(
        _materiaIdMeta,
        materiaId.isAcceptableOrUnknown(data['materia_id']!, _materiaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_materiaIdMeta);
    }
    if (data.containsKey('dia')) {
      context.handle(
        _diaMeta,
        dia.isAcceptableOrUnknown(data['dia']!, _diaMeta),
      );
    } else if (isInserting) {
      context.missing(_diaMeta);
    }
    if (data.containsKey('inicio')) {
      context.handle(
        _inicioMeta,
        inicio.isAcceptableOrUnknown(data['inicio']!, _inicioMeta),
      );
    } else if (isInserting) {
      context.missing(_inicioMeta);
    }
    if (data.containsKey('fin')) {
      context.handle(
        _finMeta,
        fin.isAcceptableOrUnknown(data['fin']!, _finMeta),
      );
    } else if (isInserting) {
      context.missing(_finMeta);
    }
    if (data.containsKey('salon')) {
      context.handle(
        _salonMeta,
        salon.isAcceptableOrUnknown(data['salon']!, _salonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BloqueFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BloqueFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}materia_id'],
      )!,
      dia: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia'],
      )!,
      inicio: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}inicio'],
      )!,
      fin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fin'],
      )!,
      salon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salon'],
      )!,
    );
  }

  @override
  $BloquesHorarioTable createAlias(String alias) {
    return $BloquesHorarioTable(attachedDatabase, alias);
  }
}

class BloqueFila extends DataClass implements Insertable<BloqueFila> {
  final int id;
  final int materiaId;
  final int dia;
  final int inicio;
  final int fin;
  final String salon;
  const BloqueFila({
    required this.id,
    required this.materiaId,
    required this.dia,
    required this.inicio,
    required this.fin,
    required this.salon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['materia_id'] = Variable<int>(materiaId);
    map['dia'] = Variable<int>(dia);
    map['inicio'] = Variable<int>(inicio);
    map['fin'] = Variable<int>(fin);
    map['salon'] = Variable<String>(salon);
    return map;
  }

  BloquesHorarioCompanion toCompanion(bool nullToAbsent) {
    return BloquesHorarioCompanion(
      id: Value(id),
      materiaId: Value(materiaId),
      dia: Value(dia),
      inicio: Value(inicio),
      fin: Value(fin),
      salon: Value(salon),
    );
  }

  factory BloqueFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BloqueFila(
      id: serializer.fromJson<int>(json['id']),
      materiaId: serializer.fromJson<int>(json['materiaId']),
      dia: serializer.fromJson<int>(json['dia']),
      inicio: serializer.fromJson<int>(json['inicio']),
      fin: serializer.fromJson<int>(json['fin']),
      salon: serializer.fromJson<String>(json['salon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materiaId': serializer.toJson<int>(materiaId),
      'dia': serializer.toJson<int>(dia),
      'inicio': serializer.toJson<int>(inicio),
      'fin': serializer.toJson<int>(fin),
      'salon': serializer.toJson<String>(salon),
    };
  }

  BloqueFila copyWith({
    int? id,
    int? materiaId,
    int? dia,
    int? inicio,
    int? fin,
    String? salon,
  }) => BloqueFila(
    id: id ?? this.id,
    materiaId: materiaId ?? this.materiaId,
    dia: dia ?? this.dia,
    inicio: inicio ?? this.inicio,
    fin: fin ?? this.fin,
    salon: salon ?? this.salon,
  );
  BloqueFila copyWithCompanion(BloquesHorarioCompanion data) {
    return BloqueFila(
      id: data.id.present ? data.id.value : this.id,
      materiaId: data.materiaId.present ? data.materiaId.value : this.materiaId,
      dia: data.dia.present ? data.dia.value : this.dia,
      inicio: data.inicio.present ? data.inicio.value : this.inicio,
      fin: data.fin.present ? data.fin.value : this.fin,
      salon: data.salon.present ? data.salon.value : this.salon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BloqueFila(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('dia: $dia, ')
          ..write('inicio: $inicio, ')
          ..write('fin: $fin, ')
          ..write('salon: $salon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, materiaId, dia, inicio, fin, salon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BloqueFila &&
          other.id == this.id &&
          other.materiaId == this.materiaId &&
          other.dia == this.dia &&
          other.inicio == this.inicio &&
          other.fin == this.fin &&
          other.salon == this.salon);
}

class BloquesHorarioCompanion extends UpdateCompanion<BloqueFila> {
  final Value<int> id;
  final Value<int> materiaId;
  final Value<int> dia;
  final Value<int> inicio;
  final Value<int> fin;
  final Value<String> salon;
  const BloquesHorarioCompanion({
    this.id = const Value.absent(),
    this.materiaId = const Value.absent(),
    this.dia = const Value.absent(),
    this.inicio = const Value.absent(),
    this.fin = const Value.absent(),
    this.salon = const Value.absent(),
  });
  BloquesHorarioCompanion.insert({
    this.id = const Value.absent(),
    required int materiaId,
    required int dia,
    required int inicio,
    required int fin,
    this.salon = const Value.absent(),
  }) : materiaId = Value(materiaId),
       dia = Value(dia),
       inicio = Value(inicio),
       fin = Value(fin);
  static Insertable<BloqueFila> custom({
    Expression<int>? id,
    Expression<int>? materiaId,
    Expression<int>? dia,
    Expression<int>? inicio,
    Expression<int>? fin,
    Expression<String>? salon,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materiaId != null) 'materia_id': materiaId,
      if (dia != null) 'dia': dia,
      if (inicio != null) 'inicio': inicio,
      if (fin != null) 'fin': fin,
      if (salon != null) 'salon': salon,
    });
  }

  BloquesHorarioCompanion copyWith({
    Value<int>? id,
    Value<int>? materiaId,
    Value<int>? dia,
    Value<int>? inicio,
    Value<int>? fin,
    Value<String>? salon,
  }) {
    return BloquesHorarioCompanion(
      id: id ?? this.id,
      materiaId: materiaId ?? this.materiaId,
      dia: dia ?? this.dia,
      inicio: inicio ?? this.inicio,
      fin: fin ?? this.fin,
      salon: salon ?? this.salon,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materiaId.present) {
      map['materia_id'] = Variable<int>(materiaId.value);
    }
    if (dia.present) {
      map['dia'] = Variable<int>(dia.value);
    }
    if (inicio.present) {
      map['inicio'] = Variable<int>(inicio.value);
    }
    if (fin.present) {
      map['fin'] = Variable<int>(fin.value);
    }
    if (salon.present) {
      map['salon'] = Variable<String>(salon.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BloquesHorarioCompanion(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('dia: $dia, ')
          ..write('inicio: $inicio, ')
          ..write('fin: $fin, ')
          ..write('salon: $salon')
          ..write(')'))
        .toString();
  }
}

class $TareasEventosTable extends TareasEventos
    with TableInfo<$TareasEventosTable, TareaFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TareasEventosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _materiaIdMeta = const VerificationMeta(
    'materiaId',
  );
  @override
  late final GeneratedColumn<int> materiaId = GeneratedColumn<int>(
    'materia_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES materias (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _tituloMeta = const VerificationMeta('titulo');
  @override
  late final GeneratedColumn<String> titulo = GeneratedColumn<String>(
    'titulo',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descripcionMeta = const VerificationMeta(
    'descripcion',
  );
  @override
  late final GeneratedColumn<String> descripcion = GeneratedColumn<String>(
    'descripcion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horaMeta = const VerificationMeta('hora');
  @override
  late final GeneratedColumn<int> hora = GeneratedColumn<int>(
    'hora',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<TipoTarea, String> tipo =
      GeneratedColumn<String>(
        'tipo',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<TipoTarea>($TareasEventosTable.$convertertipo);
  @override
  late final GeneratedColumnWithTypeConverter<EstadoTarea, String> estado =
      GeneratedColumn<String>(
        'estado',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EstadoTarea>($TareasEventosTable.$converterestado);
  @override
  late final GeneratedColumnWithTypeConverter<ModoAvisos, String> avisos =
      GeneratedColumn<String>(
        'avisos',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('global'),
      ).withConverter<ModoAvisos>($TareasEventosTable.$converteravisos);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    materiaId,
    titulo,
    descripcion,
    fecha,
    hora,
    tipo,
    estado,
    avisos,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tareas_eventos';
  @override
  VerificationContext validateIntegrity(
    Insertable<TareaFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('materia_id')) {
      context.handle(
        _materiaIdMeta,
        materiaId.isAcceptableOrUnknown(data['materia_id']!, _materiaIdMeta),
      );
    }
    if (data.containsKey('titulo')) {
      context.handle(
        _tituloMeta,
        titulo.isAcceptableOrUnknown(data['titulo']!, _tituloMeta),
      );
    } else if (isInserting) {
      context.missing(_tituloMeta);
    }
    if (data.containsKey('descripcion')) {
      context.handle(
        _descripcionMeta,
        descripcion.isAcceptableOrUnknown(
          data['descripcion']!,
          _descripcionMeta,
        ),
      );
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    } else if (isInserting) {
      context.missing(_fechaMeta);
    }
    if (data.containsKey('hora')) {
      context.handle(
        _horaMeta,
        hora.isAcceptableOrUnknown(data['hora']!, _horaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TareaFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TareaFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      materiaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}materia_id'],
      ),
      titulo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}titulo'],
      )!,
      descripcion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descripcion'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
      hora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hora'],
      ),
      tipo: $TareasEventosTable.$convertertipo.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tipo'],
        )!,
      ),
      estado: $TareasEventosTable.$converterestado.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}estado'],
        )!,
      ),
      avisos: $TareasEventosTable.$converteravisos.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}avisos'],
        )!,
      ),
    );
  }

  @override
  $TareasEventosTable createAlias(String alias) {
    return $TareasEventosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<TipoTarea, String, String> $convertertipo =
      const EnumNameConverter<TipoTarea>(TipoTarea.values);
  static JsonTypeConverter2<EstadoTarea, String, String> $converterestado =
      const EnumNameConverter<EstadoTarea>(EstadoTarea.values);
  static JsonTypeConverter2<ModoAvisos, String, String> $converteravisos =
      const EnumNameConverter<ModoAvisos>(ModoAvisos.values);
}

class TareaFila extends DataClass implements Insertable<TareaFila> {
  final int id;
  final int? materiaId;
  final String titulo;
  final String descripcion;

  /// Solo el día.
  final DateTime fecha;

  /// Minutos desde medianoche; null = sin hora.
  final int? hora;
  final TipoTarea tipo;
  final EstadoTarea estado;

  /// Solo lo cambia `fijarModoAvisos`.
  final ModoAvisos avisos;
  const TareaFila({
    required this.id,
    this.materiaId,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    this.hora,
    required this.tipo,
    required this.estado,
    required this.avisos,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || materiaId != null) {
      map['materia_id'] = Variable<int>(materiaId);
    }
    map['titulo'] = Variable<String>(titulo);
    map['descripcion'] = Variable<String>(descripcion);
    map['fecha'] = Variable<DateTime>(fecha);
    if (!nullToAbsent || hora != null) {
      map['hora'] = Variable<int>(hora);
    }
    {
      map['tipo'] = Variable<String>(
        $TareasEventosTable.$convertertipo.toSql(tipo),
      );
    }
    {
      map['estado'] = Variable<String>(
        $TareasEventosTable.$converterestado.toSql(estado),
      );
    }
    {
      map['avisos'] = Variable<String>(
        $TareasEventosTable.$converteravisos.toSql(avisos),
      );
    }
    return map;
  }

  TareasEventosCompanion toCompanion(bool nullToAbsent) {
    return TareasEventosCompanion(
      id: Value(id),
      materiaId: materiaId == null && nullToAbsent
          ? const Value.absent()
          : Value(materiaId),
      titulo: Value(titulo),
      descripcion: Value(descripcion),
      fecha: Value(fecha),
      hora: hora == null && nullToAbsent ? const Value.absent() : Value(hora),
      tipo: Value(tipo),
      estado: Value(estado),
      avisos: Value(avisos),
    );
  }

  factory TareaFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TareaFila(
      id: serializer.fromJson<int>(json['id']),
      materiaId: serializer.fromJson<int?>(json['materiaId']),
      titulo: serializer.fromJson<String>(json['titulo']),
      descripcion: serializer.fromJson<String>(json['descripcion']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
      hora: serializer.fromJson<int?>(json['hora']),
      tipo: $TareasEventosTable.$convertertipo.fromJson(
        serializer.fromJson<String>(json['tipo']),
      ),
      estado: $TareasEventosTable.$converterestado.fromJson(
        serializer.fromJson<String>(json['estado']),
      ),
      avisos: $TareasEventosTable.$converteravisos.fromJson(
        serializer.fromJson<String>(json['avisos']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'materiaId': serializer.toJson<int?>(materiaId),
      'titulo': serializer.toJson<String>(titulo),
      'descripcion': serializer.toJson<String>(descripcion),
      'fecha': serializer.toJson<DateTime>(fecha),
      'hora': serializer.toJson<int?>(hora),
      'tipo': serializer.toJson<String>(
        $TareasEventosTable.$convertertipo.toJson(tipo),
      ),
      'estado': serializer.toJson<String>(
        $TareasEventosTable.$converterestado.toJson(estado),
      ),
      'avisos': serializer.toJson<String>(
        $TareasEventosTable.$converteravisos.toJson(avisos),
      ),
    };
  }

  TareaFila copyWith({
    int? id,
    Value<int?> materiaId = const Value.absent(),
    String? titulo,
    String? descripcion,
    DateTime? fecha,
    Value<int?> hora = const Value.absent(),
    TipoTarea? tipo,
    EstadoTarea? estado,
    ModoAvisos? avisos,
  }) => TareaFila(
    id: id ?? this.id,
    materiaId: materiaId.present ? materiaId.value : this.materiaId,
    titulo: titulo ?? this.titulo,
    descripcion: descripcion ?? this.descripcion,
    fecha: fecha ?? this.fecha,
    hora: hora.present ? hora.value : this.hora,
    tipo: tipo ?? this.tipo,
    estado: estado ?? this.estado,
    avisos: avisos ?? this.avisos,
  );
  TareaFila copyWithCompanion(TareasEventosCompanion data) {
    return TareaFila(
      id: data.id.present ? data.id.value : this.id,
      materiaId: data.materiaId.present ? data.materiaId.value : this.materiaId,
      titulo: data.titulo.present ? data.titulo.value : this.titulo,
      descripcion: data.descripcion.present
          ? data.descripcion.value
          : this.descripcion,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
      hora: data.hora.present ? data.hora.value : this.hora,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      estado: data.estado.present ? data.estado.value : this.estado,
      avisos: data.avisos.present ? data.avisos.value : this.avisos,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TareaFila(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('hora: $hora, ')
          ..write('tipo: $tipo, ')
          ..write('estado: $estado, ')
          ..write('avisos: $avisos')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    materiaId,
    titulo,
    descripcion,
    fecha,
    hora,
    tipo,
    estado,
    avisos,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TareaFila &&
          other.id == this.id &&
          other.materiaId == this.materiaId &&
          other.titulo == this.titulo &&
          other.descripcion == this.descripcion &&
          other.fecha == this.fecha &&
          other.hora == this.hora &&
          other.tipo == this.tipo &&
          other.estado == this.estado &&
          other.avisos == this.avisos);
}

class TareasEventosCompanion extends UpdateCompanion<TareaFila> {
  final Value<int> id;
  final Value<int?> materiaId;
  final Value<String> titulo;
  final Value<String> descripcion;
  final Value<DateTime> fecha;
  final Value<int?> hora;
  final Value<TipoTarea> tipo;
  final Value<EstadoTarea> estado;
  final Value<ModoAvisos> avisos;
  const TareasEventosCompanion({
    this.id = const Value.absent(),
    this.materiaId = const Value.absent(),
    this.titulo = const Value.absent(),
    this.descripcion = const Value.absent(),
    this.fecha = const Value.absent(),
    this.hora = const Value.absent(),
    this.tipo = const Value.absent(),
    this.estado = const Value.absent(),
    this.avisos = const Value.absent(),
  });
  TareasEventosCompanion.insert({
    this.id = const Value.absent(),
    this.materiaId = const Value.absent(),
    required String titulo,
    this.descripcion = const Value.absent(),
    required DateTime fecha,
    this.hora = const Value.absent(),
    required TipoTarea tipo,
    required EstadoTarea estado,
    this.avisos = const Value.absent(),
  }) : titulo = Value(titulo),
       fecha = Value(fecha),
       tipo = Value(tipo),
       estado = Value(estado);
  static Insertable<TareaFila> custom({
    Expression<int>? id,
    Expression<int>? materiaId,
    Expression<String>? titulo,
    Expression<String>? descripcion,
    Expression<DateTime>? fecha,
    Expression<int>? hora,
    Expression<String>? tipo,
    Expression<String>? estado,
    Expression<String>? avisos,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (materiaId != null) 'materia_id': materiaId,
      if (titulo != null) 'titulo': titulo,
      if (descripcion != null) 'descripcion': descripcion,
      if (fecha != null) 'fecha': fecha,
      if (hora != null) 'hora': hora,
      if (tipo != null) 'tipo': tipo,
      if (estado != null) 'estado': estado,
      if (avisos != null) 'avisos': avisos,
    });
  }

  TareasEventosCompanion copyWith({
    Value<int>? id,
    Value<int?>? materiaId,
    Value<String>? titulo,
    Value<String>? descripcion,
    Value<DateTime>? fecha,
    Value<int?>? hora,
    Value<TipoTarea>? tipo,
    Value<EstadoTarea>? estado,
    Value<ModoAvisos>? avisos,
  }) {
    return TareasEventosCompanion(
      id: id ?? this.id,
      materiaId: materiaId ?? this.materiaId,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      fecha: fecha ?? this.fecha,
      hora: hora ?? this.hora,
      tipo: tipo ?? this.tipo,
      estado: estado ?? this.estado,
      avisos: avisos ?? this.avisos,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (materiaId.present) {
      map['materia_id'] = Variable<int>(materiaId.value);
    }
    if (titulo.present) {
      map['titulo'] = Variable<String>(titulo.value);
    }
    if (descripcion.present) {
      map['descripcion'] = Variable<String>(descripcion.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    if (hora.present) {
      map['hora'] = Variable<int>(hora.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(
        $TareasEventosTable.$convertertipo.toSql(tipo.value),
      );
    }
    if (estado.present) {
      map['estado'] = Variable<String>(
        $TareasEventosTable.$converterestado.toSql(estado.value),
      );
    }
    if (avisos.present) {
      map['avisos'] = Variable<String>(
        $TareasEventosTable.$converteravisos.toSql(avisos.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TareasEventosCompanion(')
          ..write('id: $id, ')
          ..write('materiaId: $materiaId, ')
          ..write('titulo: $titulo, ')
          ..write('descripcion: $descripcion, ')
          ..write('fecha: $fecha, ')
          ..write('hora: $hora, ')
          ..write('tipo: $tipo, ')
          ..write('estado: $estado, ')
          ..write('avisos: $avisos')
          ..write(')'))
        .toString();
  }
}

class $RecordatoriosTable extends Recordatorios
    with TableInfo<$RecordatoriosTable, RecordatorioFila> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordatoriosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _tareaIdMeta = const VerificationMeta(
    'tareaId',
  );
  @override
  late final GeneratedColumn<int> tareaId = GeneratedColumn<int>(
    'tarea_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tareas_eventos (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _evaluacionIdMeta = const VerificationMeta(
    'evaluacionId',
  );
  @override
  late final GeneratedColumn<int> evaluacionId = GeneratedColumn<int>(
    'evaluacion_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES evaluaciones (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ClaseRecordatorio, String> clase =
      GeneratedColumn<String>(
        'clase',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ClaseRecordatorio>($RecordatoriosTable.$converterclase);
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horaMeta = const VerificationMeta('hora');
  @override
  late final GeneratedColumn<int> hora = GeneratedColumn<int>(
    'hora',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tareaId,
    evaluacionId,
    clase,
    cantidad,
    hora,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recordatorios';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecordatorioFila> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tarea_id')) {
      context.handle(
        _tareaIdMeta,
        tareaId.isAcceptableOrUnknown(data['tarea_id']!, _tareaIdMeta),
      );
    }
    if (data.containsKey('evaluacion_id')) {
      context.handle(
        _evaluacionIdMeta,
        evaluacionId.isAcceptableOrUnknown(
          data['evaluacion_id']!,
          _evaluacionIdMeta,
        ),
      );
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    } else if (isInserting) {
      context.missing(_cantidadMeta);
    }
    if (data.containsKey('hora')) {
      context.handle(
        _horaMeta,
        hora.isAcceptableOrUnknown(data['hora']!, _horaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecordatorioFila map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordatorioFila(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tareaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tarea_id'],
      ),
      evaluacionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}evaluacion_id'],
      ),
      clase: $RecordatoriosTable.$converterclase.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}clase'],
        )!,
      ),
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      hora: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hora'],
      ),
    );
  }

  @override
  $RecordatoriosTable createAlias(String alias) {
    return $RecordatoriosTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ClaseRecordatorio, String, String> $converterclase =
      const EnumNameConverter<ClaseRecordatorio>(ClaseRecordatorio.values);
}

class RecordatorioFila extends DataClass
    implements Insertable<RecordatorioFila> {
  final int id;
  final int? tareaId;
  final int? evaluacionId;
  final ClaseRecordatorio clase;

  /// Minutos antes o días antes, según la clase.
  final int cantidad;

  /// Minutos desde medianoche; solo en "días antes, a una hora".
  final int? hora;
  const RecordatorioFila({
    required this.id,
    this.tareaId,
    this.evaluacionId,
    required this.clase,
    required this.cantidad,
    this.hora,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || tareaId != null) {
      map['tarea_id'] = Variable<int>(tareaId);
    }
    if (!nullToAbsent || evaluacionId != null) {
      map['evaluacion_id'] = Variable<int>(evaluacionId);
    }
    {
      map['clase'] = Variable<String>(
        $RecordatoriosTable.$converterclase.toSql(clase),
      );
    }
    map['cantidad'] = Variable<int>(cantidad);
    if (!nullToAbsent || hora != null) {
      map['hora'] = Variable<int>(hora);
    }
    return map;
  }

  RecordatoriosCompanion toCompanion(bool nullToAbsent) {
    return RecordatoriosCompanion(
      id: Value(id),
      tareaId: tareaId == null && nullToAbsent
          ? const Value.absent()
          : Value(tareaId),
      evaluacionId: evaluacionId == null && nullToAbsent
          ? const Value.absent()
          : Value(evaluacionId),
      clase: Value(clase),
      cantidad: Value(cantidad),
      hora: hora == null && nullToAbsent ? const Value.absent() : Value(hora),
    );
  }

  factory RecordatorioFila.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordatorioFila(
      id: serializer.fromJson<int>(json['id']),
      tareaId: serializer.fromJson<int?>(json['tareaId']),
      evaluacionId: serializer.fromJson<int?>(json['evaluacionId']),
      clase: $RecordatoriosTable.$converterclase.fromJson(
        serializer.fromJson<String>(json['clase']),
      ),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      hora: serializer.fromJson<int?>(json['hora']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tareaId': serializer.toJson<int?>(tareaId),
      'evaluacionId': serializer.toJson<int?>(evaluacionId),
      'clase': serializer.toJson<String>(
        $RecordatoriosTable.$converterclase.toJson(clase),
      ),
      'cantidad': serializer.toJson<int>(cantidad),
      'hora': serializer.toJson<int?>(hora),
    };
  }

  RecordatorioFila copyWith({
    int? id,
    Value<int?> tareaId = const Value.absent(),
    Value<int?> evaluacionId = const Value.absent(),
    ClaseRecordatorio? clase,
    int? cantidad,
    Value<int?> hora = const Value.absent(),
  }) => RecordatorioFila(
    id: id ?? this.id,
    tareaId: tareaId.present ? tareaId.value : this.tareaId,
    evaluacionId: evaluacionId.present ? evaluacionId.value : this.evaluacionId,
    clase: clase ?? this.clase,
    cantidad: cantidad ?? this.cantidad,
    hora: hora.present ? hora.value : this.hora,
  );
  RecordatorioFila copyWithCompanion(RecordatoriosCompanion data) {
    return RecordatorioFila(
      id: data.id.present ? data.id.value : this.id,
      tareaId: data.tareaId.present ? data.tareaId.value : this.tareaId,
      evaluacionId: data.evaluacionId.present
          ? data.evaluacionId.value
          : this.evaluacionId,
      clase: data.clase.present ? data.clase.value : this.clase,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      hora: data.hora.present ? data.hora.value : this.hora,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecordatorioFila(')
          ..write('id: $id, ')
          ..write('tareaId: $tareaId, ')
          ..write('evaluacionId: $evaluacionId, ')
          ..write('clase: $clase, ')
          ..write('cantidad: $cantidad, ')
          ..write('hora: $hora')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, tareaId, evaluacionId, clase, cantidad, hora);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordatorioFila &&
          other.id == this.id &&
          other.tareaId == this.tareaId &&
          other.evaluacionId == this.evaluacionId &&
          other.clase == this.clase &&
          other.cantidad == this.cantidad &&
          other.hora == this.hora);
}

class RecordatoriosCompanion extends UpdateCompanion<RecordatorioFila> {
  final Value<int> id;
  final Value<int?> tareaId;
  final Value<int?> evaluacionId;
  final Value<ClaseRecordatorio> clase;
  final Value<int> cantidad;
  final Value<int?> hora;
  const RecordatoriosCompanion({
    this.id = const Value.absent(),
    this.tareaId = const Value.absent(),
    this.evaluacionId = const Value.absent(),
    this.clase = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.hora = const Value.absent(),
  });
  RecordatoriosCompanion.insert({
    this.id = const Value.absent(),
    this.tareaId = const Value.absent(),
    this.evaluacionId = const Value.absent(),
    required ClaseRecordatorio clase,
    required int cantidad,
    this.hora = const Value.absent(),
  }) : clase = Value(clase),
       cantidad = Value(cantidad);
  static Insertable<RecordatorioFila> custom({
    Expression<int>? id,
    Expression<int>? tareaId,
    Expression<int>? evaluacionId,
    Expression<String>? clase,
    Expression<int>? cantidad,
    Expression<int>? hora,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tareaId != null) 'tarea_id': tareaId,
      if (evaluacionId != null) 'evaluacion_id': evaluacionId,
      if (clase != null) 'clase': clase,
      if (cantidad != null) 'cantidad': cantidad,
      if (hora != null) 'hora': hora,
    });
  }

  RecordatoriosCompanion copyWith({
    Value<int>? id,
    Value<int?>? tareaId,
    Value<int?>? evaluacionId,
    Value<ClaseRecordatorio>? clase,
    Value<int>? cantidad,
    Value<int?>? hora,
  }) {
    return RecordatoriosCompanion(
      id: id ?? this.id,
      tareaId: tareaId ?? this.tareaId,
      evaluacionId: evaluacionId ?? this.evaluacionId,
      clase: clase ?? this.clase,
      cantidad: cantidad ?? this.cantidad,
      hora: hora ?? this.hora,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tareaId.present) {
      map['tarea_id'] = Variable<int>(tareaId.value);
    }
    if (evaluacionId.present) {
      map['evaluacion_id'] = Variable<int>(evaluacionId.value);
    }
    if (clase.present) {
      map['clase'] = Variable<String>(
        $RecordatoriosTable.$converterclase.toSql(clase.value),
      );
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (hora.present) {
      map['hora'] = Variable<int>(hora.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordatoriosCompanion(')
          ..write('id: $id, ')
          ..write('tareaId: $tareaId, ')
          ..write('evaluacionId: $evaluacionId, ')
          ..write('clase: $clase, ')
          ..write('cantidad: $cantidad, ')
          ..write('hora: $hora')
          ..write(')'))
        .toString();
  }
}

abstract class _$BaseDatos extends GeneratedDatabase {
  _$BaseDatos(QueryExecutor e) : super(e);
  $BaseDatosManager get managers => $BaseDatosManager(this);
  late final $PerfilesTable perfiles = $PerfilesTable(this);
  late final $SemestresTable semestres = $SemestresTable(this);
  late final $PensumsTable pensums = $PensumsTable(this);
  late final $MateriasPensumTable materiasPensum = $MateriasPensumTable(this);
  late final $MateriasTable materias = $MateriasTable(this);
  late final $EvaluacionesTable evaluaciones = $EvaluacionesTable(this);
  late final $BloquesHorarioTable bloquesHorario = $BloquesHorarioTable(this);
  late final $TareasEventosTable tareasEventos = $TareasEventosTable(this);
  late final $RecordatoriosTable recordatorios = $RecordatoriosTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    perfiles,
    semestres,
    pensums,
    materiasPensum,
    materias,
    evaluaciones,
    bloquesHorario,
    tareasEventos,
    recordatorios,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pensums',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('materias_pensum', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'semestres',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('materias', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'materias_pensum',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('materias', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'materias',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('evaluaciones', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'materias',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bloques_horario', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'materias',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('tareas_eventos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'tareas_eventos',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recordatorios', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'evaluaciones',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recordatorios', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PerfilesTableCreateCompanionBuilder = PerfilesCompanion Function({
  Value<int> id,
  required String nombre,
  required String institucion,
  required String programa,
  required int notaMinima,
  required int notaMaxima,
  required int notaAprobatoria,
  required int decimales,
  required ModoRedondeo modoRedondeo,
  required bool redondearIntermedias,
});
typedef $$PerfilesTableUpdateCompanionBuilder = PerfilesCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<String> institucion,
  Value<String> programa,
  Value<int> notaMinima,
  Value<int> notaMaxima,
  Value<int> notaAprobatoria,
  Value<int> decimales,
  Value<ModoRedondeo> modoRedondeo,
  Value<bool> redondearIntermedias,
});

class $$PerfilesTableFilterComposer
    extends Composer<_$BaseDatos, $PerfilesTable> {
  $$PerfilesTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get programa => $composableBuilder(
    column: $table.programa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notaMinima => $composableBuilder(
    column: $table.notaMinima,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notaMaxima => $composableBuilder(
    column: $table.notaMaxima,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notaAprobatoria => $composableBuilder(
    column: $table.notaAprobatoria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get decimales => $composableBuilder(
    column: $table.decimales,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ModoRedondeo, ModoRedondeo, String>
  get modoRedondeo => $composableBuilder(
    column: $table.modoRedondeo,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get redondearIntermedias => $composableBuilder(
    column: $table.redondearIntermedias,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PerfilesTableOrderingComposer
    extends Composer<_$BaseDatos, $PerfilesTable> {
  $$PerfilesTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get programa => $composableBuilder(
    column: $table.programa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notaMinima => $composableBuilder(
    column: $table.notaMinima,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notaMaxima => $composableBuilder(
    column: $table.notaMaxima,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notaAprobatoria => $composableBuilder(
    column: $table.notaAprobatoria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get decimales => $composableBuilder(
    column: $table.decimales,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modoRedondeo => $composableBuilder(
    column: $table.modoRedondeo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get redondearIntermedias => $composableBuilder(
    column: $table.redondearIntermedias,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PerfilesTableAnnotationComposer
    extends Composer<_$BaseDatos, $PerfilesTable> {
  $$PerfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get programa =>
      $composableBuilder(column: $table.programa, builder: (column) => column);

  GeneratedColumn<int> get notaMinima => $composableBuilder(
    column: $table.notaMinima,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notaMaxima => $composableBuilder(
    column: $table.notaMaxima,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notaAprobatoria => $composableBuilder(
    column: $table.notaAprobatoria,
    builder: (column) => column,
  );

  GeneratedColumn<int> get decimales =>
      $composableBuilder(column: $table.decimales, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ModoRedondeo, String> get modoRedondeo =>
      $composableBuilder(
        column: $table.modoRedondeo,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get redondearIntermedias => $composableBuilder(
    column: $table.redondearIntermedias,
    builder: (column) => column,
  );
}

class $$PerfilesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $PerfilesTable,
          PerfilFila,
          $$PerfilesTableFilterComposer,
          $$PerfilesTableOrderingComposer,
          $$PerfilesTableAnnotationComposer,
          $$PerfilesTableCreateCompanionBuilder,
          $$PerfilesTableUpdateCompanionBuilder,
          (PerfilFila, BaseReferences<_$BaseDatos, $PerfilesTable, PerfilFila>),
          PerfilFila,
          PrefetchHooks Function()
        > {
  $$PerfilesTableTableManager(_$BaseDatos db, $PerfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> institucion = const Value.absent(),
                Value<String> programa = const Value.absent(),
                Value<int> notaMinima = const Value.absent(),
                Value<int> notaMaxima = const Value.absent(),
                Value<int> notaAprobatoria = const Value.absent(),
                Value<int> decimales = const Value.absent(),
                Value<ModoRedondeo> modoRedondeo = const Value.absent(),
                Value<bool> redondearIntermedias = const Value.absent(),
              }) => PerfilesCompanion(
                id: id,
                nombre: nombre,
                institucion: institucion,
                programa: programa,
                notaMinima: notaMinima,
                notaMaxima: notaMaxima,
                notaAprobatoria: notaAprobatoria,
                decimales: decimales,
                modoRedondeo: modoRedondeo,
                redondearIntermedias: redondearIntermedias,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                required String institucion,
                required String programa,
                required int notaMinima,
                required int notaMaxima,
                required int notaAprobatoria,
                required int decimales,
                required ModoRedondeo modoRedondeo,
                required bool redondearIntermedias,
              }) => PerfilesCompanion.insert(
                id: id,
                nombre: nombre,
                institucion: institucion,
                programa: programa,
                notaMinima: notaMinima,
                notaMaxima: notaMaxima,
                notaAprobatoria: notaAprobatoria,
                decimales: decimales,
                modoRedondeo: modoRedondeo,
                redondearIntermedias: redondearIntermedias,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PerfilesTable, PerfilFila>(table),
                  BaseReferences<_$BaseDatos, $PerfilesTable, PerfilFila>(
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

typedef $$PerfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $PerfilesTable,
      PerfilFila,
      $$PerfilesTableFilterComposer,
      $$PerfilesTableOrderingComposer,
      $$PerfilesTableAnnotationComposer,
      $$PerfilesTableCreateCompanionBuilder,
      $$PerfilesTableUpdateCompanionBuilder,
      (PerfilFila, BaseReferences<_$BaseDatos, $PerfilesTable, PerfilFila>),
      PerfilFila,
      PrefetchHooks Function()
    >;
typedef $$SemestresTableCreateCompanionBuilder = SemestresCompanion Function({
  Value<int> id,
  required String nombre,
  Value<DateTime?> fechaInicio,
  Value<DateTime?> fechaFin,
  Value<bool> activo,
});
typedef $$SemestresTableUpdateCompanionBuilder = SemestresCompanion Function({
  Value<int> id,
  Value<String> nombre,
  Value<DateTime?> fechaInicio,
  Value<DateTime?> fechaFin,
  Value<bool> activo,
});

final class $$SemestresTableReferences
    extends BaseReferences<_$BaseDatos, $SemestresTable, SemestreFila> {
  $$SemestresTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MateriasTable, List<MateriaFila>>
  _materiasRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.materias,
    aliasName: 'semestres__id__materias__semestre_id',
  );

  $$MateriasTableProcessedTableManager get materiasRefs {
    final manager = $$MateriasTableTableManager(
      $_db,
      $_db.materias,
    ).filter((f) => f.semestreId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_materiasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SemestresTableFilterComposer
    extends Composer<_$BaseDatos, $SemestresTable> {
  $$SemestresTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> materiasRefs(
    Expression<bool> Function($$MateriasTableFilterComposer f) f,
  ) {
    final $$MateriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.semestreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableFilterComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemestresTableOrderingComposer
    extends Composer<_$BaseDatos, $SemestresTable> {
  $$SemestresTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaFin => $composableBuilder(
    column: $table.fechaFin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SemestresTableAnnotationComposer
    extends Composer<_$BaseDatos, $SemestresTable> {
  $$SemestresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaInicio => $composableBuilder(
    column: $table.fechaInicio,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fechaFin =>
      $composableBuilder(column: $table.fechaFin, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> materiasRefs<T extends Object>(
    Expression<T> Function($$MateriasTableAnnotationComposer a) f,
  ) {
    final $$MateriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.semestreId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableAnnotationComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SemestresTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $SemestresTable,
          SemestreFila,
          $$SemestresTableFilterComposer,
          $$SemestresTableOrderingComposer,
          $$SemestresTableAnnotationComposer,
          $$SemestresTableCreateCompanionBuilder,
          $$SemestresTableUpdateCompanionBuilder,
          (SemestreFila, $$SemestresTableReferences),
          SemestreFila,
          PrefetchHooks Function({bool materiasRefs})
        > {
  $$SemestresTableTableManager(_$BaseDatos db, $SemestresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SemestresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SemestresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SemestresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<DateTime?> fechaInicio = const Value.absent(),
                Value<DateTime?> fechaFin = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => SemestresCompanion(
                id: id,
                nombre: nombre,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<DateTime?> fechaInicio = const Value.absent(),
                Value<DateTime?> fechaFin = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => SemestresCompanion.insert(
                id: id,
                nombre: nombre,
                fechaInicio: fechaInicio,
                fechaFin: fechaFin,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SemestresTable, SemestreFila>(table),
                  $$SemestresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({materiasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (materiasRefs) db.materias],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (materiasRefs)
                    await $_getPrefetchedDataByColumns<
                      SemestreFila,
                      $SemestresTable,
                      MateriaFila,
                      $MateriasTable
                    >(
                      currentTable: table,
                      referencedTable: $$SemestresTableReferences
                          ._materiasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SemestresTableReferences(
                            db,
                            table,
                            p0,
                          ).materiasRefs,
                      currentColumn: 'id',
                      referencedColumn: 'semestre_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SemestresTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $SemestresTable,
      SemestreFila,
      $$SemestresTableFilterComposer,
      $$SemestresTableOrderingComposer,
      $$SemestresTableAnnotationComposer,
      $$SemestresTableCreateCompanionBuilder,
      $$SemestresTableUpdateCompanionBuilder,
      (SemestreFila, $$SemestresTableReferences),
      SemestreFila,
      PrefetchHooks Function({bool materiasRefs})
    >;
typedef $$PensumsTableCreateCompanionBuilder = PensumsCompanion Function({
  Value<int> id,
  required String institucion,
  required String programa,
  required String version,
  Value<String?> fecha,
  required int formatoVersion,
  required String ciclos,
  required String areas,
  Value<bool> activo,
});
typedef $$PensumsTableUpdateCompanionBuilder = PensumsCompanion Function({
  Value<int> id,
  Value<String> institucion,
  Value<String> programa,
  Value<String> version,
  Value<String?> fecha,
  Value<int> formatoVersion,
  Value<String> ciclos,
  Value<String> areas,
  Value<bool> activo,
});

final class $$PensumsTableReferences
    extends BaseReferences<_$BaseDatos, $PensumsTable, PensumFila> {
  $$PensumsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MateriasPensumTable, List<MateriaPensumFila>>
  _materiasPensumRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.materiasPensum,
    aliasName: 'pensums__id__materias_pensum__pensum_id',
  );

  $$MateriasPensumTableProcessedTableManager get materiasPensumRefs {
    final manager = $$MateriasPensumTableTableManager(
      $_db,
      $_db.materiasPensum,
    ).filter((f) => f.pensumId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_materiasPensumRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PensumsTableFilterComposer
    extends Composer<_$BaseDatos, $PensumsTable> {
  $$PensumsTableFilterComposer({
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

  ColumnFilters<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get programa => $composableBuilder(
    column: $table.programa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get formatoVersion => $composableBuilder(
    column: $table.formatoVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ciclos => $composableBuilder(
    column: $table.ciclos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areas => $composableBuilder(
    column: $table.areas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> materiasPensumRefs(
    Expression<bool> Function($$MateriasPensumTableFilterComposer f) f,
  ) {
    final $$MateriasPensumTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materiasPensum,
      getReferencedColumn: (t) => t.pensumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasPensumTableFilterComposer(
            $db: $db,
            $table: $db.materiasPensum,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PensumsTableOrderingComposer
    extends Composer<_$BaseDatos, $PensumsTable> {
  $$PensumsTableOrderingComposer({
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

  ColumnOrderings<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get programa => $composableBuilder(
    column: $table.programa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get formatoVersion => $composableBuilder(
    column: $table.formatoVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ciclos => $composableBuilder(
    column: $table.ciclos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areas => $composableBuilder(
    column: $table.areas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get activo => $composableBuilder(
    column: $table.activo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PensumsTableAnnotationComposer
    extends Composer<_$BaseDatos, $PensumsTable> {
  $$PensumsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get institucion => $composableBuilder(
    column: $table.institucion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get programa =>
      $composableBuilder(column: $table.programa, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<String> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<int> get formatoVersion => $composableBuilder(
    column: $table.formatoVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ciclos =>
      $composableBuilder(column: $table.ciclos, builder: (column) => column);

  GeneratedColumn<String> get areas =>
      $composableBuilder(column: $table.areas, builder: (column) => column);

  GeneratedColumn<bool> get activo =>
      $composableBuilder(column: $table.activo, builder: (column) => column);

  Expression<T> materiasPensumRefs<T extends Object>(
    Expression<T> Function($$MateriasPensumTableAnnotationComposer a) f,
  ) {
    final $$MateriasPensumTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materiasPensum,
      getReferencedColumn: (t) => t.pensumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasPensumTableAnnotationComposer(
            $db: $db,
            $table: $db.materiasPensum,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PensumsTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $PensumsTable,
          PensumFila,
          $$PensumsTableFilterComposer,
          $$PensumsTableOrderingComposer,
          $$PensumsTableAnnotationComposer,
          $$PensumsTableCreateCompanionBuilder,
          $$PensumsTableUpdateCompanionBuilder,
          (PensumFila, $$PensumsTableReferences),
          PensumFila,
          PrefetchHooks Function({bool materiasPensumRefs})
        > {
  $$PensumsTableTableManager(_$BaseDatos db, $PensumsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PensumsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PensumsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PensumsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> institucion = const Value.absent(),
                Value<String> programa = const Value.absent(),
                Value<String> version = const Value.absent(),
                Value<String?> fecha = const Value.absent(),
                Value<int> formatoVersion = const Value.absent(),
                Value<String> ciclos = const Value.absent(),
                Value<String> areas = const Value.absent(),
                Value<bool> activo = const Value.absent(),
              }) => PensumsCompanion(
                id: id,
                institucion: institucion,
                programa: programa,
                version: version,
                fecha: fecha,
                formatoVersion: formatoVersion,
                ciclos: ciclos,
                areas: areas,
                activo: activo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String institucion,
                required String programa,
                required String version,
                Value<String?> fecha = const Value.absent(),
                required int formatoVersion,
                required String ciclos,
                required String areas,
                Value<bool> activo = const Value.absent(),
              }) => PensumsCompanion.insert(
                id: id,
                institucion: institucion,
                programa: programa,
                version: version,
                fecha: fecha,
                formatoVersion: formatoVersion,
                ciclos: ciclos,
                areas: areas,
                activo: activo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PensumsTable, PensumFila>(table),
                  $$PensumsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({materiasPensumRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (materiasPensumRefs) db.materiasPensum,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (materiasPensumRefs)
                    await $_getPrefetchedDataByColumns<
                      PensumFila,
                      $PensumsTable,
                      MateriaPensumFila,
                      $MateriasPensumTable
                    >(
                      currentTable: table,
                      referencedTable: $$PensumsTableReferences
                          ._materiasPensumRefsTable(db),
                      managerFromTypedResult: (p0) => $$PensumsTableReferences(
                        db,
                        table,
                        p0,
                      ).materiasPensumRefs,
                      currentColumn: 'id',
                      referencedColumn: 'pensum_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PensumsTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $PensumsTable,
      PensumFila,
      $$PensumsTableFilterComposer,
      $$PensumsTableOrderingComposer,
      $$PensumsTableAnnotationComposer,
      $$PensumsTableCreateCompanionBuilder,
      $$PensumsTableUpdateCompanionBuilder,
      (PensumFila, $$PensumsTableReferences),
      PensumFila,
      PrefetchHooks Function({bool materiasPensumRefs})
    >;
typedef $$MateriasPensumTableCreateCompanionBuilder =
    MateriasPensumCompanion Function({
      Value<int> id,
      required int pensumId,
      required String clave,
      Value<String?> codigo,
      required String nombre,
      Value<int?> nivel,
      required int creditos,
      required String area,
      required TipoMateriaPensum tipo,
      required String ciclo,
      Value<int?> horasPresenciales,
      Value<int?> horasIndependientes,
      required int orden,
    });
typedef $$MateriasPensumTableUpdateCompanionBuilder =
    MateriasPensumCompanion Function({
      Value<int> id,
      Value<int> pensumId,
      Value<String> clave,
      Value<String?> codigo,
      Value<String> nombre,
      Value<int?> nivel,
      Value<int> creditos,
      Value<String> area,
      Value<TipoMateriaPensum> tipo,
      Value<String> ciclo,
      Value<int?> horasPresenciales,
      Value<int?> horasIndependientes,
      Value<int> orden,
    });

final class $$MateriasPensumTableReferences
    extends
        BaseReferences<_$BaseDatos, $MateriasPensumTable, MateriaPensumFila> {
  $$MateriasPensumTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PensumsTable _pensumIdTable(_$BaseDatos db) =>
      db.pensums.createAlias('materias_pensum__pensum_id__pensums__id');

  $$PensumsTableProcessedTableManager get pensumId {
    final $_column = $_itemColumn<int>('pensum_id')!;

    final manager = $$PensumsTableTableManager(
      $_db,
      $_db.pensums,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pensumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MateriasTable, List<MateriaFila>>
  _materiasRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.materias,
    aliasName: 'materias_pensum__id__materias__materia_pensum_id',
  );

  $$MateriasTableProcessedTableManager get materiasRefs {
    final manager = $$MateriasTableTableManager(
      $_db,
      $_db.materias,
    ).filter((f) => f.materiaPensumId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_materiasRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MateriasPensumTableFilterComposer
    extends Composer<_$BaseDatos, $MateriasPensumTable> {
  $$MateriasPensumTableFilterComposer({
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

  ColumnFilters<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nivel => $composableBuilder(
    column: $table.nivel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get area => $composableBuilder(
    column: $table.area,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoMateriaPensum, TipoMateriaPensum, String>
  get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get ciclo => $composableBuilder(
    column: $table.ciclo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get horasPresenciales => $composableBuilder(
    column: $table.horasPresenciales,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get horasIndependientes => $composableBuilder(
    column: $table.horasIndependientes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnFilters(column),
  );

  $$PensumsTableFilterComposer get pensumId {
    final $$PensumsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pensumId,
      referencedTable: $db.pensums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PensumsTableFilterComposer(
            $db: $db,
            $table: $db.pensums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> materiasRefs(
    Expression<bool> Function($$MateriasTableFilterComposer f) f,
  ) {
    final $$MateriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.materiaPensumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableFilterComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MateriasPensumTableOrderingComposer
    extends Composer<_$BaseDatos, $MateriasPensumTable> {
  $$MateriasPensumTableOrderingComposer({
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

  ColumnOrderings<String> get clave => $composableBuilder(
    column: $table.clave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get codigo => $composableBuilder(
    column: $table.codigo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nivel => $composableBuilder(
    column: $table.nivel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get area => $composableBuilder(
    column: $table.area,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ciclo => $composableBuilder(
    column: $table.ciclo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get horasPresenciales => $composableBuilder(
    column: $table.horasPresenciales,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get horasIndependientes => $composableBuilder(
    column: $table.horasIndependientes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get orden => $composableBuilder(
    column: $table.orden,
    builder: (column) => ColumnOrderings(column),
  );

  $$PensumsTableOrderingComposer get pensumId {
    final $$PensumsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pensumId,
      referencedTable: $db.pensums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PensumsTableOrderingComposer(
            $db: $db,
            $table: $db.pensums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MateriasPensumTableAnnotationComposer
    extends Composer<_$BaseDatos, $MateriasPensumTable> {
  $$MateriasPensumTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clave =>
      $composableBuilder(column: $table.clave, builder: (column) => column);

  GeneratedColumn<String> get codigo =>
      $composableBuilder(column: $table.codigo, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get nivel =>
      $composableBuilder(column: $table.nivel, builder: (column) => column);

  GeneratedColumn<int> get creditos =>
      $composableBuilder(column: $table.creditos, builder: (column) => column);

  GeneratedColumn<String> get area =>
      $composableBuilder(column: $table.area, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoMateriaPensum, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get ciclo =>
      $composableBuilder(column: $table.ciclo, builder: (column) => column);

  GeneratedColumn<int> get horasPresenciales => $composableBuilder(
    column: $table.horasPresenciales,
    builder: (column) => column,
  );

  GeneratedColumn<int> get horasIndependientes => $composableBuilder(
    column: $table.horasIndependientes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get orden =>
      $composableBuilder(column: $table.orden, builder: (column) => column);

  $$PensumsTableAnnotationComposer get pensumId {
    final $$PensumsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pensumId,
      referencedTable: $db.pensums,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PensumsTableAnnotationComposer(
            $db: $db,
            $table: $db.pensums,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> materiasRefs<T extends Object>(
    Expression<T> Function($$MateriasTableAnnotationComposer a) f,
  ) {
    final $$MateriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.materiaPensumId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableAnnotationComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MateriasPensumTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $MateriasPensumTable,
          MateriaPensumFila,
          $$MateriasPensumTableFilterComposer,
          $$MateriasPensumTableOrderingComposer,
          $$MateriasPensumTableAnnotationComposer,
          $$MateriasPensumTableCreateCompanionBuilder,
          $$MateriasPensumTableUpdateCompanionBuilder,
          (MateriaPensumFila, $$MateriasPensumTableReferences),
          MateriaPensumFila,
          PrefetchHooks Function({bool pensumId, bool materiasRefs})
        > {
  $$MateriasPensumTableTableManager(_$BaseDatos db, $MateriasPensumTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MateriasPensumTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MateriasPensumTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MateriasPensumTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> pensumId = const Value.absent(),
                Value<String> clave = const Value.absent(),
                Value<String?> codigo = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int?> nivel = const Value.absent(),
                Value<int> creditos = const Value.absent(),
                Value<String> area = const Value.absent(),
                Value<TipoMateriaPensum> tipo = const Value.absent(),
                Value<String> ciclo = const Value.absent(),
                Value<int?> horasPresenciales = const Value.absent(),
                Value<int?> horasIndependientes = const Value.absent(),
                Value<int> orden = const Value.absent(),
              }) => MateriasPensumCompanion(
                id: id,
                pensumId: pensumId,
                clave: clave,
                codigo: codigo,
                nombre: nombre,
                nivel: nivel,
                creditos: creditos,
                area: area,
                tipo: tipo,
                ciclo: ciclo,
                horasPresenciales: horasPresenciales,
                horasIndependientes: horasIndependientes,
                orden: orden,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int pensumId,
                required String clave,
                Value<String?> codigo = const Value.absent(),
                required String nombre,
                Value<int?> nivel = const Value.absent(),
                required int creditos,
                required String area,
                required TipoMateriaPensum tipo,
                required String ciclo,
                Value<int?> horasPresenciales = const Value.absent(),
                Value<int?> horasIndependientes = const Value.absent(),
                required int orden,
              }) => MateriasPensumCompanion.insert(
                id: id,
                pensumId: pensumId,
                clave: clave,
                codigo: codigo,
                nombre: nombre,
                nivel: nivel,
                creditos: creditos,
                area: area,
                tipo: tipo,
                ciclo: ciclo,
                horasPresenciales: horasPresenciales,
                horasIndependientes: horasIndependientes,
                orden: orden,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MateriasPensumTable, MateriaPensumFila>(table),
                  $$MateriasPensumTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pensumId = false, materiasRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (materiasRefs) db.materias],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pensumId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pensumId,
                        referencedTable: $$MateriasPensumTableReferences
                            ._pensumIdTable(db),
                        referencedColumn: $$MateriasPensumTableReferences
                            ._pensumIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (materiasRefs)
                    await $_getPrefetchedDataByColumns<
                      MateriaPensumFila,
                      $MateriasPensumTable,
                      MateriaFila,
                      $MateriasTable
                    >(
                      currentTable: table,
                      referencedTable: $$MateriasPensumTableReferences
                          ._materiasRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MateriasPensumTableReferences(
                            db,
                            table,
                            p0,
                          ).materiasRefs,
                      currentColumn: 'id',
                      referencedColumn: 'materia_pensum_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MateriasPensumTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $MateriasPensumTable,
      MateriaPensumFila,
      $$MateriasPensumTableFilterComposer,
      $$MateriasPensumTableOrderingComposer,
      $$MateriasPensumTableAnnotationComposer,
      $$MateriasPensumTableCreateCompanionBuilder,
      $$MateriasPensumTableUpdateCompanionBuilder,
      (MateriaPensumFila, $$MateriasPensumTableReferences),
      MateriaPensumFila,
      PrefetchHooks Function({bool pensumId, bool materiasRefs})
    >;
typedef $$MateriasTableCreateCompanionBuilder = MateriasCompanion Function({
  Value<int> id,
  required int semestreId,
  required String nombre,
  Value<String> docente,
  required int creditos,
  required int color,
  required EstadoMateria estado,
  Value<DateTime?> fechaCancelacion,
  Value<int?> notaFinal,
  Value<int?> materiaPensumId,
});
typedef $$MateriasTableUpdateCompanionBuilder = MateriasCompanion Function({
  Value<int> id,
  Value<int> semestreId,
  Value<String> nombre,
  Value<String> docente,
  Value<int> creditos,
  Value<int> color,
  Value<EstadoMateria> estado,
  Value<DateTime?> fechaCancelacion,
  Value<int?> notaFinal,
  Value<int?> materiaPensumId,
});

final class $$MateriasTableReferences
    extends BaseReferences<_$BaseDatos, $MateriasTable, MateriaFila> {
  $$MateriasTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SemestresTable _semestreIdTable(_$BaseDatos db) =>
      db.semestres.createAlias('materias__semestre_id__semestres__id');

  $$SemestresTableProcessedTableManager get semestreId {
    final $_column = $_itemColumn<int>('semestre_id')!;

    final manager = $$SemestresTableTableManager(
      $_db,
      $_db.semestres,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_semestreIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MateriasPensumTable _materiaPensumIdTable(_$BaseDatos db) => db
      .materiasPensum
      .createAlias('materias__materia_pensum_id__materias_pensum__id');

  $$MateriasPensumTableProcessedTableManager? get materiaPensumId {
    final $_column = $_itemColumn<int>('materia_pensum_id');
    if ($_column == null) return null;
    final manager = $$MateriasPensumTableTableManager(
      $_db,
      $_db.materiasPensum,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materiaPensumIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$EvaluacionesTable, List<EvaluacionFila>>
  _evaluacionesRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.evaluaciones,
    aliasName: 'materias__id__evaluaciones__materia_id',
  );

  $$EvaluacionesTableProcessedTableManager get evaluacionesRefs {
    final manager = $$EvaluacionesTableTableManager(
      $_db,
      $_db.evaluaciones,
    ).filter((f) => f.materiaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_evaluacionesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BloquesHorarioTable, List<BloqueFila>>
  _bloquesHorarioRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.bloquesHorario,
    aliasName: 'materias__id__bloques_horario__materia_id',
  );

  $$BloquesHorarioTableProcessedTableManager get bloquesHorarioRefs {
    final manager = $$BloquesHorarioTableTableManager(
      $_db,
      $_db.bloquesHorario,
    ).filter((f) => f.materiaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bloquesHorarioRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TareasEventosTable, List<TareaFila>>
  _tareasEventosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.tareasEventos,
    aliasName: 'materias__id__tareas_eventos__materia_id',
  );

  $$TareasEventosTableProcessedTableManager get tareasEventosRefs {
    final manager = $$TareasEventosTableTableManager(
      $_db,
      $_db.tareasEventos,
    ).filter((f) => f.materiaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tareasEventosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MateriasTableFilterComposer
    extends Composer<_$BaseDatos, $MateriasTable> {
  $$MateriasTableFilterComposer({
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

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get docente => $composableBuilder(
    column: $table.docente,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EstadoMateria, EstadoMateria, String>
  get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get fechaCancelacion => $composableBuilder(
    column: $table.fechaCancelacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notaFinal => $composableBuilder(
    column: $table.notaFinal,
    builder: (column) => ColumnFilters(column),
  );

  $$SemestresTableFilterComposer get semestreId {
    final $$SemestresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semestreId,
      referencedTable: $db.semestres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemestresTableFilterComposer(
            $db: $db,
            $table: $db.semestres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MateriasPensumTableFilterComposer get materiaPensumId {
    final $$MateriasPensumTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaPensumId,
      referencedTable: $db.materiasPensum,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasPensumTableFilterComposer(
            $db: $db,
            $table: $db.materiasPensum,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> evaluacionesRefs(
    Expression<bool> Function($$EvaluacionesTableFilterComposer f) f,
  ) {
    final $$EvaluacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evaluaciones,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvaluacionesTableFilterComposer(
            $db: $db,
            $table: $db.evaluaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> bloquesHorarioRefs(
    Expression<bool> Function($$BloquesHorarioTableFilterComposer f) f,
  ) {
    final $$BloquesHorarioTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bloquesHorario,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BloquesHorarioTableFilterComposer(
            $db: $db,
            $table: $db.bloquesHorario,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tareasEventosRefs(
    Expression<bool> Function($$TareasEventosTableFilterComposer f) f,
  ) {
    final $$TareasEventosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tareasEventos,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasEventosTableFilterComposer(
            $db: $db,
            $table: $db.tareasEventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MateriasTableOrderingComposer
    extends Composer<_$BaseDatos, $MateriasTable> {
  $$MateriasTableOrderingComposer({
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

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get docente => $composableBuilder(
    column: $table.docente,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditos => $composableBuilder(
    column: $table.creditos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fechaCancelacion => $composableBuilder(
    column: $table.fechaCancelacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notaFinal => $composableBuilder(
    column: $table.notaFinal,
    builder: (column) => ColumnOrderings(column),
  );

  $$SemestresTableOrderingComposer get semestreId {
    final $$SemestresTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semestreId,
      referencedTable: $db.semestres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemestresTableOrderingComposer(
            $db: $db,
            $table: $db.semestres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MateriasPensumTableOrderingComposer get materiaPensumId {
    final $$MateriasPensumTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaPensumId,
      referencedTable: $db.materiasPensum,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasPensumTableOrderingComposer(
            $db: $db,
            $table: $db.materiasPensum,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MateriasTableAnnotationComposer
    extends Composer<_$BaseDatos, $MateriasTable> {
  $$MateriasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<String> get docente =>
      $composableBuilder(column: $table.docente, builder: (column) => column);

  GeneratedColumn<int> get creditos =>
      $composableBuilder(column: $table.creditos, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EstadoMateria, String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumn<DateTime> get fechaCancelacion => $composableBuilder(
    column: $table.fechaCancelacion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get notaFinal =>
      $composableBuilder(column: $table.notaFinal, builder: (column) => column);

  $$SemestresTableAnnotationComposer get semestreId {
    final $$SemestresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.semestreId,
      referencedTable: $db.semestres,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SemestresTableAnnotationComposer(
            $db: $db,
            $table: $db.semestres,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MateriasPensumTableAnnotationComposer get materiaPensumId {
    final $$MateriasPensumTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaPensumId,
      referencedTable: $db.materiasPensum,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasPensumTableAnnotationComposer(
            $db: $db,
            $table: $db.materiasPensum,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> evaluacionesRefs<T extends Object>(
    Expression<T> Function($$EvaluacionesTableAnnotationComposer a) f,
  ) {
    final $$EvaluacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.evaluaciones,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvaluacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.evaluaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> bloquesHorarioRefs<T extends Object>(
    Expression<T> Function($$BloquesHorarioTableAnnotationComposer a) f,
  ) {
    final $$BloquesHorarioTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bloquesHorario,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BloquesHorarioTableAnnotationComposer(
            $db: $db,
            $table: $db.bloquesHorario,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tareasEventosRefs<T extends Object>(
    Expression<T> Function($$TareasEventosTableAnnotationComposer a) f,
  ) {
    final $$TareasEventosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tareasEventos,
      getReferencedColumn: (t) => t.materiaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasEventosTableAnnotationComposer(
            $db: $db,
            $table: $db.tareasEventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MateriasTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $MateriasTable,
          MateriaFila,
          $$MateriasTableFilterComposer,
          $$MateriasTableOrderingComposer,
          $$MateriasTableAnnotationComposer,
          $$MateriasTableCreateCompanionBuilder,
          $$MateriasTableUpdateCompanionBuilder,
          (MateriaFila, $$MateriasTableReferences),
          MateriaFila,
          PrefetchHooks Function({
            bool semestreId,
            bool materiaPensumId,
            bool evaluacionesRefs,
            bool bloquesHorarioRefs,
            bool tareasEventosRefs,
          })
        > {
  $$MateriasTableTableManager(_$BaseDatos db, $MateriasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MateriasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MateriasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MateriasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> semestreId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<String> docente = const Value.absent(),
                Value<int> creditos = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<EstadoMateria> estado = const Value.absent(),
                Value<DateTime?> fechaCancelacion = const Value.absent(),
                Value<int?> notaFinal = const Value.absent(),
                Value<int?> materiaPensumId = const Value.absent(),
              }) => MateriasCompanion(
                id: id,
                semestreId: semestreId,
                nombre: nombre,
                docente: docente,
                creditos: creditos,
                color: color,
                estado: estado,
                fechaCancelacion: fechaCancelacion,
                notaFinal: notaFinal,
                materiaPensumId: materiaPensumId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int semestreId,
                required String nombre,
                Value<String> docente = const Value.absent(),
                required int creditos,
                required int color,
                required EstadoMateria estado,
                Value<DateTime?> fechaCancelacion = const Value.absent(),
                Value<int?> notaFinal = const Value.absent(),
                Value<int?> materiaPensumId = const Value.absent(),
              }) => MateriasCompanion.insert(
                id: id,
                semestreId: semestreId,
                nombre: nombre,
                docente: docente,
                creditos: creditos,
                color: color,
                estado: estado,
                fechaCancelacion: fechaCancelacion,
                notaFinal: notaFinal,
                materiaPensumId: materiaPensumId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MateriasTable, MateriaFila>(table),
                  $$MateriasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                semestreId = false,
                materiaPensumId = false,
                evaluacionesRefs = false,
                bloquesHorarioRefs = false,
                tareasEventosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (evaluacionesRefs) db.evaluaciones,
                    if (bloquesHorarioRefs) db.bloquesHorario,
                    if (tareasEventosRefs) db.tareasEventos,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (semestreId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.semestreId,
                            referencedTable: $$MateriasTableReferences
                                ._semestreIdTable(db),
                            referencedColumn: $$MateriasTableReferences
                                ._semestreIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (materiaPensumId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.materiaPensumId,
                            referencedTable: $$MateriasTableReferences
                                ._materiaPensumIdTable(db),
                            referencedColumn: $$MateriasTableReferences
                                ._materiaPensumIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (evaluacionesRefs)
                        await $_getPrefetchedDataByColumns<
                          MateriaFila,
                          $MateriasTable,
                          EvaluacionFila,
                          $EvaluacionesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MateriasTableReferences
                              ._evaluacionesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MateriasTableReferences(
                                db,
                                table,
                                p0,
                              ).evaluacionesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'materia_id',
                          typedResults: items,
                        ),
                      if (bloquesHorarioRefs)
                        await $_getPrefetchedDataByColumns<
                          MateriaFila,
                          $MateriasTable,
                          BloqueFila,
                          $BloquesHorarioTable
                        >(
                          currentTable: table,
                          referencedTable: $$MateriasTableReferences
                              ._bloquesHorarioRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MateriasTableReferences(
                                db,
                                table,
                                p0,
                              ).bloquesHorarioRefs,
                          currentColumn: 'id',
                          referencedColumn: 'materia_id',
                          typedResults: items,
                        ),
                      if (tareasEventosRefs)
                        await $_getPrefetchedDataByColumns<
                          MateriaFila,
                          $MateriasTable,
                          TareaFila,
                          $TareasEventosTable
                        >(
                          currentTable: table,
                          referencedTable: $$MateriasTableReferences
                              ._tareasEventosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MateriasTableReferences(
                                db,
                                table,
                                p0,
                              ).tareasEventosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'materia_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MateriasTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $MateriasTable,
      MateriaFila,
      $$MateriasTableFilterComposer,
      $$MateriasTableOrderingComposer,
      $$MateriasTableAnnotationComposer,
      $$MateriasTableCreateCompanionBuilder,
      $$MateriasTableUpdateCompanionBuilder,
      (MateriaFila, $$MateriasTableReferences),
      MateriaFila,
      PrefetchHooks Function({
        bool semestreId,
        bool materiaPensumId,
        bool evaluacionesRefs,
        bool bloquesHorarioRefs,
        bool tareasEventosRefs,
      })
    >;
typedef $$EvaluacionesTableCreateCompanionBuilder =
    EvaluacionesCompanion Function({
      Value<int> id,
      required int materiaId,
      Value<int?> padreId,
      required String nombre,
      Value<int?> porcentaje,
      Value<int?> nota,
      Value<DateTime?> fecha,
      Value<int?> notaSupuesta,
      Value<int?> hora,
      Value<ModoAvisos> avisos,
    });
typedef $$EvaluacionesTableUpdateCompanionBuilder =
    EvaluacionesCompanion Function({
      Value<int> id,
      Value<int> materiaId,
      Value<int?> padreId,
      Value<String> nombre,
      Value<int?> porcentaje,
      Value<int?> nota,
      Value<DateTime?> fecha,
      Value<int?> notaSupuesta,
      Value<int?> hora,
      Value<ModoAvisos> avisos,
    });

final class $$EvaluacionesTableReferences
    extends BaseReferences<_$BaseDatos, $EvaluacionesTable, EvaluacionFila> {
  $$EvaluacionesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MateriasTable _materiaIdTable(_$BaseDatos db) =>
      db.materias.createAlias('evaluaciones__materia_id__materias__id');

  $$MateriasTableProcessedTableManager get materiaId {
    final $_column = $_itemColumn<int>('materia_id')!;

    final manager = $$MateriasTableTableManager(
      $_db,
      $_db.materias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materiaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecordatoriosTable, List<RecordatorioFila>>
  _recordatoriosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.recordatorios,
    aliasName: 'evaluaciones__id__recordatorios__evaluacion_id',
  );

  $$RecordatoriosTableProcessedTableManager get recordatoriosRefs {
    final manager = $$RecordatoriosTableTableManager(
      $_db,
      $_db.recordatorios,
    ).filter((f) => f.evaluacionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recordatoriosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EvaluacionesTableFilterComposer
    extends Composer<_$BaseDatos, $EvaluacionesTable> {
  $$EvaluacionesTableFilterComposer({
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

  ColumnFilters<int> get padreId => $composableBuilder(
    column: $table.padreId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get porcentaje => $composableBuilder(
    column: $table.porcentaje,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get notaSupuesta => $composableBuilder(
    column: $table.notaSupuesta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ModoAvisos, ModoAvisos, String> get avisos =>
      $composableBuilder(
        column: $table.avisos,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$MateriasTableFilterComposer get materiaId {
    final $$MateriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableFilterComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recordatoriosRefs(
    Expression<bool> Function($$RecordatoriosTableFilterComposer f) f,
  ) {
    final $$RecordatoriosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recordatorios,
      getReferencedColumn: (t) => t.evaluacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordatoriosTableFilterComposer(
            $db: $db,
            $table: $db.recordatorios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EvaluacionesTableOrderingComposer
    extends Composer<_$BaseDatos, $EvaluacionesTable> {
  $$EvaluacionesTableOrderingComposer({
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

  ColumnOrderings<int> get padreId => $composableBuilder(
    column: $table.padreId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get porcentaje => $composableBuilder(
    column: $table.porcentaje,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nota => $composableBuilder(
    column: $table.nota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get notaSupuesta => $composableBuilder(
    column: $table.notaSupuesta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avisos => $composableBuilder(
    column: $table.avisos,
    builder: (column) => ColumnOrderings(column),
  );

  $$MateriasTableOrderingComposer get materiaId {
    final $$MateriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableOrderingComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EvaluacionesTableAnnotationComposer
    extends Composer<_$BaseDatos, $EvaluacionesTable> {
  $$EvaluacionesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get padreId =>
      $composableBuilder(column: $table.padreId, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get porcentaje => $composableBuilder(
    column: $table.porcentaje,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nota =>
      $composableBuilder(column: $table.nota, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<int> get notaSupuesta => $composableBuilder(
    column: $table.notaSupuesta,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hora =>
      $composableBuilder(column: $table.hora, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ModoAvisos, String> get avisos =>
      $composableBuilder(column: $table.avisos, builder: (column) => column);

  $$MateriasTableAnnotationComposer get materiaId {
    final $$MateriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableAnnotationComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recordatoriosRefs<T extends Object>(
    Expression<T> Function($$RecordatoriosTableAnnotationComposer a) f,
  ) {
    final $$RecordatoriosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recordatorios,
      getReferencedColumn: (t) => t.evaluacionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordatoriosTableAnnotationComposer(
            $db: $db,
            $table: $db.recordatorios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EvaluacionesTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $EvaluacionesTable,
          EvaluacionFila,
          $$EvaluacionesTableFilterComposer,
          $$EvaluacionesTableOrderingComposer,
          $$EvaluacionesTableAnnotationComposer,
          $$EvaluacionesTableCreateCompanionBuilder,
          $$EvaluacionesTableUpdateCompanionBuilder,
          (EvaluacionFila, $$EvaluacionesTableReferences),
          EvaluacionFila,
          PrefetchHooks Function({bool materiaId, bool recordatoriosRefs})
        > {
  $$EvaluacionesTableTableManager(_$BaseDatos db, $EvaluacionesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvaluacionesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvaluacionesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvaluacionesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> materiaId = const Value.absent(),
                Value<int?> padreId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int?> porcentaje = const Value.absent(),
                Value<int?> nota = const Value.absent(),
                Value<DateTime?> fecha = const Value.absent(),
                Value<int?> notaSupuesta = const Value.absent(),
                Value<int?> hora = const Value.absent(),
                Value<ModoAvisos> avisos = const Value.absent(),
              }) => EvaluacionesCompanion(
                id: id,
                materiaId: materiaId,
                padreId: padreId,
                nombre: nombre,
                porcentaje: porcentaje,
                nota: nota,
                fecha: fecha,
                notaSupuesta: notaSupuesta,
                hora: hora,
                avisos: avisos,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int materiaId,
                Value<int?> padreId = const Value.absent(),
                required String nombre,
                Value<int?> porcentaje = const Value.absent(),
                Value<int?> nota = const Value.absent(),
                Value<DateTime?> fecha = const Value.absent(),
                Value<int?> notaSupuesta = const Value.absent(),
                Value<int?> hora = const Value.absent(),
                Value<ModoAvisos> avisos = const Value.absent(),
              }) => EvaluacionesCompanion.insert(
                id: id,
                materiaId: materiaId,
                padreId: padreId,
                nombre: nombre,
                porcentaje: porcentaje,
                nota: nota,
                fecha: fecha,
                notaSupuesta: notaSupuesta,
                hora: hora,
                avisos: avisos,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EvaluacionesTable, EvaluacionFila>(table),
                  $$EvaluacionesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({materiaId = false, recordatoriosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recordatoriosRefs) db.recordatorios,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (materiaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.materiaId,
                            referencedTable: $$EvaluacionesTableReferences
                                ._materiaIdTable(db),
                            referencedColumn: $$EvaluacionesTableReferences
                                ._materiaIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recordatoriosRefs)
                        await $_getPrefetchedDataByColumns<
                          EvaluacionFila,
                          $EvaluacionesTable,
                          RecordatorioFila,
                          $RecordatoriosTable
                        >(
                          currentTable: table,
                          referencedTable: $$EvaluacionesTableReferences
                              ._recordatoriosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EvaluacionesTableReferences(
                                db,
                                table,
                                p0,
                              ).recordatoriosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'evaluacion_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EvaluacionesTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $EvaluacionesTable,
      EvaluacionFila,
      $$EvaluacionesTableFilterComposer,
      $$EvaluacionesTableOrderingComposer,
      $$EvaluacionesTableAnnotationComposer,
      $$EvaluacionesTableCreateCompanionBuilder,
      $$EvaluacionesTableUpdateCompanionBuilder,
      (EvaluacionFila, $$EvaluacionesTableReferences),
      EvaluacionFila,
      PrefetchHooks Function({bool materiaId, bool recordatoriosRefs})
    >;
typedef $$BloquesHorarioTableCreateCompanionBuilder =
    BloquesHorarioCompanion Function({
      Value<int> id,
      required int materiaId,
      required int dia,
      required int inicio,
      required int fin,
      Value<String> salon,
    });
typedef $$BloquesHorarioTableUpdateCompanionBuilder =
    BloquesHorarioCompanion Function({
      Value<int> id,
      Value<int> materiaId,
      Value<int> dia,
      Value<int> inicio,
      Value<int> fin,
      Value<String> salon,
    });

final class $$BloquesHorarioTableReferences
    extends BaseReferences<_$BaseDatos, $BloquesHorarioTable, BloqueFila> {
  $$BloquesHorarioTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MateriasTable _materiaIdTable(_$BaseDatos db) =>
      db.materias.createAlias('bloques_horario__materia_id__materias__id');

  $$MateriasTableProcessedTableManager get materiaId {
    final $_column = $_itemColumn<int>('materia_id')!;

    final manager = $$MateriasTableTableManager(
      $_db,
      $_db.materias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materiaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BloquesHorarioTableFilterComposer
    extends Composer<_$BaseDatos, $BloquesHorarioTable> {
  $$BloquesHorarioTableFilterComposer({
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

  ColumnFilters<int> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fin => $composableBuilder(
    column: $table.fin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salon => $composableBuilder(
    column: $table.salon,
    builder: (column) => ColumnFilters(column),
  );

  $$MateriasTableFilterComposer get materiaId {
    final $$MateriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableFilterComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BloquesHorarioTableOrderingComposer
    extends Composer<_$BaseDatos, $BloquesHorarioTable> {
  $$BloquesHorarioTableOrderingComposer({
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

  ColumnOrderings<int> get dia => $composableBuilder(
    column: $table.dia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get inicio => $composableBuilder(
    column: $table.inicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fin => $composableBuilder(
    column: $table.fin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salon => $composableBuilder(
    column: $table.salon,
    builder: (column) => ColumnOrderings(column),
  );

  $$MateriasTableOrderingComposer get materiaId {
    final $$MateriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableOrderingComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BloquesHorarioTableAnnotationComposer
    extends Composer<_$BaseDatos, $BloquesHorarioTable> {
  $$BloquesHorarioTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dia =>
      $composableBuilder(column: $table.dia, builder: (column) => column);

  GeneratedColumn<int> get inicio =>
      $composableBuilder(column: $table.inicio, builder: (column) => column);

  GeneratedColumn<int> get fin =>
      $composableBuilder(column: $table.fin, builder: (column) => column);

  GeneratedColumn<String> get salon =>
      $composableBuilder(column: $table.salon, builder: (column) => column);

  $$MateriasTableAnnotationComposer get materiaId {
    final $$MateriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableAnnotationComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BloquesHorarioTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $BloquesHorarioTable,
          BloqueFila,
          $$BloquesHorarioTableFilterComposer,
          $$BloquesHorarioTableOrderingComposer,
          $$BloquesHorarioTableAnnotationComposer,
          $$BloquesHorarioTableCreateCompanionBuilder,
          $$BloquesHorarioTableUpdateCompanionBuilder,
          (BloqueFila, $$BloquesHorarioTableReferences),
          BloqueFila,
          PrefetchHooks Function({bool materiaId})
        > {
  $$BloquesHorarioTableTableManager(_$BaseDatos db, $BloquesHorarioTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BloquesHorarioTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BloquesHorarioTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BloquesHorarioTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> materiaId = const Value.absent(),
                Value<int> dia = const Value.absent(),
                Value<int> inicio = const Value.absent(),
                Value<int> fin = const Value.absent(),
                Value<String> salon = const Value.absent(),
              }) => BloquesHorarioCompanion(
                id: id,
                materiaId: materiaId,
                dia: dia,
                inicio: inicio,
                fin: fin,
                salon: salon,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int materiaId,
                required int dia,
                required int inicio,
                required int fin,
                Value<String> salon = const Value.absent(),
              }) => BloquesHorarioCompanion.insert(
                id: id,
                materiaId: materiaId,
                dia: dia,
                inicio: inicio,
                fin: fin,
                salon: salon,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BloquesHorarioTable, BloqueFila>(table),
                  $$BloquesHorarioTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({materiaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (materiaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.materiaId,
                        referencedTable: $$BloquesHorarioTableReferences
                            ._materiaIdTable(db),
                        referencedColumn: $$BloquesHorarioTableReferences
                            ._materiaIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BloquesHorarioTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $BloquesHorarioTable,
      BloqueFila,
      $$BloquesHorarioTableFilterComposer,
      $$BloquesHorarioTableOrderingComposer,
      $$BloquesHorarioTableAnnotationComposer,
      $$BloquesHorarioTableCreateCompanionBuilder,
      $$BloquesHorarioTableUpdateCompanionBuilder,
      (BloqueFila, $$BloquesHorarioTableReferences),
      BloqueFila,
      PrefetchHooks Function({bool materiaId})
    >;
typedef $$TareasEventosTableCreateCompanionBuilder =
    TareasEventosCompanion Function({
      Value<int> id,
      Value<int?> materiaId,
      required String titulo,
      Value<String> descripcion,
      required DateTime fecha,
      Value<int?> hora,
      required TipoTarea tipo,
      required EstadoTarea estado,
      Value<ModoAvisos> avisos,
    });
typedef $$TareasEventosTableUpdateCompanionBuilder =
    TareasEventosCompanion Function({
      Value<int> id,
      Value<int?> materiaId,
      Value<String> titulo,
      Value<String> descripcion,
      Value<DateTime> fecha,
      Value<int?> hora,
      Value<TipoTarea> tipo,
      Value<EstadoTarea> estado,
      Value<ModoAvisos> avisos,
    });

final class $$TareasEventosTableReferences
    extends BaseReferences<_$BaseDatos, $TareasEventosTable, TareaFila> {
  $$TareasEventosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MateriasTable _materiaIdTable(_$BaseDatos db) =>
      db.materias.createAlias('tareas_eventos__materia_id__materias__id');

  $$MateriasTableProcessedTableManager? get materiaId {
    final $_column = $_itemColumn<int>('materia_id');
    if ($_column == null) return null;
    final manager = $$MateriasTableTableManager(
      $_db,
      $_db.materias,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_materiaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$RecordatoriosTable, List<RecordatorioFila>>
  _recordatoriosRefsTable(_$BaseDatos db) => MultiTypedResultKey.fromTable(
    db.recordatorios,
    aliasName: 'tareas_eventos__id__recordatorios__tarea_id',
  );

  $$RecordatoriosTableProcessedTableManager get recordatoriosRefs {
    final manager = $$RecordatoriosTableTableManager(
      $_db,
      $_db.recordatorios,
    ).filter((f) => f.tareaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recordatoriosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TareasEventosTableFilterComposer
    extends Composer<_$BaseDatos, $TareasEventosTable> {
  $$TareasEventosTableFilterComposer({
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

  ColumnFilters<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<TipoTarea, TipoTarea, String> get tipo =>
      $composableBuilder(
        column: $table.tipo,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<EstadoTarea, EstadoTarea, String> get estado =>
      $composableBuilder(
        column: $table.estado,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ModoAvisos, ModoAvisos, String> get avisos =>
      $composableBuilder(
        column: $table.avisos,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$MateriasTableFilterComposer get materiaId {
    final $$MateriasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableFilterComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> recordatoriosRefs(
    Expression<bool> Function($$RecordatoriosTableFilterComposer f) f,
  ) {
    final $$RecordatoriosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recordatorios,
      getReferencedColumn: (t) => t.tareaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordatoriosTableFilterComposer(
            $db: $db,
            $table: $db.recordatorios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TareasEventosTableOrderingComposer
    extends Composer<_$BaseDatos, $TareasEventosTable> {
  $$TareasEventosTableOrderingComposer({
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

  ColumnOrderings<String> get titulo => $composableBuilder(
    column: $table.titulo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estado => $composableBuilder(
    column: $table.estado,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avisos => $composableBuilder(
    column: $table.avisos,
    builder: (column) => ColumnOrderings(column),
  );

  $$MateriasTableOrderingComposer get materiaId {
    final $$MateriasTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableOrderingComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TareasEventosTableAnnotationComposer
    extends Composer<_$BaseDatos, $TareasEventosTable> {
  $$TareasEventosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get titulo =>
      $composableBuilder(column: $table.titulo, builder: (column) => column);

  GeneratedColumn<String> get descripcion => $composableBuilder(
    column: $table.descripcion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  GeneratedColumn<int> get hora =>
      $composableBuilder(column: $table.hora, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TipoTarea, String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EstadoTarea, String> get estado =>
      $composableBuilder(column: $table.estado, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ModoAvisos, String> get avisos =>
      $composableBuilder(column: $table.avisos, builder: (column) => column);

  $$MateriasTableAnnotationComposer get materiaId {
    final $$MateriasTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.materiaId,
      referencedTable: $db.materias,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MateriasTableAnnotationComposer(
            $db: $db,
            $table: $db.materias,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> recordatoriosRefs<T extends Object>(
    Expression<T> Function($$RecordatoriosTableAnnotationComposer a) f,
  ) {
    final $$RecordatoriosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recordatorios,
      getReferencedColumn: (t) => t.tareaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordatoriosTableAnnotationComposer(
            $db: $db,
            $table: $db.recordatorios,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TareasEventosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $TareasEventosTable,
          TareaFila,
          $$TareasEventosTableFilterComposer,
          $$TareasEventosTableOrderingComposer,
          $$TareasEventosTableAnnotationComposer,
          $$TareasEventosTableCreateCompanionBuilder,
          $$TareasEventosTableUpdateCompanionBuilder,
          (TareaFila, $$TareasEventosTableReferences),
          TareaFila,
          PrefetchHooks Function({bool materiaId, bool recordatoriosRefs})
        > {
  $$TareasEventosTableTableManager(_$BaseDatos db, $TareasEventosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TareasEventosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TareasEventosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TareasEventosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> materiaId = const Value.absent(),
                Value<String> titulo = const Value.absent(),
                Value<String> descripcion = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
                Value<int?> hora = const Value.absent(),
                Value<TipoTarea> tipo = const Value.absent(),
                Value<EstadoTarea> estado = const Value.absent(),
                Value<ModoAvisos> avisos = const Value.absent(),
              }) => TareasEventosCompanion(
                id: id,
                materiaId: materiaId,
                titulo: titulo,
                descripcion: descripcion,
                fecha: fecha,
                hora: hora,
                tipo: tipo,
                estado: estado,
                avisos: avisos,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> materiaId = const Value.absent(),
                required String titulo,
                Value<String> descripcion = const Value.absent(),
                required DateTime fecha,
                Value<int?> hora = const Value.absent(),
                required TipoTarea tipo,
                required EstadoTarea estado,
                Value<ModoAvisos> avisos = const Value.absent(),
              }) => TareasEventosCompanion.insert(
                id: id,
                materiaId: materiaId,
                titulo: titulo,
                descripcion: descripcion,
                fecha: fecha,
                hora: hora,
                tipo: tipo,
                estado: estado,
                avisos: avisos,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TareasEventosTable, TareaFila>(table),
                  $$TareasEventosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({materiaId = false, recordatoriosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recordatoriosRefs) db.recordatorios,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (materiaId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.materiaId,
                            referencedTable: $$TareasEventosTableReferences
                                ._materiaIdTable(db),
                            referencedColumn: $$TareasEventosTableReferences
                                ._materiaIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recordatoriosRefs)
                        await $_getPrefetchedDataByColumns<
                          TareaFila,
                          $TareasEventosTable,
                          RecordatorioFila,
                          $RecordatoriosTable
                        >(
                          currentTable: table,
                          referencedTable: $$TareasEventosTableReferences
                              ._recordatoriosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TareasEventosTableReferences(
                                db,
                                table,
                                p0,
                              ).recordatoriosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'tarea_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TareasEventosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $TareasEventosTable,
      TareaFila,
      $$TareasEventosTableFilterComposer,
      $$TareasEventosTableOrderingComposer,
      $$TareasEventosTableAnnotationComposer,
      $$TareasEventosTableCreateCompanionBuilder,
      $$TareasEventosTableUpdateCompanionBuilder,
      (TareaFila, $$TareasEventosTableReferences),
      TareaFila,
      PrefetchHooks Function({bool materiaId, bool recordatoriosRefs})
    >;
typedef $$RecordatoriosTableCreateCompanionBuilder =
    RecordatoriosCompanion Function({
      Value<int> id,
      Value<int?> tareaId,
      Value<int?> evaluacionId,
      required ClaseRecordatorio clase,
      required int cantidad,
      Value<int?> hora,
    });
typedef $$RecordatoriosTableUpdateCompanionBuilder =
    RecordatoriosCompanion Function({
      Value<int> id,
      Value<int?> tareaId,
      Value<int?> evaluacionId,
      Value<ClaseRecordatorio> clase,
      Value<int> cantidad,
      Value<int?> hora,
    });

final class $$RecordatoriosTableReferences
    extends BaseReferences<_$BaseDatos, $RecordatoriosTable, RecordatorioFila> {
  $$RecordatoriosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TareasEventosTable _tareaIdTable(_$BaseDatos db) => db.tareasEventos
      .createAlias('recordatorios__tarea_id__tareas_eventos__id');

  $$TareasEventosTableProcessedTableManager? get tareaId {
    final $_column = $_itemColumn<int>('tarea_id');
    if ($_column == null) return null;
    final manager = $$TareasEventosTableTableManager(
      $_db,
      $_db.tareasEventos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tareaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EvaluacionesTable _evaluacionIdTable(_$BaseDatos db) => db
      .evaluaciones
      .createAlias('recordatorios__evaluacion_id__evaluaciones__id');

  $$EvaluacionesTableProcessedTableManager? get evaluacionId {
    final $_column = $_itemColumn<int>('evaluacion_id');
    if ($_column == null) return null;
    final manager = $$EvaluacionesTableTableManager(
      $_db,
      $_db.evaluaciones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_evaluacionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecordatoriosTableFilterComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableFilterComposer({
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

  ColumnWithTypeConverterFilters<ClaseRecordatorio, ClaseRecordatorio, String>
  get clase => $composableBuilder(
    column: $table.clase,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnFilters(column),
  );

  $$TareasEventosTableFilterComposer get tareaId {
    final $$TareasEventosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasEventos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasEventosTableFilterComposer(
            $db: $db,
            $table: $db.tareasEventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvaluacionesTableFilterComposer get evaluacionId {
    final $$EvaluacionesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evaluacionId,
      referencedTable: $db.evaluaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvaluacionesTableFilterComposer(
            $db: $db,
            $table: $db.evaluaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordatoriosTableOrderingComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableOrderingComposer({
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

  ColumnOrderings<String> get clase => $composableBuilder(
    column: $table.clase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hora => $composableBuilder(
    column: $table.hora,
    builder: (column) => ColumnOrderings(column),
  );

  $$TareasEventosTableOrderingComposer get tareaId {
    final $$TareasEventosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasEventos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasEventosTableOrderingComposer(
            $db: $db,
            $table: $db.tareasEventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvaluacionesTableOrderingComposer get evaluacionId {
    final $$EvaluacionesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evaluacionId,
      referencedTable: $db.evaluaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvaluacionesTableOrderingComposer(
            $db: $db,
            $table: $db.evaluaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordatoriosTableAnnotationComposer
    extends Composer<_$BaseDatos, $RecordatoriosTable> {
  $$RecordatoriosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ClaseRecordatorio, String> get clase =>
      $composableBuilder(column: $table.clase, builder: (column) => column);

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<int> get hora =>
      $composableBuilder(column: $table.hora, builder: (column) => column);

  $$TareasEventosTableAnnotationComposer get tareaId {
    final $$TareasEventosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tareaId,
      referencedTable: $db.tareasEventos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TareasEventosTableAnnotationComposer(
            $db: $db,
            $table: $db.tareasEventos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EvaluacionesTableAnnotationComposer get evaluacionId {
    final $$EvaluacionesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.evaluacionId,
      referencedTable: $db.evaluaciones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EvaluacionesTableAnnotationComposer(
            $db: $db,
            $table: $db.evaluaciones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordatoriosTableTableManager
    extends
        RootTableManager<
          _$BaseDatos,
          $RecordatoriosTable,
          RecordatorioFila,
          $$RecordatoriosTableFilterComposer,
          $$RecordatoriosTableOrderingComposer,
          $$RecordatoriosTableAnnotationComposer,
          $$RecordatoriosTableCreateCompanionBuilder,
          $$RecordatoriosTableUpdateCompanionBuilder,
          (RecordatorioFila, $$RecordatoriosTableReferences),
          RecordatorioFila,
          PrefetchHooks Function({bool tareaId, bool evaluacionId})
        > {
  $$RecordatoriosTableTableManager(_$BaseDatos db, $RecordatoriosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordatoriosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordatoriosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordatoriosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> tareaId = const Value.absent(),
                Value<int?> evaluacionId = const Value.absent(),
                Value<ClaseRecordatorio> clase = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<int?> hora = const Value.absent(),
              }) => RecordatoriosCompanion(
                id: id,
                tareaId: tareaId,
                evaluacionId: evaluacionId,
                clase: clase,
                cantidad: cantidad,
                hora: hora,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> tareaId = const Value.absent(),
                Value<int?> evaluacionId = const Value.absent(),
                required ClaseRecordatorio clase,
                required int cantidad,
                Value<int?> hora = const Value.absent(),
              }) => RecordatoriosCompanion.insert(
                id: id,
                tareaId: tareaId,
                evaluacionId: evaluacionId,
                clase: clase,
                cantidad: cantidad,
                hora: hora,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecordatoriosTable, RecordatorioFila>(table),
                  $$RecordatoriosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tareaId = false, evaluacionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (tareaId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.tareaId,
                        referencedTable: $$RecordatoriosTableReferences
                            ._tareaIdTable(db),
                        referencedColumn: $$RecordatoriosTableReferences
                            ._tareaIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (evaluacionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.evaluacionId,
                        referencedTable: $$RecordatoriosTableReferences
                            ._evaluacionIdTable(db),
                        referencedColumn: $$RecordatoriosTableReferences
                            ._evaluacionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecordatoriosTableProcessedTableManager =
    ProcessedTableManager<
      _$BaseDatos,
      $RecordatoriosTable,
      RecordatorioFila,
      $$RecordatoriosTableFilterComposer,
      $$RecordatoriosTableOrderingComposer,
      $$RecordatoriosTableAnnotationComposer,
      $$RecordatoriosTableCreateCompanionBuilder,
      $$RecordatoriosTableUpdateCompanionBuilder,
      (RecordatorioFila, $$RecordatoriosTableReferences),
      RecordatorioFila,
      PrefetchHooks Function({bool tareaId, bool evaluacionId})
    >;

class $BaseDatosManager {
  final _$BaseDatos _db;
  $BaseDatosManager(this._db);
  $$PerfilesTableTableManager get perfiles =>
      $$PerfilesTableTableManager(_db, _db.perfiles);
  $$SemestresTableTableManager get semestres =>
      $$SemestresTableTableManager(_db, _db.semestres);
  $$PensumsTableTableManager get pensums =>
      $$PensumsTableTableManager(_db, _db.pensums);
  $$MateriasPensumTableTableManager get materiasPensum =>
      $$MateriasPensumTableTableManager(_db, _db.materiasPensum);
  $$MateriasTableTableManager get materias =>
      $$MateriasTableTableManager(_db, _db.materias);
  $$EvaluacionesTableTableManager get evaluaciones =>
      $$EvaluacionesTableTableManager(_db, _db.evaluaciones);
  $$BloquesHorarioTableTableManager get bloquesHorario =>
      $$BloquesHorarioTableTableManager(_db, _db.bloquesHorario);
  $$TareasEventosTableTableManager get tareasEventos =>
      $$TareasEventosTableTableManager(_db, _db.tareasEventos);
  $$RecordatoriosTableTableManager get recordatorios =>
      $$RecordatoriosTableTableManager(_db, _db.recordatorios);
}
