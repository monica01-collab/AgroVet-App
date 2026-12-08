import '/components/tarjeta_actividad_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'actividades_widget.dart' show ActividadesWidget;
import 'package:flutter/material.dart';

class ActividadesModel extends FlutterFlowModel<ActividadesWidget> {
  ///  Local state fields for this page.

  String estadoFiltro = 'Pendiente';

  ///  State fields for stateful widgets in this page.

  // Models for TarjetaActividad dynamic component.
  late FlutterFlowDynamicModels<TarjetaActividadModel> tarjetaActividadModels;

  @override
  void initState(BuildContext context) {
    tarjetaActividadModels =
        FlutterFlowDynamicModels(() => TarjetaActividadModel());
  }

  @override
  void dispose() {
    tarjetaActividadModels.dispose();
  }
}
