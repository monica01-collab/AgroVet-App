import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'nueva_actividad_widget.dart' show NuevaActividadWidget;
import 'package:flutter/material.dart';

class NuevaActividadModel extends FlutterFlowModel<NuevaActividadWidget> {
  ///  Local state fields for this page.

  DateTime? fechaAct;

  DateTime? horaAct;

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  // State field(s) for DropDown widget.
  String? dropDownValue2;
  FormFieldController<String>? dropDownValueController2;
  DateTime? datePicked1;
  DateTime? datePicked2;
  DateTime? datePicked3;
  DateTime? datePicked4;
  // Stores action output result for [Backend Call - API (PronosticoSanCarlos)] action in Button widget.
  ApiCallResponse? clima;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
