import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'editvote_widget.dart' show EditvoteWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditvoteModel extends FlutterFlowModel<EditvoteWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for title widget.
  FocusNode? titleFocusNode1;
  TextEditingController? titleTextController1;
  String? Function(BuildContext, String?)? titleTextController1Validator;
  // State field(s) for title widget.
  FocusNode? titleFocusNode2;
  TextEditingController? titleTextController2;
  String? Function(BuildContext, String?)? titleTextController2Validator;
  // State field(s) for title widget.
  FocusNode? titleFocusNode3;
  TextEditingController? titleTextController3;
  String? Function(BuildContext, String?)? titleTextController3Validator;
  // State field(s) for title widget.
  FocusNode? titleFocusNode4;
  TextEditingController? titleTextController4;
  String? Function(BuildContext, String?)? titleTextController4Validator;
  // State field(s) for title widget.
  FocusNode? titleFocusNode5;
  TextEditingController? titleTextController5;
  String? Function(BuildContext, String?)? titleTextController5Validator;
  // State field(s) for SwitchListTile widget.
  bool? switchListTileValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFocusNode1?.dispose();
    titleTextController1?.dispose();

    titleFocusNode2?.dispose();
    titleTextController2?.dispose();

    titleFocusNode3?.dispose();
    titleTextController3?.dispose();

    titleFocusNode4?.dispose();
    titleTextController4?.dispose();

    titleFocusNode5?.dispose();
    titleTextController5?.dispose();
  }
}
