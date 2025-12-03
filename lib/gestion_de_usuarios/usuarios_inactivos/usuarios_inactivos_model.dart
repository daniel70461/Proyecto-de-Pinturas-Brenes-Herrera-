import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'usuarios_inactivos_widget.dart' show UsuariosInactivosWidget;
import 'package:flutter/material.dart';

class UsuariosInactivosModel extends FlutterFlowModel<UsuariosInactivosWidget> {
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
