// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ActividadStruct extends FFFirebaseStruct {
  ActividadStruct({
    String? tipo,
    String? lote,
    String? fecha,
    String? hora,
    String? estado,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _tipo = tipo,
        _lote = lote,
        _fecha = fecha,
        _hora = hora,
        _estado = estado,
        super(firestoreUtilData);

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  set tipo(String? val) => _tipo = val;

  bool hasTipo() => _tipo != null;

  // "lote" field.
  String? _lote;
  String get lote => _lote ?? '';
  set lote(String? val) => _lote = val;

  bool hasLote() => _lote != null;

  // "fecha" field.
  String? _fecha;
  String get fecha => _fecha ?? '';
  set fecha(String? val) => _fecha = val;

  bool hasFecha() => _fecha != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  set hora(String? val) => _hora = val;

  bool hasHora() => _hora != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  set estado(String? val) => _estado = val;

  bool hasEstado() => _estado != null;

  static ActividadStruct fromMap(Map<String, dynamic> data) => ActividadStruct(
        tipo: data['tipo'] as String?,
        lote: data['lote'] as String?,
        fecha: data['fecha'] as String?,
        hora: data['hora'] as String?,
        estado: data['estado'] as String?,
      );

  static ActividadStruct? maybeFromMap(dynamic data) => data is Map
      ? ActividadStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'tipo': _tipo,
        'lote': _lote,
        'fecha': _fecha,
        'hora': _hora,
        'estado': _estado,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'tipo': serializeParam(
          _tipo,
          ParamType.String,
        ),
        'lote': serializeParam(
          _lote,
          ParamType.String,
        ),
        'fecha': serializeParam(
          _fecha,
          ParamType.String,
        ),
        'hora': serializeParam(
          _hora,
          ParamType.String,
        ),
        'estado': serializeParam(
          _estado,
          ParamType.String,
        ),
      }.withoutNulls;

  static ActividadStruct fromSerializableMap(Map<String, dynamic> data) =>
      ActividadStruct(
        tipo: deserializeParam(
          data['tipo'],
          ParamType.String,
          false,
        ),
        lote: deserializeParam(
          data['lote'],
          ParamType.String,
          false,
        ),
        fecha: deserializeParam(
          data['fecha'],
          ParamType.String,
          false,
        ),
        hora: deserializeParam(
          data['hora'],
          ParamType.String,
          false,
        ),
        estado: deserializeParam(
          data['estado'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ActividadStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ActividadStruct &&
        tipo == other.tipo &&
        lote == other.lote &&
        fecha == other.fecha &&
        hora == other.hora &&
        estado == other.estado;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([tipo, lote, fecha, hora, estado]);
}

ActividadStruct createActividadStruct({
  String? tipo,
  String? lote,
  String? fecha,
  String? hora,
  String? estado,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ActividadStruct(
      tipo: tipo,
      lote: lote,
      fecha: fecha,
      hora: hora,
      estado: estado,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ActividadStruct? updateActividadStruct(
  ActividadStruct? actividad, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    actividad
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addActividadStructData(
  Map<String, dynamic> firestoreData,
  ActividadStruct? actividad,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (actividad == null) {
    return;
  }
  if (actividad.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && actividad.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final actividadData = getActividadFirestoreData(actividad, forFieldValue);
  final nestedData = actividadData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = actividad.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getActividadFirestoreData(
  ActividadStruct? actividad, [
  bool forFieldValue = false,
]) {
  if (actividad == null) {
    return {};
  }
  final firestoreData = mapToFirestore(actividad.toMap());

  // Add any Firestore field values
  mapToFirestore(actividad.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getActividadListFirestoreData(
  List<ActividadStruct>? actividads,
) =>
    actividads?.map((e) => getActividadFirestoreData(e, true)).toList() ?? [];
