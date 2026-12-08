// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class InsumoStruct extends FFFirebaseStruct {
  InsumoStruct({
    String? nombre,
    String? categoria,
    double? existencias,
    String? unidad,
    double? minimo,
    double? maximo,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _nombre = nombre,
        _categoria = categoria,
        _existencias = existencias,
        _unidad = unidad,
        _minimo = minimo,
        _maximo = maximo,
        super(firestoreUtilData);

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  set categoria(String? val) => _categoria = val;

  bool hasCategoria() => _categoria != null;

  // "existencias" field.
  double? _existencias;
  double get existencias => _existencias ?? 0.0;
  set existencias(double? val) => _existencias = val;

  void incrementExistencias(double amount) =>
      existencias = existencias + amount;

  bool hasExistencias() => _existencias != null;

  // "unidad" field.
  String? _unidad;
  String get unidad => _unidad ?? '';
  set unidad(String? val) => _unidad = val;

  bool hasUnidad() => _unidad != null;

  // "minimo" field.
  double? _minimo;
  double get minimo => _minimo ?? 0.0;
  set minimo(double? val) => _minimo = val;

  void incrementMinimo(double amount) => minimo = minimo + amount;

  bool hasMinimo() => _minimo != null;

  // "maximo" field.
  double? _maximo;
  double get maximo => _maximo ?? 0.0;
  set maximo(double? val) => _maximo = val;

  void incrementMaximo(double amount) => maximo = maximo + amount;

  bool hasMaximo() => _maximo != null;

  static InsumoStruct fromMap(Map<String, dynamic> data) => InsumoStruct(
        nombre: data['nombre'] as String?,
        categoria: data['categoria'] as String?,
        existencias: castToType<double>(data['existencias']),
        unidad: data['unidad'] as String?,
        minimo: castToType<double>(data['minimo']),
        maximo: castToType<double>(data['maximo']),
      );

  static InsumoStruct? maybeFromMap(dynamic data) =>
      data is Map ? InsumoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nombre': _nombre,
        'categoria': _categoria,
        'existencias': _existencias,
        'unidad': _unidad,
        'minimo': _minimo,
        'maximo': _maximo,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'categoria': serializeParam(
          _categoria,
          ParamType.String,
        ),
        'existencias': serializeParam(
          _existencias,
          ParamType.double,
        ),
        'unidad': serializeParam(
          _unidad,
          ParamType.String,
        ),
        'minimo': serializeParam(
          _minimo,
          ParamType.double,
        ),
        'maximo': serializeParam(
          _maximo,
          ParamType.double,
        ),
      }.withoutNulls;

  static InsumoStruct fromSerializableMap(Map<String, dynamic> data) =>
      InsumoStruct(
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        categoria: deserializeParam(
          data['categoria'],
          ParamType.String,
          false,
        ),
        existencias: deserializeParam(
          data['existencias'],
          ParamType.double,
          false,
        ),
        unidad: deserializeParam(
          data['unidad'],
          ParamType.String,
          false,
        ),
        minimo: deserializeParam(
          data['minimo'],
          ParamType.double,
          false,
        ),
        maximo: deserializeParam(
          data['maximo'],
          ParamType.double,
          false,
        ),
      );

  @override
  String toString() => 'InsumoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InsumoStruct &&
        nombre == other.nombre &&
        categoria == other.categoria &&
        existencias == other.existencias &&
        unidad == other.unidad &&
        minimo == other.minimo &&
        maximo == other.maximo;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([nombre, categoria, existencias, unidad, minimo, maximo]);
}

InsumoStruct createInsumoStruct({
  String? nombre,
  String? categoria,
  double? existencias,
  String? unidad,
  double? minimo,
  double? maximo,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InsumoStruct(
      nombre: nombre,
      categoria: categoria,
      existencias: existencias,
      unidad: unidad,
      minimo: minimo,
      maximo: maximo,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InsumoStruct? updateInsumoStruct(
  InsumoStruct? insumo, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    insumo
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInsumoStructData(
  Map<String, dynamic> firestoreData,
  InsumoStruct? insumo,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (insumo == null) {
    return;
  }
  if (insumo.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && insumo.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final insumoData = getInsumoFirestoreData(insumo, forFieldValue);
  final nestedData = insumoData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = insumo.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInsumoFirestoreData(
  InsumoStruct? insumo, [
  bool forFieldValue = false,
]) {
  if (insumo == null) {
    return {};
  }
  final firestoreData = mapToFirestore(insumo.toMap());

  // Add any Firestore field values
  mapToFirestore(insumo.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInsumoListFirestoreData(
  List<InsumoStruct>? insumos,
) =>
    insumos?.map((e) => getInsumoFirestoreData(e, true)).toList() ?? [];
