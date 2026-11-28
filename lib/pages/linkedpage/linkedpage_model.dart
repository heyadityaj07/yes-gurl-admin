import '/backend/backend.dart';
import '/components/createlinkedcomponent_widget.dart';
import '/components/deleteeventcompoennt_widget.dart';
import '/components/editlinkedcomponent_widget.dart';
import '/components/navbar_widget.dart';
import '/components/nodatafound_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'linkedpage_widget.dart' show LinkedpageWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LinkedpageModel extends FlutterFlowModel<LinkedpageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navbar component.
  late NavbarModel navbarModel1;
  // Model for navbar component.
  late NavbarModel navbarModel2;

  @override
  void initState(BuildContext context) {
    navbarModel1 = createModel(context, () => NavbarModel());
    navbarModel2 = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    navbarModel1.dispose();
    navbarModel2.dispose();
  }
}
