import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'registrar_producto_widget.dart' show RegistrarProductoWidget;
import 'package:flutter/material.dart';

class RegistrarProductoModel extends FlutterFlowModel<RegistrarProductoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Nombreproducto widget.
  FocusNode? nombreproductoFocusNode;
  TextEditingController? nombreproductoTextController;
  String? Function(BuildContext, String?)?
      nombreproductoTextControllerValidator;
  // State field(s) for Codigoproducti widget.
  FocusNode? codigoproductiFocusNode;
  TextEditingController? codigoproductiTextController;
  String? Function(BuildContext, String?)?
      codigoproductiTextControllerValidator;
  // State field(s) for categoria widget.
  FocusNode? categoriaFocusNode;
  TextEditingController? categoriaTextController;
  String? Function(BuildContext, String?)? categoriaTextControllerValidator;
  // State field(s) for proveedor widget.
  FocusNode? proveedorFocusNode;
  TextEditingController? proveedorTextController;
  String? Function(BuildContext, String?)? proveedorTextControllerValidator;
  // State field(s) for costounitario widget.
  FocusNode? costounitarioFocusNode;
  TextEditingController? costounitarioTextController;
  String? Function(BuildContext, String?)? costounitarioTextControllerValidator;
  // State field(s) for precio widget.
  FocusNode? precioFocusNode;
  TextEditingController? precioTextController;
  String? Function(BuildContext, String?)? precioTextControllerValidator;
  // State field(s) for Stock widget.
  FocusNode? stockFocusNode;
  TextEditingController? stockTextController;
  String? Function(BuildContext, String?)? stockTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreproductoFocusNode?.dispose();
    nombreproductoTextController?.dispose();

    codigoproductiFocusNode?.dispose();
    codigoproductiTextController?.dispose();

    categoriaFocusNode?.dispose();
    categoriaTextController?.dispose();

    proveedorFocusNode?.dispose();
    proveedorTextController?.dispose();

    costounitarioFocusNode?.dispose();
    costounitarioTextController?.dispose();

    precioFocusNode?.dispose();
    precioTextController?.dispose();

    stockFocusNode?.dispose();
    stockTextController?.dispose();
  }
}
