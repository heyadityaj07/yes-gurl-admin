import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'userdeletecomponent_model.dart';
export 'userdeletecomponent_model.dart';

class UserdeletecomponentWidget extends StatefulWidget {
  const UserdeletecomponentWidget({
    super.key,
    required this.eventreference,
  });

  final EventsRecord? eventreference;

  @override
  State<UserdeletecomponentWidget> createState() =>
      _UserdeletecomponentWidgetState();
}

class _UserdeletecomponentWidgetState extends State<UserdeletecomponentWidget> {
  late UserdeletecomponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UserdeletecomponentModel());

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
      width: 350.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional(0.0, -1.0),
                    child: Text(
                      'Alert',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.readexPro(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 25.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.close_outlined,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                ),
              ],
            ),
            Text(
              'Are you sure you want to delete ?',
              textAlign: TextAlign.center,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.readexPro(
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: FFButtonWidget(
                    onPressed: () async {
                      Navigator.pop(context);
                    },
                    text: 'cancel',
                    options: FFButtonOptions(
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                Expanded(
                  child: FFButtonWidget(
                    onPressed: () async {
                      triggerPushNotification(
                        notificationTitle: 'Yes Gurl',
                        notificationText:
                            '${widget!.eventreference?.name} has been deleted by Yes Gurl',
                        notificationSound: 'default',
                        userRefs: widget!.eventreference!.attending
                            .where((e) => e != widget!.eventreference?.userRef)
                            .toList(),
                        initialPageName: 'LinkUp',
                        parameterData: {},
                      );
                      _model.index = widget!.eventreference!.attending
                          .where((e) => e != widget!.eventreference?.userRef)
                          .toList()
                          .length;
                      while (_model.index != 0) {
                        _model.index = _model.index + -1;

                        await NotificationRecord.collection
                            .doc()
                            .set(createNotificationRecordData(
                              title: 'Yes Gurl',
                              description:
                                  '${widget!.eventreference?.name} has been deleted by Yes Gurl',
                              sentBy: currentUserReference,
                              notificationType: 'delete link',
                              seen: false,
                              sentAt: getCurrentTimestamp,
                              user: widget!.eventreference?.attending
                                  ?.where((e) =>
                                      e != widget!.eventreference?.userRef)
                                  .toList()
                                  ?.elementAtOrNull(_model.index),
                            ));
                      }
                      triggerPushNotification(
                        notificationTitle: 'Yes Gurl',
                        notificationText:
                            '${widget!.eventreference?.name} has been deleted by Yes Gurl',
                        notificationSound: 'default',
                        userRefs: [widget!.eventreference!.userRef!],
                        initialPageName: 'LinkUp',
                        parameterData: {},
                      );

                      await NotificationRecord.collection
                          .doc()
                          .set(createNotificationRecordData(
                            title: 'Yes Gurl',
                            description:
                                '${widget!.eventreference?.name} has been deleted by Yes Gurl',
                            sentBy: currentUserReference,
                            notificationType: 'delete link',
                            seen: false,
                            sentAt: getCurrentTimestamp,
                            user: widget!.eventreference?.userRef,
                          ));
                      await widget!.eventreference!.reference.delete();
                      Navigator.pop(context);
                    },
                    text: 'Delete',
                    options: FFButtonOptions(
                      height: 50.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).error,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 10.0)),
            ),
          ].divide(SizedBox(height: 15.0)),
        ),
      ),
    );
  }
}
