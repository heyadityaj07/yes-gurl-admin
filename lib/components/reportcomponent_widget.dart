import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'reportcomponent_model.dart';
export 'reportcomponent_model.dart';

/// New Component Gen
class ReportcomponentWidget extends StatefulWidget {
  const ReportcomponentWidget({
    super.key,
    required this.userdocument,
  });

  final UserRecord? userdocument;

  @override
  State<ReportcomponentWidget> createState() => _ReportcomponentWidgetState();
}

class _ReportcomponentWidgetState extends State<ReportcomponentWidget> {
  late ReportcomponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReportcomponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(24.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'report?',
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    font: GoogleFonts.outfit(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
            ),
            Text(
              'let us know why you\'re reporting this link up',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                FFButtonWidget(
                  onPressed: () async {
                    await currentUserReference!.update(createUserRecordData(
                      reportUser: true,
                    ));

                    await widget!.userdocument!.reference
                        .update(createUserRecordData(
                      blockUser: true,
                    ));

                    await ReportRecord.collection
                        .doc()
                        .set(createReportRecordData(
                          userReference: currentUserReference,
                          title: 'fake host',
                          createdTime: getCurrentTimestamp,
                          reportUser: widget!.userdocument?.reference,
                        ));

                    await NotificationRecord.collection
                        .doc()
                        .set(createNotificationRecordData(
                          title: 'Yes Gurl',
                          description:
                              '${widget!.userdocument?.displayName}  - fake host ',
                          sentBy: currentUserReference,
                          user: currentUserReference,
                          sentAt: getCurrentTimestamp,
                          notificationType: 'report',
                        ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'You have reported and blocked this user. We will review this within 24 horus and take action if necessary.',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  text: 'fake host',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x00FE99AB),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    await currentUserReference!.update(createUserRecordData(
                      reportUser: true,
                    ));

                    await widget!.userdocument!.reference
                        .update(createUserRecordData(
                      blockUser: true,
                    ));

                    await ReportRecord.collection
                        .doc()
                        .set(createReportRecordData(
                          userReference: currentUserReference,
                          title: 'inappropriate content',
                          createdTime: getCurrentTimestamp,
                          reportUser: widget!.userdocument?.reference,
                        ));

                    await NotificationRecord.collection
                        .doc()
                        .set(createNotificationRecordData(
                          title: 'Yes Gurl',
                          description:
                              '${widget!.userdocument?.displayName}  - inappropriate content ',
                          sentBy: currentUserReference,
                          user: currentUserReference,
                          sentAt: getCurrentTimestamp,
                          notificationType: 'report',
                        ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'You have reported and blocked this user. We will review this within 24 horus and take action if necessary.',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  text: 'inappropriate content',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x00FE99AB),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    await currentUserReference!.update(createUserRecordData(
                      reportUser: true,
                    ));

                    await widget!.userdocument!.reference
                        .update(createUserRecordData(
                      blockUser: true,
                    ));

                    await ReportRecord.collection
                        .doc()
                        .set(createReportRecordData(
                          userReference: currentUserReference,
                          title: 'spam, scam or advertising',
                          createdTime: getCurrentTimestamp,
                          reportUser: widget!.userdocument?.reference,
                        ));

                    await NotificationRecord.collection
                        .doc()
                        .set(createNotificationRecordData(
                          title: 'Yes Gurl',
                          description:
                              '${widget!.userdocument?.displayName}  - spam, scam or advertising ',
                          sentBy: currentUserReference,
                          user: currentUserReference,
                          sentAt: getCurrentTimestamp,
                          notificationType: 'report',
                        ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'You have reported and blocked this user. We will review this within 24 horus and take action if necessary.',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  text: 'spam, scam or advertising',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x00FE99AB),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    await currentUserReference!.update(createUserRecordData(
                      reportUser: true,
                    ));

                    await widget!.userdocument!.reference
                        .update(createUserRecordData(
                      blockUser: true,
                    ));

                    await ReportRecord.collection
                        .doc()
                        .set(createReportRecordData(
                          userReference: currentUserReference,
                          title: 'underage',
                          createdTime: getCurrentTimestamp,
                          reportUser: widget!.userdocument?.reference,
                        ));

                    await NotificationRecord.collection
                        .doc()
                        .set(createNotificationRecordData(
                          title: 'Yes Gurl',
                          description:
                              '${widget!.userdocument?.displayName}  - underage ',
                          sentBy: currentUserReference,
                          user: currentUserReference,
                          sentAt: getCurrentTimestamp,
                          notificationType: 'report',
                        ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'You have reported and blocked this user. We will review this within 24 horus and take action if necessary.',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  text: 'underage',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x00FE99AB),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    await currentUserReference!.update(createUserRecordData(
                      reportUser: true,
                    ));

                    await widget!.userdocument!.reference
                        .update(createUserRecordData(
                      blockUser: true,
                    ));

                    await ReportRecord.collection
                        .doc()
                        .set(createReportRecordData(
                          userReference: currentUserReference,
                          title: 'abusive behavior',
                          createdTime: getCurrentTimestamp,
                          reportUser: widget!.userdocument?.reference,
                        ));

                    await NotificationRecord.collection
                        .doc()
                        .set(createNotificationRecordData(
                          title: 'Yes Gurl',
                          description:
                              '${widget!.userdocument?.displayName}  - abusive behavior ',
                          sentBy: currentUserReference,
                          user: currentUserReference,
                          sentAt: getCurrentTimestamp,
                          notificationType: 'report',
                        ));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'You have reported and blocked this user. We will review this within 24 horus and take action if necessary.',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                        duration: Duration(milliseconds: 4000),
                        backgroundColor: FlutterFlowTheme.of(context).secondary,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  text: 'abusive behavior',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 40.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: Color(0x00FE99AB),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.outfit(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                ),
              ].divide(SizedBox(height: 12.0)),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}
