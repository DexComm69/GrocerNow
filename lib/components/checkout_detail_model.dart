import '/flutter_flow/flutter_flow_util.dart';
import 'checkout_detail_widget.dart' show CheckoutDetailWidget;
import 'package:flutter/material.dart';

class CheckoutDetailModel extends FlutterFlowModel<CheckoutDetailWidget> {
  ///  Local state fields for this component.

  String? selectMethod = 'online';

  ///  State fields for stateful widgets in this component.

  // State field(s) for addressBar widget.
  FocusNode? addressBarFocusNode;
  TextEditingController? addressBarTextController;
  String? Function(BuildContext, String?)? addressBarTextControllerValidator;
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    addressBarFocusNode?.dispose();
    addressBarTextController?.dispose();
  }
}
