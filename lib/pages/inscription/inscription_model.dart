import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'inscription_widget.dart' show InscriptionWidget;
import 'package:flutter/material.dart';

class InscriptionModel extends FlutterFlowModel<InscriptionWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for username widget.
  FocusNode? usernameFocusNode;
  TextEditingController? usernameTextController;
  String? Function(BuildContext, String?)? usernameTextControllerValidator;
  String? _usernameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Username is required';
    }

    if (val.length < 4) {
      return 'Too short';
    }
    if (val.length > 20) {
      return 'Too long';
    }
    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return 'Must start with a letter and can only contain letters, digits and - or _.';
    }
    return null;
  }

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Email is required';
    }

    if (val.length < 6) {
      return 'Email too short';
    }
    if (val.length > 25) {
      return 'Email too long';
    }
    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for password widget.
  FocusNode? passwordFocusNode;
  TextEditingController? passwordTextController;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is required';
    }

    if (val.length < 4) {
      return 'password too short';
    }
    if (val.length > 50) {
      return 'password too long';
    }

    return null;
  }

  // State field(s) for confirm widget.
  FocusNode? confirmFocusNode;
  TextEditingController? confirmTextController;
  late bool confirmVisibility;
  String? Function(BuildContext, String?)? confirmTextControllerValidator;
  String? _confirmTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Confirm Password is required';
    }

    if (val.length < 4) {
      return 'too short';
    }
    if (val.length > 50) {
      return 'Maximum 50 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for birthday widget.
  FocusNode? birthdayFocusNode;
  TextEditingController? birthdayTextController;
  String? Function(BuildContext, String?)? birthdayTextControllerValidator;
  String? _birthdayTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Birthdate is required';
    }

    return null;
  }

  // State field(s) for facturation widget.
  FocusNode? facturationFocusNode;
  TextEditingController? facturationTextController;
  String? Function(BuildContext, String?)? facturationTextControllerValidator;
  String? _facturationTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Facturation is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    usernameTextControllerValidator = _usernameTextControllerValidator;
    emailTextControllerValidator = _emailTextControllerValidator;
    passwordVisibility = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
    confirmVisibility = false;
    confirmTextControllerValidator = _confirmTextControllerValidator;
    birthdayTextControllerValidator = _birthdayTextControllerValidator;
    facturationTextControllerValidator = _facturationTextControllerValidator;
  }

  @override
  void dispose() {
    usernameFocusNode?.dispose();
    usernameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();

    passwordFocusNode?.dispose();
    passwordTextController?.dispose();

    confirmFocusNode?.dispose();
    confirmTextController?.dispose();

    birthdayFocusNode?.dispose();
    birthdayTextController?.dispose();

    facturationFocusNode?.dispose();
    facturationTextController?.dispose();
  }
}
