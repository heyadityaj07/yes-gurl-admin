import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsCommentRecord extends FirestoreRecord {
  EventsCommentRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "comment_eventRef" field.
  DocumentReference? _commentEventRef;
  DocumentReference? get commentEventRef => _commentEventRef;
  bool hasCommentEventRef() => _commentEventRef != null;

  // "comment_time" field.
  DateTime? _commentTime;
  DateTime? get commentTime => _commentTime;
  bool hasCommentTime() => _commentTime != null;

  // "comment_title" field.
  String? _commentTitle;
  String get commentTitle => _commentTitle ?? '';
  bool hasCommentTitle() => _commentTitle != null;

  // "comment_userRef" field.
  DocumentReference? _commentUserRef;
  DocumentReference? get commentUserRef => _commentUserRef;
  bool hasCommentUserRef() => _commentUserRef != null;

  void _initializeFields() {
    _commentEventRef = snapshotData['comment_eventRef'] as DocumentReference?;
    _commentTime = snapshotData['comment_time'] as DateTime?;
    _commentTitle = snapshotData['comment_title'] as String?;
    _commentUserRef = snapshotData['comment_userRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events_comment');

  static Stream<EventsCommentRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsCommentRecord.fromSnapshot(s));

  static Future<EventsCommentRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsCommentRecord.fromSnapshot(s));

  static EventsCommentRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EventsCommentRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsCommentRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsCommentRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsCommentRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsCommentRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEventsCommentRecordData({
  DocumentReference? commentEventRef,
  DateTime? commentTime,
  String? commentTitle,
  DocumentReference? commentUserRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'comment_eventRef': commentEventRef,
      'comment_time': commentTime,
      'comment_title': commentTitle,
      'comment_userRef': commentUserRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventsCommentRecordDocumentEquality
    implements Equality<EventsCommentRecord> {
  const EventsCommentRecordDocumentEquality();

  @override
  bool equals(EventsCommentRecord? e1, EventsCommentRecord? e2) {
    return e1?.commentEventRef == e2?.commentEventRef &&
        e1?.commentTime == e2?.commentTime &&
        e1?.commentTitle == e2?.commentTitle &&
        e1?.commentUserRef == e2?.commentUserRef;
  }

  @override
  int hash(EventsCommentRecord? e) => const ListEquality().hash(
      [e?.commentEventRef, e?.commentTime, e?.commentTitle, e?.commentUserRef]);

  @override
  bool isValidKey(Object? o) => o is EventsCommentRecord;
}
