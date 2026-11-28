import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FounderBookingsRecord extends FirestoreRecord {
  FounderBookingsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "booked_at" field.
  DateTime? _bookedAt;
  DateTime? get bookedAt => _bookedAt;
  bool hasBookedAt() => _bookedAt != null;

  // "calendly_event_uuid" field.
  String? _calendlyEventUuid;
  String get calendlyEventUuid => _calendlyEventUuid ?? '';
  bool hasCalendlyEventUuid() => _calendlyEventUuid != null;

  // "calendly_invitee_uuid" field.
  String? _calendlyInviteeUuid;
  String get calendlyInviteeUuid => _calendlyInviteeUuid ?? '';
  bool hasCalendlyInviteeUuid() => _calendlyInviteeUuid != null;

  // "end_time" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  bool hasEndTime() => _endTime != null;

  // "founder_id" field.
  String? _founderId;
  String get founderId => _founderId ?? '';
  bool hasFounderId() => _founderId != null;

  // "founder_name" field.
  String? _founderName;
  String get founderName => _founderName ?? '';
  bool hasFounderName() => _founderName != null;

  // "invitee_email" field.
  String? _inviteeEmail;
  String get inviteeEmail => _inviteeEmail ?? '';
  bool hasInviteeEmail() => _inviteeEmail != null;

  // "meeting_name" field.
  String? _meetingName;
  String get meetingName => _meetingName ?? '';
  bool hasMeetingName() => _meetingName != null;

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  bool hasStartTime() => _startTime != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "synced_at" field.
  DateTime? _syncedAt;
  DateTime? get syncedAt => _syncedAt;
  bool hasSyncedAt() => _syncedAt != null;

  // "invitee_message" field.
  String? _inviteeMessage;
  String get inviteeMessage => _inviteeMessage ?? '';
  bool hasInviteeMessage() => _inviteeMessage != null;

  // "guests" field.
  List<GuestDataStruct>? _guests;
  List<GuestDataStruct> get guests => _guests ?? const [];
  bool hasGuests() => _guests != null;

  void _initializeFields() {
    _bookedAt = snapshotData['booked_at'] as DateTime?;
    _calendlyEventUuid = snapshotData['calendly_event_uuid'] as String?;
    _calendlyInviteeUuid = snapshotData['calendly_invitee_uuid'] as String?;
    _endTime = snapshotData['end_time'] as DateTime?;
    _founderId = snapshotData['founder_id'] as String?;
    _founderName = snapshotData['founder_name'] as String?;
    _inviteeEmail = snapshotData['invitee_email'] as String?;
    _meetingName = snapshotData['meeting_name'] as String?;
    _startTime = snapshotData['start_time'] as DateTime?;
    _status = snapshotData['status'] as String?;
    _syncedAt = snapshotData['synced_at'] as DateTime?;
    _inviteeMessage = snapshotData['invitee_message'] as String?;
    _guests = getStructList(
      snapshotData['guests'],
      GuestDataStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('founder_bookings');

  static Stream<FounderBookingsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FounderBookingsRecord.fromSnapshot(s));

  static Future<FounderBookingsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FounderBookingsRecord.fromSnapshot(s));

  static FounderBookingsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FounderBookingsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FounderBookingsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FounderBookingsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FounderBookingsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FounderBookingsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createFounderBookingsRecordData({
  DateTime? bookedAt,
  String? calendlyEventUuid,
  String? calendlyInviteeUuid,
  DateTime? endTime,
  String? founderId,
  String? founderName,
  String? inviteeEmail,
  String? meetingName,
  DateTime? startTime,
  String? status,
  DateTime? syncedAt,
  String? inviteeMessage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'booked_at': bookedAt,
      'calendly_event_uuid': calendlyEventUuid,
      'calendly_invitee_uuid': calendlyInviteeUuid,
      'end_time': endTime,
      'founder_id': founderId,
      'founder_name': founderName,
      'invitee_email': inviteeEmail,
      'meeting_name': meetingName,
      'start_time': startTime,
      'status': status,
      'synced_at': syncedAt,
      'invitee_message': inviteeMessage,
    }.withoutNulls,
  );

  return firestoreData;
}

class FounderBookingsRecordDocumentEquality
    implements Equality<FounderBookingsRecord> {
  const FounderBookingsRecordDocumentEquality();

  @override
  bool equals(FounderBookingsRecord? e1, FounderBookingsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.bookedAt == e2?.bookedAt &&
        e1?.calendlyEventUuid == e2?.calendlyEventUuid &&
        e1?.calendlyInviteeUuid == e2?.calendlyInviteeUuid &&
        e1?.endTime == e2?.endTime &&
        e1?.founderId == e2?.founderId &&
        e1?.founderName == e2?.founderName &&
        e1?.inviteeEmail == e2?.inviteeEmail &&
        e1?.meetingName == e2?.meetingName &&
        e1?.startTime == e2?.startTime &&
        e1?.status == e2?.status &&
        e1?.syncedAt == e2?.syncedAt &&
        e1?.inviteeMessage == e2?.inviteeMessage &&
        listEquality.equals(e1?.guests, e2?.guests);
  }

  @override
  int hash(FounderBookingsRecord? e) => const ListEquality().hash([
        e?.bookedAt,
        e?.calendlyEventUuid,
        e?.calendlyInviteeUuid,
        e?.endTime,
        e?.founderId,
        e?.founderName,
        e?.inviteeEmail,
        e?.meetingName,
        e?.startTime,
        e?.status,
        e?.syncedAt,
        e?.inviteeMessage,
        const ListEquality().hash(e?.guests)
      ]);

  @override
  bool isValidKey(Object? o) => o is FounderBookingsRecord;
}
