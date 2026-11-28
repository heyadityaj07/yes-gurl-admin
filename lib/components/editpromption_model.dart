import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/tab_item_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'editpromption_widget.dart' show EditpromptionWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutterflow_colorpicker/flutterflow_colorpicker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditpromptionModel extends FlutterFlowModel<EditpromptionWidget> {
  ///  Local state fields for this component.

  bool isImage = true;

  bool? isSponsored = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for description widget.
  FocusNode? descriptionFocusNode1;
  TextEditingController? descriptionTextController1;
  String? Function(BuildContext, String?)? descriptionTextController1Validator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode2;
  TextEditingController? descriptionTextController2;
  String? Function(BuildContext, String?)? descriptionTextController2Validator;
  // State field(s) for subheadingInput widget.
  FocusNode? subheadingInputFocusNode;
  TextEditingController? subheadingInputTextController;
  String? Function(BuildContext, String?)?
      subheadingInputTextControllerValidator;
  // State field(s) for buttonNameInput widget.
  FocusNode? buttonNameInputFocusNode;
  TextEditingController? buttonNameInputTextController;
  String? Function(BuildContext, String?)?
      buttonNameInputTextControllerValidator;
  // State field(s) for Toggle widget.
  bool? toggleValue;
  // State field(s) for brandNameInput widget.
  FocusNode? brandNameInputFocusNode;
  TextEditingController? brandNameInputTextController;
  String? Function(BuildContext, String?)?
      brandNameInputTextControllerValidator;
  // Model for TabItem.
  late TabItemModel tabItemModel1;
  // Model for TabItem.
  late TabItemModel tabItemModel2;
  Color? colorPicked;
  bool isDataUploading_uploadData9xh = false;
  FFUploadedFile uploadedLocalFile_uploadData9xh =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData9xh = '';

  @override
  void initState(BuildContext context) {
    tabItemModel1 = createModel(context, () => TabItemModel());
    tabItemModel2 = createModel(context, () => TabItemModel());
  }

  @override
  void dispose() {
    descriptionFocusNode1?.dispose();
    descriptionTextController1?.dispose();

    descriptionFocusNode2?.dispose();
    descriptionTextController2?.dispose();

    subheadingInputFocusNode?.dispose();
    subheadingInputTextController?.dispose();

    buttonNameInputFocusNode?.dispose();
    buttonNameInputTextController?.dispose();

    brandNameInputFocusNode?.dispose();
    brandNameInputTextController?.dispose();

    tabItemModel1.dispose();
    tabItemModel2.dispose();
  }
}
