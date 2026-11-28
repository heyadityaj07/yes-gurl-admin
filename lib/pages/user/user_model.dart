import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/navbar_widget.dart';
import '/components/showblockusercomponent_widget.dart';
import '/components/showdisconnectedusercomponent_widget.dart';
import '/components/showreadytomeetcomponent_widget.dart';
import '/components/showreportcomponent_widget.dart';
import '/components/wemetdialog_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'user_widget.dart' show UserWidget;
import 'package:collection/collection.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserModel extends FlutterFlowModel<UserWidget> {
  ///  Local state fields for this page.

  List<DocumentReference> userList = [];
  void addToUserList(DocumentReference item) => userList.add(item);
  void removeFromUserList(DocumentReference item) => userList.remove(item);
  void removeAtIndexFromUserList(int index) => userList.removeAt(index);
  void insertAtIndexInUserList(int index, DocumentReference item) =>
      userList.insert(index, item);
  void updateUserListAtIndex(int index, Function(DocumentReference) updateFn) =>
      userList[index] = updateFn(userList[index]);

  int index = 0;

  ///  State fields for stateful widgets in this page.

  // Model for navbar component.
  late NavbarModel navbarModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatRecord>? chats;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ReportRecord>? reports;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ChatRecord? chat;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ReportRecord>? reportsuser;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ReportRecord>? report;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ReportRecord>? usersreported;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ChatRecord>? readychat;

  @override
  void initState(BuildContext context) {
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    navbarModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
