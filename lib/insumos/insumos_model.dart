import '/components/tarjeta_insumo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'insumos_widget.dart' show InsumosWidget;
import 'package:flutter/material.dart';

class InsumosModel extends FlutterFlowModel<InsumosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Models for TarjetaInsumo dynamic component.
  late FlutterFlowDynamicModels<TarjetaInsumoModel> tarjetaInsumoModels;

  @override
  void initState(BuildContext context) {
    tarjetaInsumoModels = FlutterFlowDynamicModels(() => TarjetaInsumoModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    tarjetaInsumoModels.dispose();
  }
}
