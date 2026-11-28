import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'alertofbannerprofile_widget.dart' show AlertofbannerprofileWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AlertofbannerprofileModel
    extends FlutterFlowModel<AlertofbannerprofileWidget> {
  ///  Local state fields for this component.

  int index = 0;

  int userindex = 0;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<EventsRecord>? eventresult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
