import '/components/tarjeta_animal_widget.dart';
import '/components/tarjeta_insumo_widget.dart';
import '/components/tarjeta_k_p_i_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detalle_animal_widget.dart' show DetalleAnimalWidget;
import 'package:flutter/material.dart';

class DetalleAnimalModel extends FlutterFlowModel<DetalleAnimalWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TarjetaAnimal component.
  late TarjetaAnimalModel tarjetaAnimalModel;
  // Model for TarjetaKPI component.
  late TarjetaKPIModel tarjetaKPIModel;
  // Models for TarjetaInsumo dynamic component.
  late FlutterFlowDynamicModels<TarjetaInsumoModel> tarjetaInsumoModels;

  @override
  void initState(BuildContext context) {
    tarjetaAnimalModel = createModel(context, () => TarjetaAnimalModel());
    tarjetaKPIModel = createModel(context, () => TarjetaKPIModel());
    tarjetaInsumoModels = FlutterFlowDynamicModels(() => TarjetaInsumoModel());
  }

  @override
  void dispose() {
    tarjetaAnimalModel.dispose();
    tarjetaKPIModel.dispose();
    tarjetaInsumoModels.dispose();
  }
}
