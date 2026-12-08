import '/components/tarjeta_animal_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'animales_widget.dart' show AnimalesWidget;
import 'package:flutter/material.dart';

class AnimalesModel extends FlutterFlowModel<AnimalesWidget> {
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
  // Models for TarjetaAnimal dynamic component.
  late FlutterFlowDynamicModels<TarjetaAnimalModel> tarjetaAnimalModels;

  @override
  void initState(BuildContext context) {
    tarjetaAnimalModels = FlutterFlowDynamicModels(() => TarjetaAnimalModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    tarjetaAnimalModels.dispose();
  }
}
