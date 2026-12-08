import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _animalesNuevos = prefs
              .getStringList('ff_animalesNuevos')
              ?.map((x) {
                try {
                  return AnimalStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _animalesNuevos;
    });
    _safeInit(() {
      _insumosNuevos = prefs
              .getStringList('ff_insumosNuevos')
              ?.map((x) {
                try {
                  return InsumoStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _insumosNuevos;
    });
    _safeInit(() {
      _actividadesNuevas = prefs
              .getStringList('ff_actividadesNuevas')
              ?.map((x) {
                try {
                  return ActividadStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _actividadesNuevas;
    });
    _safeInit(() {
      _registros = prefs
              .getStringList('ff_registros')
              ?.map((x) {
                try {
                  return RegistroStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _registros;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<AnimalStruct> _animalesNuevos = [];
  List<AnimalStruct> get animalesNuevos => _animalesNuevos;
  set animalesNuevos(List<AnimalStruct> value) {
    _animalesNuevos = value;
    prefs.setStringList(
        'ff_animalesNuevos', value.map((x) => x.serialize()).toList());
  }

  void addToAnimalesNuevos(AnimalStruct value) {
    animalesNuevos.add(value);
    prefs.setStringList('ff_animalesNuevos',
        _animalesNuevos.map((x) => x.serialize()).toList());
  }

  void removeFromAnimalesNuevos(AnimalStruct value) {
    animalesNuevos.remove(value);
    prefs.setStringList('ff_animalesNuevos',
        _animalesNuevos.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromAnimalesNuevos(int index) {
    animalesNuevos.removeAt(index);
    prefs.setStringList('ff_animalesNuevos',
        _animalesNuevos.map((x) => x.serialize()).toList());
  }

  void updateAnimalesNuevosAtIndex(
    int index,
    AnimalStruct Function(AnimalStruct) updateFn,
  ) {
    animalesNuevos[index] = updateFn(_animalesNuevos[index]);
    prefs.setStringList('ff_animalesNuevos',
        _animalesNuevos.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInAnimalesNuevos(int index, AnimalStruct value) {
    animalesNuevos.insert(index, value);
    prefs.setStringList('ff_animalesNuevos',
        _animalesNuevos.map((x) => x.serialize()).toList());
  }

  List<InsumoStruct> _insumosNuevos = [
    InsumoStruct.fromSerializableMap(jsonDecode(
        '{\"nombre\":\"Concentrado lechero\",\"categoria\":\"Alimento\",\"existencias\":\"320\",\"unidad\":\"kg\",\"minimo\":\"80\",\"maximo\":\"400\"}')),
    InsumoStruct.fromSerializableMap(jsonDecode(
        '{\"nombre\":\"Sal mineral\",\"categoria\":\"Sal mineral\",\"existencias\":\"45\",\"unidad\":\"kg\",\"minimo\":\"60\",\"maximo\":\"240\"}')),
    InsumoStruct.fromSerializableMap(jsonDecode(
        '{\"nombre\":\"Melaza\",\"categoria\":\"Alimento\",\"existencias\":\"150\",\"unidad\":\"L\",\"minimo\":\"50\",\"maximo\":\"280\"}')),
    InsumoStruct.fromSerializableMap(jsonDecode(
        '{\"nombre\":\"Alambre de púas\",\"categoria\":\"Herramientas\",\"existencias\":\"2\",\"unidad\":\"rollos\",\"minimo\":\"3\",\"maximo\":\"14\"}'))
  ];
  List<InsumoStruct> get insumosNuevos => _insumosNuevos;
  set insumosNuevos(List<InsumoStruct> value) {
    _insumosNuevos = value;
    prefs.setStringList(
        'ff_insumosNuevos', value.map((x) => x.serialize()).toList());
  }

  void addToInsumosNuevos(InsumoStruct value) {
    insumosNuevos.add(value);
    prefs.setStringList(
        'ff_insumosNuevos', _insumosNuevos.map((x) => x.serialize()).toList());
  }

  void removeFromInsumosNuevos(InsumoStruct value) {
    insumosNuevos.remove(value);
    prefs.setStringList(
        'ff_insumosNuevos', _insumosNuevos.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromInsumosNuevos(int index) {
    insumosNuevos.removeAt(index);
    prefs.setStringList(
        'ff_insumosNuevos', _insumosNuevos.map((x) => x.serialize()).toList());
  }

  void updateInsumosNuevosAtIndex(
    int index,
    InsumoStruct Function(InsumoStruct) updateFn,
  ) {
    insumosNuevos[index] = updateFn(_insumosNuevos[index]);
    prefs.setStringList(
        'ff_insumosNuevos', _insumosNuevos.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInInsumosNuevos(int index, InsumoStruct value) {
    insumosNuevos.insert(index, value);
    prefs.setStringList(
        'ff_insumosNuevos', _insumosNuevos.map((x) => x.serialize()).toList());
  }

  List<ActividadStruct> _actividadesNuevas = [
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Rotación de potreros\",\"lote\":\"Lote B\",\"fecha\":\"06/12/2026\",\"hora\":\"07:00\",\"estado\":\"Pendiente\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Pesaje del hato\",\"lote\":\"Lote A\",\"fecha\":\"08/12/2026\",\"hora\":\"07:00\",\"estado\":\"Pendiente\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Mantenimiento de cercas\",\"lote\":\"Potrero 3\",\"fecha\":\"09/12/2026\",\"hora\":\"07:00\",\"estado\":\"Pendiente\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Compra de concentrado\",\"lote\":\"Bodega\",\"fecha\":\"10/12/2026\",\"hora\":\"07:00\",\"estado\":\"En proceso\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Limpieza de comederos\",\"lote\":\"Lote A\",\"fecha\":\"11/12/2026\",\"hora\":\"07:00\",\"estado\":\"Pendiente\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Vacunación\",\"lote\":\"Lote C\",\"fecha\":\"12/12/2026\",\"hora\":\"07:00\",\"estado\":\"Pendiente\"}')),
    ActividadStruct.fromSerializableMap(jsonDecode(
        '{\"tipo\":\"Siembra de pasto\",\"lote\":\"Potrero 2\",\"fecha\":\"13/12/2026\",\"hora\":\"07:00\",\"estado\":\"En proceso\"}'))
  ];
  List<ActividadStruct> get actividadesNuevas => _actividadesNuevas;
  set actividadesNuevas(List<ActividadStruct> value) {
    _actividadesNuevas = value;
    prefs.setStringList(
        'ff_actividadesNuevas', value.map((x) => x.serialize()).toList());
  }

  void addToActividadesNuevas(ActividadStruct value) {
    actividadesNuevas.add(value);
    prefs.setStringList('ff_actividadesNuevas',
        _actividadesNuevas.map((x) => x.serialize()).toList());
  }

  void removeFromActividadesNuevas(ActividadStruct value) {
    actividadesNuevas.remove(value);
    prefs.setStringList('ff_actividadesNuevas',
        _actividadesNuevas.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromActividadesNuevas(int index) {
    actividadesNuevas.removeAt(index);
    prefs.setStringList('ff_actividadesNuevas',
        _actividadesNuevas.map((x) => x.serialize()).toList());
  }

  void updateActividadesNuevasAtIndex(
    int index,
    ActividadStruct Function(ActividadStruct) updateFn,
  ) {
    actividadesNuevas[index] = updateFn(_actividadesNuevas[index]);
    prefs.setStringList('ff_actividadesNuevas',
        _actividadesNuevas.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInActividadesNuevas(int index, ActividadStruct value) {
    actividadesNuevas.insert(index, value);
    prefs.setStringList('ff_actividadesNuevas',
        _actividadesNuevas.map((x) => x.serialize()).toList());
  }

  List<RegistroStruct> _registros = [];
  List<RegistroStruct> get registros => _registros;
  set registros(List<RegistroStruct> value) {
    _registros = value;
    prefs.setStringList(
        'ff_registros', value.map((x) => x.serialize()).toList());
  }

  void addToRegistros(RegistroStruct value) {
    registros.add(value);
    prefs.setStringList(
        'ff_registros', _registros.map((x) => x.serialize()).toList());
  }

  void removeFromRegistros(RegistroStruct value) {
    registros.remove(value);
    prefs.setStringList(
        'ff_registros', _registros.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromRegistros(int index) {
    registros.removeAt(index);
    prefs.setStringList(
        'ff_registros', _registros.map((x) => x.serialize()).toList());
  }

  void updateRegistrosAtIndex(
    int index,
    RegistroStruct Function(RegistroStruct) updateFn,
  ) {
    registros[index] = updateFn(_registros[index]);
    prefs.setStringList(
        'ff_registros', _registros.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInRegistros(int index, RegistroStruct value) {
    registros.insert(index, value);
    prefs.setStringList(
        'ff_registros', _registros.map((x) => x.serialize()).toList());
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
