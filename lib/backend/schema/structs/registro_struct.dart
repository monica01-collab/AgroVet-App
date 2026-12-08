// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class RegistroStruct extends FFFirebaseStruct {
  RegistroStruct({
    String? arete,
    String? fecha,
    String? tipo,
    String? cantidad,
    String? turno,
    String? observaciones,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _arete = arete,
        _fecha = fecha,
        _tipo = tipo,
        _cantidad = cantidad,
        _turno = turno,
        _observaciones = observaciones,
        super(firestoreUtilData);

  // "arete" field.
  String? _arete;
  String get arete => _arete ?? '';
  set arete(String? val) => _arete = val;

  bool hasArete() => _arete != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  set fecha(String? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "cantidad" field.
  String? _cantidad;
  String get cantidad => _cantidad ?? '';
  set cantidad(String? val) => _cantidad = val;

  bool hasCantidad() => _cantidad != null;

  // "turno" field.
  String? _turno;
  String get turno => _turno ?? '';
  set turno(String? val) => _turno = val;

  bool hasTurno() => _turno != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  set observaciones(String? val) => _observaciones = val;

  bool hasObservaciones() => _observaciones != null;

  static RegistroStruct fromMap(Map<String, dynamic> data) => RegistroStruct(
        arete: data['arete'] as String?,
        fecha: data['fecha'] as String?,
        tipo: data['tipo'] as String?,
        cantidad: data['cantidad'] as String?,
        turno: data['turno'] as String?,
        observaciones: data['observaciones'] as String?,
      );

  static RegistroStruct? maybeFromMap(dynamic data) =>
      data is Map ? RegistroStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'arete': _arete,
        'fecha': _fecha,
        'tipo': _tipo,
        'cantidad': _cantidad,
        'turno': _turno,
        'observaciones': _observaciones,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'arete': serializeParam(
          _arete,
          ParamType.String,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.String,
        ),
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'cantidad': serializeParam(
          _cantidad,
          ParamType.String,
        ),
        'turno': serializeParam(
          _turno,
          ParamType.String,
        ),
        'observaciones': serializeParam(
          _observaciones,
          ParamType.String,
        ),
      }.withoutNulls;

  static RegistroStruct fromSerializableMap(Map<String, dynamic> data) =>
      RegistroStruct(
        arete: deserializeParam(
          data['arete'],
          ParamType.String,
          false,
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.String,
          false,
        ),
        tipo: deserializeParam(
          data['tipo'],
          ParamType.String,
          false,
        ),
        cantidad: deserializeParam(
          data['cantidad'],
          ParamType.String,
          false,
        ),
        turno: deserializeParam(
          data['turno'],
          ParamType.String,
          false,
        ),
        observaciones: deserializeParam(
          data['observaciones'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RegistroStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RegistroStruct &&
        arete == other.arete &&
        fecha == other.fecha &&
        tipo == other.tipo &&
        cantidad == other.cantidad &&
        turno == other.turno &&
        observaciones == other.observaciones;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([arete, fecha, tipo, cantidad, turno, observaciones]);
}

RegistroStruct createRegistroStruct({
  String? arete,
  String? fecha,
  String? tipo,
  String? cantidad,
  String? turno,
  String? observaciones,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RegistroStruct(
      arete: arete,
      fecha: fecha,
      tipo: tipo,
      cantidad: cantidad,
      turno: turno,
      observaciones: observaciones,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RegistroStruct? updateRegistroStruct(
  RegistroStruct? registro, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    registro
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRegistroStructData(
  Map<String, dynamic> firestoreData,
  RegistroStruct? registro,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (registro == null) {
    return;
  }
  if (registro.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && registro.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final registroData = getRegistroFirestoreData(registro, forFieldValue);
  final nestedData = registroData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = registro.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRegistroFirestoreData(
  RegistroStruct? registro, [
  bool forFieldValue = false,
]) {
  if (registro == null) {
    return {};
  }
  final firestoreData = mapToFirestore(registro.toMap());

  // Add any Firestore field values
  mapToFirestore(registro.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRegistroListFirestoreData(
  List<RegistroStruct>? registros,
) =>
    registros?.map((e) => getRegistroFirestoreData(e, true)).toList() ?? [];
