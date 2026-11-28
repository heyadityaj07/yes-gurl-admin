import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'alertofbannerprofile_model.dart';
export 'alertofbannerprofile_model.dart';

/// Create a component dialog header alert and text show are you sure you want
/// to ban user profile
///
/// two button provide cancel and submit
class AlertofbannerprofileWidget extends StatefulWidget {
  const AlertofbannerprofileWidget({
    super.key,
    required this.profilereferenece,
  });

  final UserRecord? profilereferenece;

  @override
  State<AlertofbannerprofileWidget> createState() =>
      _AlertofbannerprofileWidgetState();
}

class _AlertofbannerprofileWidgetState
    extends State<AlertofbannerprofileWidget> {
  late AlertofbannerprofileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AlertofbannerprofileModel());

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
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: 350.0,
          ),
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 12.0,
                color: Color(0x33000000),
                offset: Offset(
                  0.0,
                  4.0,
                ),
                spreadRadius: 0.0,
              )
            ],
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirm Action',
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                font: GoogleFonts.outfit(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).error,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .fontStyle,
                              ),
                    ),
                    Text(
                      'Are you sure you want to ban this user profile? This action cannot be undone and will permanently restrict their access to the platform.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.readexPro(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(height: 8.0)),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FFButtonWidget(
                      onPressed: () async {
                        Navigator.pop(context);
                      },
                      text: 'Cancel',
                      options: FFButtonOptions(
                        width: 120.0,
                        height: 44.0,
                        padding: EdgeInsets.all(8.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        textStyle: FlutterFlowTheme.of(context)
                            .titleSmall
                            .override(
                              font: GoogleFonts.outfit(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).secondaryText,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        _model.eventresult = await queryEventsRecordOnce(
                          queryBuilder: (eventsRecord) => eventsRecord.where(
                            'userRef',
                            isEqualTo: widget!.profilereferenece?.reference,
                          ),
                        );
                        _model.index = _model.eventresult!.length;
                        safeSetState(() {});
                        while (_model.index != 0) {
                          _model.index = _model.index + -1;
                          safeSetState(() {});
                          if (widget!
                                  .profilereferenece?.isNotificationEnabled ==
                              true) {
                            triggerPushNotification(
                              notificationTitle: 'Link up deleted',
                              notificationText:
                                  '${_model.eventresult?.elementAtOrNull(_model.index)?.name} has been deleted',
                              notificationSound: 'default',
                              userRefs: _model.eventresult!
                                  .elementAtOrNull(_model.index)!
                                  .attending
                                  .where(
                                      (e) => e.id != currentUserReference?.id)
                                  .toList(),
                              initialPageName: 'LinkUp',
                              parameterData: {},
                            );
                          }
                          _model.userindex = _model.eventresult!
                              .elementAtOrNull(_model.index)!
                              .invitedUser
                              .length;
                          safeSetState(() {});
                          while (_model.userindex != 0) {
                            _model.userindex = _model.userindex + -1;
                            safeSetState(() {});

                            await NotificationRecord.collection.doc().set({
                              ...createNotificationRecordData(
                                title:
                                    '${_model.eventresult?.elementAtOrNull(_model.index)?.name} has been deleted',
                                sentBy: widget!.profilereferenece?.reference,
                                user: _model.eventresult
                                    ?.elementAtOrNull(_model.index)
                                    ?.invitedUser
                                    ?.elementAtOrNull(_model.userindex),
                                notificationType: 'delete Linkup',
                                linkup: _model.eventresult
                                    ?.elementAtOrNull(_model.index)
                                    ?.reference,
                                seen: false,
                              ),
                              ...mapToFirestore(
                                {
                                  'sent_at': FieldValue.serverTimestamp(),
                                },
                              ),
                            });
                          }
                          await _model.eventresult!
                              .elementAtOrNull(_model.index)!
                              .reference
                              .delete();
                        }

                        await widget!.profilereferenece!.reference
                            .update(createUserRecordData(
                          banned: true,
                        ));
                        context.pop();

                        safeSetState(() {});
                      },
                      text: 'Ban User',
                      options: FFButtonOptions(
                        width: 120.0,
                        height: 44.0,
                        padding: EdgeInsets.all(8.0),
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
                                  color: FlutterFlowTheme.of(context).info,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ].divide(SizedBox(height: 20.0)),
            ),
          ),
        ),
      ),
    );
  }
}
