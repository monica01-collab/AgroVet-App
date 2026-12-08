import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InsumosRecord extends FirestoreRecord {
  InsumosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "existencias" field.
  double? _existencias;
  double get existencias => _existencias ?? 0.0;
  bool hasExistencias() => _existencias != null;

  // "unidad" field.
  String? _unidad;
  String get unidad => _unidad ?? '';
  bool hasUnidad() => _unidad != null;

  // "nivel" field.
  double? _nivel;
  double get nivel => _nivel ?? 0.0;
  bool hasNivel() => _nivel != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "propietario" field.
  DocumentReference? _propietario;
  DocumentReference? get propietario => _propietario;
  bool hasPropietario() => _propietario != null;

  // "minimo" field.
  double? _minimo;
  double get minimo => _minimo ?? 0.0;
  bool hasMinimo() => _minimo != null;

  // "maximo" field.
  double? _maximo;
  double get maximo => _maximo ?? 0.0;
  bool hasMaximo() => _maximo != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _existencias = castToType<double>(snapshotData['existencias']);
    _unidad = snapshotData['unidad'] as String?;
    _nivel = castToType<double>(snapshotData['nivel']);
    _estado = snapshotData['estado'] as String?;
    _propietario = snapshotData['propietario'] as DocumentReference?;
    _minimo = castToType<double>(snapshotData['minimo']);
    _maximo = castToType<double>(snapshotData['maximo']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('insumos');

  static Stream<InsumosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InsumosRecord.fromSnapshot(s));

  static Future<InsumosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InsumosRecord.fromSnapshot(s));

  static InsumosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InsumosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InsumosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InsumosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InsumosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InsumosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createInsumosRecordData({
  String? nombre,
  String? categoria,
  double? existencias,
  String? unidad,
  double? nivel,
  String? estado,
  DocumentReference? propietario,
  double? minimo,
  double? maximo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'categoria': categoria,
      'existencias': existencias,
      'unidad': unidad,
      'nivel': nivel,
      'estado': estado,
      'propietario': propietario,
      'minimo': minimo,
      'maximo': maximo,
    }.withoutNulls,
  );

  return firestoreData;
}

class InsumosRecordDocumentEquality implements Equality<InsumosRecord> {
  const InsumosRecordDocumentEquality();

  @override
  bool equals(InsumosRecord? e1, InsumosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.categoria == e2?.categoria &&
        e1?.existencias == e2?.existencias &&
        e1?.unidad == e2?.unidad &&
        e1?.nivel == e2?.nivel &&
        e1?.estado == e2?.estado &&
        e1?.propietario == e2?.propietario &&
        e1?.minimo == e2?.minimo &&
        e1?.maximo == e2?.maximo;
  }

  @override
  int hash(InsumosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.categoria,
        e?.existencias,
        e?.unidad,
        e?.nivel,
        e?.estado,
        e?.propietario,
        e?.minimo,
        e?.maximo
      ]);

  @override
  bool isValidKey(Object? o) => o is InsumosRecord;
}
