// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class AnimalStruct extends FFFirebaseStruct {
  AnimalStruct({
    String? arete,
    String? nombre,
    String? raza,
    String? sexo,
    String? lote,
    String? nacimiento,
    String? estado,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _arete = arete,
        _nombre = nombre,
        _raza = raza,
        _sexo = sexo,
        _lote = lote,
        _nacimiento = nacimiento,
        _estado = estado,
        super(firestoreUtilData);

  // "arete" field.
  String? _arete;
  String get arete => _arete ?? '';
  set arete(String? val) => _arete = val;

  bool hasArete() => _arete != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "raza" field.
  String? _raza;
  String get raza => _raza ?? '';
  set raza(String? val) => _raza = val;

  bool hasRaza() => _raza != null;

  // "sexo" field.
  String? _sexo;
  String get sexo => _sexo ?? '';
  set sexo(String? val) => _sexo = val;

  bool hasSexo() => _sexo != null;

  // "lote" field.
  String? _lote;
  String get lote => _lote ?? '';
  set lote(String? val) => _lote = val;

  bool hasLote() => _lote != null;

  // "nacimiento" field.
  String? _nacimiento;
  String get nacimiento => _nacimiento ?? '';
  set nacimiento(String? val) => _nacimiento = val;

  bool hasNacimiento() => _nacimiento != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  set estado(String? val) => _estado = val;

  bool hasEstado() => _estado != null;

  static AnimalStruct fromMap(Map<String, dynamic> data) => AnimalStruct(
        arete: data['arete'] as String?,
        nombre: data['nombre'] as String?,
        raza: data['raza'] as String?,
        sexo: data['sexo'] as String?,
        lote: data['lote'] as String?,
        nacimiento: data['nacimiento'] as String?,
        estado: data['estado'] as String?,
      );

  static AnimalStruct? maybeFromMap(dynamic data) =>
      data is Map ? AnimalStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'arete': _arete,
        'nombre': _nombre,
        'raza': _raza,
        'sexo': _sexo,
        'lote': _lote,
        'nacimiento': _nacimiento,
        'estado': _estado,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'arete': serializeParam(
          _arete,
          ParamType.String,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'raza': serializeParam(
          _raza,
          ParamType.String,
        ),
        'sexo': serializeParam(
          _sexo,
          ParamType.String,
        ),
        'lote': serializeParam(
          _lote,
          ParamType.String,
        ),
        'nacimiento': serializeParam(
          _nacimiento,
          ParamType.String,
        ),
        'estado': serializeParam(
          _estado,
          ParamType.String,
        ),
      }.withoutNulls;

  static AnimalStruct fromSerializableMap(Map<String, dynamic> data) =>
      AnimalStruct(
        arete: deserializeParam(
          data['arete'],
          ParamType.String,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        raza: deserializeParam(
          data['raza'],
          ParamType.String,
          false,
        ),
        sexo: deserializeParam(
          data['sexo'],
          ParamType.String,
          false,
        ),
        lote: deserializeParam(
          data['lote'],
          ParamType.String,
          false,
        ),
        nacimiento: deserializeParam(
          data['nacimiento'],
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
  String toString() => 'AnimalStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AnimalStruct &&
        arete == other.arete &&
        nombre == other.nombre &&
        raza == other.raza &&
        sexo == other.sexo &&
        lote == other.lote &&
        nacimiento == other.nacimiento &&
        estado == other.estado;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([arete, nombre, raza, sexo, lote, nacimiento, estado]);
}

AnimalStruct createAnimalStruct({
  String? arete,
  String? nombre,
  String? raza,
  String? sexo,
  String? lote,
  String? nacimiento,
  String? estado,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AnimalStruct(
      arete: arete,
      nombre: nombre,
      raza: raza,
      sexo: sexo,
      lote: lote,
      nacimiento: nacimiento,
      estado: estado,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AnimalStruct? updateAnimalStruct(
  AnimalStruct? animal, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    animal
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAnimalStructData(
  Map<String, dynamic> firestoreData,
  AnimalStruct? animal,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (animal == null) {
    return;
  }
  if (animal.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && animal.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final animalData = getAnimalFirestoreData(animal, forFieldValue);
  final nestedData = animalData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = animal.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAnimalFirestoreData(
  AnimalStruct? animal, [
  bool forFieldValue = false,
]) {
  if (animal == null) {
    return {};
  }
  final firestoreData = mapToFirestore(animal.toMap());

  // Add any Firestore field values
  mapToFirestore(animal.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAnimalListFirestoreData(
  List<AnimalStruct>? animals,
) =>
    animals?.map((e) => getAnimalFirestoreData(e, true)).toList() ?? [];
