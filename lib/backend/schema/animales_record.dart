import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AnimalesRecord extends FirestoreRecord {
  AnimalesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "arete" field.
  String? _arete;
  String get arete => _arete ?? '';
  bool hasArete() => _arete != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "raza" field.
  String? _raza;
  String get raza => _raza ?? '';
  bool hasRaza() => _raza != null;

  // "sexo" field.
  String? _sexo;
  String get sexo => _sexo ?? '';
  bool hasSexo() => _sexo != null;

  // "fechaNacimiento" field.
  DateTime? _fechaNacimiento;
  DateTime? get fechaNacimiento => _fechaNacimiento;
  bool hasFechaNacimiento() => _fechaNacimiento != null;

  // "lote" field.
  String? _lote;
  String get lote => _lote ?? '';
  bool hasLote() => _lote != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "foto" field.
  String? _foto;
  String get foto => _foto ?? '';
  bool hasFoto() => _foto != null;

  // "propietario" field.
  DocumentReference? _propietario;
  DocumentReference? get propietario => _propietario;
  bool hasPropietario() => _propietario != null;

  void _initializeFields() {
    _arete = snapshotData['arete'] as String?;
    _nombre = snapshotData['nombre'] as String?;
    _raza = snapshotData['raza'] as String?;
    _sexo = snapshotData['sexo'] as String?;
    _fechaNacimiento = snapshotData['fechaNacimiento'] as DateTime?;
    _lote = snapshotData['lote'] as String?;
    _estado = snapshotData['estado'] as String?;
    _foto = snapshotData['foto'] as String?;
    _propietario = snapshotData['propietario'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('animales');

  static Stream<AnimalesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AnimalesRecord.fromSnapshot(s));

  static Future<AnimalesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AnimalesRecord.fromSnapshot(s));

  static AnimalesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AnimalesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AnimalesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AnimalesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AnimalesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AnimalesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createAnimalesRecordData({
  String? arete,
  String? nombre,
  String? raza,
  String? sexo,
  DateTime? fechaNacimiento,
  String? lote,
  String? estado,
  String? foto,
  DocumentReference? propietario,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'arete': arete,
      'nombre': nombre,
      'raza': raza,
      'sexo': sexo,
      'fechaNacimiento': fechaNacimiento,
      'lote': lote,
      'estado': estado,
      'foto': foto,
      'propietario': propietario,
    }.withoutNulls,
  );

  return firestoreData;
}

class AnimalesRecordDocumentEquality implements Equality<AnimalesRecord> {
  const AnimalesRecordDocumentEquality();

  @override
  bool equals(AnimalesRecord? e1, AnimalesRecord? e2) {
    return e1?.arete == e2?.arete &&
        e1?.nombre == e2?.nombre &&
        e1?.raza == e2?.raza &&
        e1?.sexo == e2?.sexo &&
        e1?.fechaNacimiento == e2?.fechaNacimiento &&
        e1?.lote == e2?.lote &&
        e1?.estado == e2?.estado &&
        e1?.foto == e2?.foto &&
        e1?.propietario == e2?.propietario;
  }

  @override
  int hash(AnimalesRecord? e) => const ListEquality().hash([
        e?.arete,
        e?.nombre,
        e?.raza,
        e?.sexo,
        e?.fechaNacimiento,
        e?.lote,
        e?.estado,
        e?.foto,
        e?.propietario
      ]);

  @override
  bool isValidKey(Object? o) => o is AnimalesRecord;
}
