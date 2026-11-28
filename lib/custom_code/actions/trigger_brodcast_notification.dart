// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '../../backend/push_notifications/push_notifications_util.dart';

Future triggerBrodcastNotification(BrodcastRecord brodcast) async {
  // Add your function code here!
  final userdocumentlist = await queryUserRecordOnce();

  triggerPushNotification(
    notificationTitle: brodcast.title,
    notificationText: brodcast.message,
    userRefs: userdocumentlist!
        .where((e) => e.email == 'vrutika@test.com')
        .map((e) => e.reference)
        .toList(),
    initialPageName: 'broadcast',
    parameterData: {
      'broadcast': brodcast.reference,
    },
  );
}
