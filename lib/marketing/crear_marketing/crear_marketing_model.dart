import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'crear_marketing_widget.dart' show CrearMarketingWidget;
import 'package:flutter/material.dart';

class CrearMarketingModel extends FlutterFlowModel<CrearMarketingWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for productName widget.
  FocusNode? productNameFocusNode;
  TextEditingController? productNameTextController;
  String? Function(BuildContext, String?)? productNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    productNameFocusNode?.dispose();
    productNameTextController?.dispose();
  }
}
