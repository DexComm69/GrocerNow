import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'changepassword_widget.dart' show ChangepasswordWidget;
import 'package:flutter/material.dart';

class ChangepasswordModel extends FlutterFlowModel<ChangepasswordWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for newPasswordField widget.
  FocusNode? newPasswordFieldFocusNode;
  TextEditingController? newPasswordFieldTextController;
  late bool newPasswordFieldVisibility;
  String? Function(BuildContext, String?)?
      newPasswordFieldTextControllerValidator;
  String? _newPasswordFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'a password need a minimum of 8 characters';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  // State field(s) for confirmNewPasswordField widget.
  FocusNode? confirmNewPasswordFieldFocusNode;
  TextEditingController? confirmNewPasswordFieldTextController;
  late bool confirmNewPasswordFieldVisibility;
  String? Function(BuildContext, String?)?
      confirmNewPasswordFieldTextControllerValidator;
  String? _confirmNewPasswordFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'a password need a minimum of 8 characters';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    newPasswordFieldVisibility = false;
    newPasswordFieldTextControllerValidator =
        _newPasswordFieldTextControllerValidator;
    confirmNewPasswordFieldVisibility = false;
    confirmNewPasswordFieldTextControllerValidator =
        _confirmNewPasswordFieldTextControllerValidator;
  }

  @override
  void dispose() {
    newPasswordFieldFocusNode?.dispose();
    newPasswordFieldTextController?.dispose();

    confirmNewPasswordFieldFocusNode?.dispose();
    confirmNewPasswordFieldTextController?.dispose();
  }
}
