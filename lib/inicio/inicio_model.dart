import '/components/tarjeta_actividad_widget.dart';
import '/components/tarjeta_k_p_i_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'inicio_widget.dart' show InicioWidget;
import 'package:flutter/material.dart';

class InicioModel extends FlutterFlowModel<InicioWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TarjetaKPI component.
  late TarjetaKPIModel tarjetaKPIModel1;
  // Model for TarjetaKPI component.
  late TarjetaKPIModel tarjetaKPIModel2;
  // Model for TarjetaKPI component.
  late TarjetaKPIModel tarjetaKPIModel3;
  // Model for TarjetaKPI component.
  late TarjetaKPIModel tarjetaKPIModel4;
  // Models for TarjetaActividad dynamic component.
  late FlutterFlowDynamicModels<TarjetaActividadModel> tarjetaActividadModels;

  @override
  void initState(BuildContext context) {
    tarjetaKPIModel1 = createModel(context, () => TarjetaKPIModel());
    tarjetaKPIModel2 = createModel(context, () => TarjetaKPIModel());
    tarjetaKPIModel3 = createModel(context, () => TarjetaKPIModel());
    tarjetaKPIModel4 = createModel(context, () => TarjetaKPIModel());
    tarjetaActividadModels =
        FlutterFlowDynamicModels(() => TarjetaActividadModel());
  }

  @override
  void dispose() {
    tarjetaKPIModel1.dispose();
    tarjetaKPIModel2.dispose();
    tarjetaKPIModel3.dispose();
    tarjetaKPIModel4.dispose();
    tarjetaActividadModels.dispose();
  }
}
