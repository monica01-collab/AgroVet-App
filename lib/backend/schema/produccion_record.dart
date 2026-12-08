import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProduccionRecord extends FirestoreRecord {
  ProduccionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "animal" field.
  DocumentReference? _animal;
  DocumentReference? get animal => _animal;
  bool hasAnimal() => _animal != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "cantidad" field.
  double? _cantidad;
  double get cantidad => _cantidad ?? 0.0;
  bool hasCantidad() => _cantidad != null;

  // "turno" field.
  String? _turno;
  String get turno => _turno ?? '';
  bool hasTurno() => _turno != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "propietario" field.
  DocumentReference? _propietario;
  DocumentReference? get propietario => _propietario;
  bool hasPropietario() => _propietario != null;

  void _initializeFields() {
    _animal = snapshotData['animal'] as DocumentReference?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _tipo = snapshotData['tipo'] as String?;
    _cantidad = castToType<double>(snapshotData['cantidad']);
    _turno = snapshotData['turno'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _propietario = snapshotData['propietario'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('produccion');

  static Stream<ProduccionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProduccionRecord.fromSnapshot(s));

  static Future<ProduccionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProduccionRecord.fromSnapshot(s));

  static ProduccionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProduccionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProduccionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProduccionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProduccionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProduccionRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createProduccionRecordData({
  DocumentReference? animal,
  DateTime? fecha,
  String? tipo,
  double? cantidad,
  String? turno,
  String? observaciones,
  DocumentReference? propietario,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'animal': animal,
      'fecha': fecha,
      'tipo': tipo,
      'cantidad': cantidad,
      'turno': turno,
      'observaciones': observaciones,
      'propietario': propietario,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProduccionRecordDocumentEquality implements Equality<ProduccionRecord> {
  const ProduccionRecordDocumentEquality();

  @override
  bool equals(ProduccionRecord? e1, ProduccionRecord? e2) {
    return e1?.animal == e2?.animal &&
        e1?.fecha == e2?.fecha &&
        e1?.tipo == e2?.tipo &&
        e1?.cantidad == e2?.cantidad &&
        e1?.turno == e2?.turno &&
        e1?.observaciones == e2?.observaciones &&
        e1?.propietario == e2?.propietario;
  }

  @override
  int hash(ProduccionRecord? e) => const ListEquality().hash([
        e?.animal,
        e?.fecha,
        e?.tipo,
        e?.cantidad,
        e?.turno,
        e?.observaciones,
        e?.propietario
      ]);

  @override
  bool isValidKey(Object? o) => o is ProduccionRecord;
}
