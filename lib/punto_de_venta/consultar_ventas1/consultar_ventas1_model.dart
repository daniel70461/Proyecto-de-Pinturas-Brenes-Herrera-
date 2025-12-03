import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'consultar_ventas1_widget.dart' show ConsultarVentas1Widget;
import 'package:flutter/material.dart';

class ConsultarVentas1Model extends FlutterFlowModel<ConsultarVentas1Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
