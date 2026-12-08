import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ActividadesRecord extends FirestoreRecord {
  ActividadesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "lote" field.
  String? _lote;
  String get lote => _lote ?? '';
  bool hasLote() => _lote != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "propietario" field.
  DocumentReference? _propietario;
  DocumentReference? get propietario => _propietario;
  bool hasPropietario() => _propietario != null;

  void _initializeFields() {
    _tipo = snapshotData['tipo'] as String?;
    _lote = snapshotData['lote'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _hora = snapshotData['hora'] as String?;
    _estado = snapshotData['estado'] as String?;
    _propietario = snapshotData['propietario'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('actividades');

  static Stream<ActividadesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ActividadesRecord.fromSnapshot(s));

  static Future<ActividadesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ActividadesRecord.fromSnapshot(s));

  static ActividadesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ActividadesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ActividadesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ActividadesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ActividadesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ActividadesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createActividadesRecordData({
  String? tipo,
  String? lote,
  DateTime? fecha,
  String? hora,
  String? estado,
  DocumentReference? propietario,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tipo': tipo,
      'lote': lote,
      'fecha': fecha,
      'hora': hora,
      'estado': estado,
      'propietario': propietario,
    }.withoutNulls,
  );

  return firestoreData;
}

class ActividadesRecordDocumentEquality implements Equality<ActividadesRecord> {
  const ActividadesRecordDocumentEquality();

  @override
  bool equals(ActividadesRecord? e1, ActividadesRecord? e2) {
    return e1?.tipo == e2?.tipo &&
        e1?.lote == e2?.lote &&
        e1?.fecha == e2?.fecha &&
        e1?.hora == e2?.hora &&
        e1?.estado == e2?.estado &&
        e1?.propietario == e2?.propietario;
  }

  @override
  int hash(ActividadesRecord? e) => const ListEquality()
      .hash([e?.tipo, e?.lote, e?.fecha, e?.hora, e?.estado, e?.propietario]);

  @override
  bool isValidKey(Object? o) => o is ActividadesRecord;
}
