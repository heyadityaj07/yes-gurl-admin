import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserRecord extends FirestoreRecord {
  UserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "blocked_users" field.
  List<DocumentReference>? _blockedUsers;
  List<DocumentReference> get blockedUsers => _blockedUsers ?? const [];
  bool hasBlockedUsers() => _blockedUsers != null;

  // "banned" field.
  bool? _banned;
  bool get banned => _banned ?? false;
  bool hasBanned() => _banned != null;

  // "isNotificationEnabled" field.
  bool? _isNotificationEnabled;
  bool get isNotificationEnabled => _isNotificationEnabled ?? false;
  bool hasIsNotificationEnabled() => _isNotificationEnabled != null;

  // "display_image" field.
  String? _displayImage;
  String get displayImage => _displayImage ?? '';
  bool hasDisplayImage() => _displayImage != null;

  // "today_user_list" field.
  List<DocumentReference>? _todayUserList;
  List<DocumentReference> get todayUserList => _todayUserList ?? const [];
  bool hasTodayUserList() => _todayUserList != null;

  // "latest_user_list" field.
  List<DocumentReference>? _latestUserList;
  List<DocumentReference> get latestUserList => _latestUserList ?? const [];
  bool hasLatestUserList() => _latestUserList != null;

  // "date_of_birth" field.
  DateTime? _dateOfBirth;
  DateTime? get dateOfBirth => _dateOfBirth;
  bool hasDateOfBirth() => _dateOfBirth != null;

  // "relationship_status" field.
  String? _relationshipStatus;
  String get relationshipStatus => _relationshipStatus ?? '';
  bool hasRelationshipStatus() => _relationshipStatus != null;

  // "chldren" field.
  String? _chldren;
  String get chldren => _chldren ?? '';
  bool hasChldren() => _chldren != null;

  // "sub_city" field.
  String? _subCity;
  String get subCity => _subCity ?? '';
  bool hasSubCity() => _subCity != null;

  // "prompt1answer" field.
  String? _prompt1answer;
  String get prompt1answer => _prompt1answer ?? '';
  bool hasPrompt1answer() => _prompt1answer != null;

  // "interest1" field.
  String? _interest1;
  String get interest1 => _interest1 ?? '';
  bool hasInterest1() => _interest1 != null;

  // "interest3" field.
  String? _interest3;
  String get interest3 => _interest3 ?? '';
  bool hasInterest3() => _interest3 != null;

  // "interest2" field.
  String? _interest2;
  String get interest2 => _interest2 ?? '';
  bool hasInterest2() => _interest2 != null;

  // "interest4" field.
  String? _interest4;
  String get interest4 => _interest4 ?? '';
  bool hasInterest4() => _interest4 != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "prompt2nswer" field.
  String? _prompt2nswer;
  String get prompt2nswer => _prompt2nswer ?? '';
  bool hasPrompt2nswer() => _prompt2nswer != null;

  // "prompt3answer" field.
  String? _prompt3answer;
  String get prompt3answer => _prompt3answer ?? '';
  bool hasPrompt3answer() => _prompt3answer != null;

  // "prompt1question" field.
  String? _prompt1question;
  String get prompt1question => _prompt1question ?? '';
  bool hasPrompt1question() => _prompt1question != null;

  // "prompt2question" field.
  String? _prompt2question;
  String get prompt2question => _prompt2question ?? '';
  bool hasPrompt2question() => _prompt2question != null;

  // "prompt3question" field.
  String? _prompt3question;
  String get prompt3question => _prompt3question ?? '';
  bool hasPrompt3question() => _prompt3question != null;

  // "prompt4question" field.
  String? _prompt4question;
  String get prompt4question => _prompt4question ?? '';
  bool hasPrompt4question() => _prompt4question != null;

  // "block_user" field.
  bool? _blockUser;
  bool get blockUser => _blockUser ?? false;
  bool hasBlockUser() => _blockUser != null;

  // "report_user" field.
  bool? _reportUser;
  bool get reportUser => _reportUser ?? false;
  bool hasReportUser() => _reportUser != null;

  // "disconnected_users" field.
  List<DocumentReference>? _disconnectedUsers;
  List<DocumentReference> get disconnectedUsers =>
      _disconnectedUsers ?? const [];
  bool hasDisconnectedUsers() => _disconnectedUsers != null;

  // "block_user_list" field.
  List<DocumentReference>? _blockUserList;
  List<DocumentReference> get blockUserList => _blockUserList ?? const [];
  bool hasBlockUserList() => _blockUserList != null;

  // "we_meet_user_list" field.
  List<DocumentReference>? _weMeetUserList;
  List<DocumentReference> get weMeetUserList => _weMeetUserList ?? const [];
  bool hasWeMeetUserList() => _weMeetUserList != null;

  // "last_active" field.
  DateTime? _lastActive;
  DateTime? get lastActive => _lastActive;
  bool hasLastActive() => _lastActive != null;

  // "isDeactivated" field.
  bool? _isDeactivated;
  bool get isDeactivated => _isDeactivated ?? false;
  bool hasIsDeactivated() => _isDeactivated != null;

  // "deactivate_time" field.
  DateTime? _deactivateTime;
  DateTime? get deactivateTime => _deactivateTime;
  bool hasDeactivateTime() => _deactivateTime != null;

  // "hideprofile_time" field.
  DateTime? _hideprofileTime;
  DateTime? get hideprofileTime => _hideprofileTime;
  bool hasHideprofileTime() => _hideprofileTime != null;

  // "hideProfile" field.
  bool? _hideProfile;
  bool get hideProfile => _hideProfile ?? false;
  bool hasHideProfile() => _hideProfile != null;

  // "superUser" field.
  bool? _superUser;
  bool get superUser => _superUser ?? false;
  bool hasSuperUser() => _superUser != null;

  // "is_subscription_active" field.
  bool? _isSubscriptionActive;
  bool get isSubscriptionActive => _isSubscriptionActive ?? false;
  bool hasIsSubscriptionActive() => _isSubscriptionActive != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _role = snapshotData['role'] as String?;
    _blockedUsers = getDataList(snapshotData['blocked_users']);
    _banned = snapshotData['banned'] as bool?;
    _isNotificationEnabled = snapshotData['isNotificationEnabled'] as bool?;
    _displayImage = snapshotData['display_image'] as String?;
    _todayUserList = getDataList(snapshotData['today_user_list']);
    _latestUserList = getDataList(snapshotData['latest_user_list']);
    _dateOfBirth = snapshotData['date_of_birth'] as DateTime?;
    _relationshipStatus = snapshotData['relationship_status'] as String?;
    _chldren = snapshotData['chldren'] as String?;
    _subCity = snapshotData['sub_city'] as String?;
    _prompt1answer = snapshotData['prompt1answer'] as String?;
    _interest1 = snapshotData['interest1'] as String?;
    _interest3 = snapshotData['interest3'] as String?;
    _interest2 = snapshotData['interest2'] as String?;
    _interest4 = snapshotData['interest4'] as String?;
    _bio = snapshotData['bio'] as String?;
    _prompt2nswer = snapshotData['prompt2nswer'] as String?;
    _prompt3answer = snapshotData['prompt3answer'] as String?;
    _prompt1question = snapshotData['prompt1question'] as String?;
    _prompt2question = snapshotData['prompt2question'] as String?;
    _prompt3question = snapshotData['prompt3question'] as String?;
    _prompt4question = snapshotData['prompt4question'] as String?;
    _blockUser = snapshotData['block_user'] as bool?;
    _reportUser = snapshotData['report_user'] as bool?;
    _disconnectedUsers = getDataList(snapshotData['disconnected_users']);
    _blockUserList = getDataList(snapshotData['block_user_list']);
    _weMeetUserList = getDataList(snapshotData['we_meet_user_list']);
    _lastActive = snapshotData['last_active'] as DateTime?;
    _isDeactivated = snapshotData['isDeactivated'] as bool?;
    _deactivateTime = snapshotData['deactivate_time'] as DateTime?;
    _hideprofileTime = snapshotData['hideprofile_time'] as DateTime?;
    _hideProfile = snapshotData['hideProfile'] as bool?;
    _superUser = snapshotData['superUser'] as bool?;
    _isSubscriptionActive = snapshotData['is_subscription_active'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user');

  static Stream<UserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UserRecord.fromSnapshot(s));

  static Future<UserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UserRecord.fromSnapshot(s));

  static UserRecord fromSnapshot(DocumentSnapshot snapshot) => UserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? role,
  bool? banned,
  bool? isNotificationEnabled,
  String? displayImage,
  DateTime? dateOfBirth,
  String? relationshipStatus,
  String? chldren,
  String? subCity,
  String? prompt1answer,
  String? interest1,
  String? interest3,
  String? interest2,
  String? interest4,
  String? bio,
  String? prompt2nswer,
  String? prompt3answer,
  String? prompt1question,
  String? prompt2question,
  String? prompt3question,
  String? prompt4question,
  bool? blockUser,
  bool? reportUser,
  DateTime? lastActive,
  bool? isDeactivated,
  DateTime? deactivateTime,
  DateTime? hideprofileTime,
  bool? hideProfile,
  bool? superUser,
  bool? isSubscriptionActive,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'role': role,
      'banned': banned,
      'isNotificationEnabled': isNotificationEnabled,
      'display_image': displayImage,
      'date_of_birth': dateOfBirth,
      'relationship_status': relationshipStatus,
      'chldren': chldren,
      'sub_city': subCity,
      'prompt1answer': prompt1answer,
      'interest1': interest1,
      'interest3': interest3,
      'interest2': interest2,
      'interest4': interest4,
      'bio': bio,
      'prompt2nswer': prompt2nswer,
      'prompt3answer': prompt3answer,
      'prompt1question': prompt1question,
      'prompt2question': prompt2question,
      'prompt3question': prompt3question,
      'prompt4question': prompt4question,
      'block_user': blockUser,
      'report_user': reportUser,
      'last_active': lastActive,
      'isDeactivated': isDeactivated,
      'deactivate_time': deactivateTime,
      'hideprofile_time': hideprofileTime,
      'hideProfile': hideProfile,
      'superUser': superUser,
      'is_subscription_active': isSubscriptionActive,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserRecordDocumentEquality implements Equality<UserRecord> {
  const UserRecordDocumentEquality();

  @override
  bool equals(UserRecord? e1, UserRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.role == e2?.role &&
        listEquality.equals(e1?.blockedUsers, e2?.blockedUsers) &&
        e1?.banned == e2?.banned &&
        e1?.isNotificationEnabled == e2?.isNotificationEnabled &&
        e1?.displayImage == e2?.displayImage &&
        listEquality.equals(e1?.todayUserList, e2?.todayUserList) &&
        listEquality.equals(e1?.latestUserList, e2?.latestUserList) &&
        e1?.dateOfBirth == e2?.dateOfBirth &&
        e1?.relationshipStatus == e2?.relationshipStatus &&
        e1?.chldren == e2?.chldren &&
        e1?.subCity == e2?.subCity &&
        e1?.prompt1answer == e2?.prompt1answer &&
        e1?.interest1 == e2?.interest1 &&
        e1?.interest3 == e2?.interest3 &&
        e1?.interest2 == e2?.interest2 &&
        e1?.interest4 == e2?.interest4 &&
        e1?.bio == e2?.bio &&
        e1?.prompt2nswer == e2?.prompt2nswer &&
        e1?.prompt3answer == e2?.prompt3answer &&
        e1?.prompt1question == e2?.prompt1question &&
        e1?.prompt2question == e2?.prompt2question &&
        e1?.prompt3question == e2?.prompt3question &&
        e1?.prompt4question == e2?.prompt4question &&
        e1?.blockUser == e2?.blockUser &&
        e1?.reportUser == e2?.reportUser &&
        listEquality.equals(e1?.disconnectedUsers, e2?.disconnectedUsers) &&
        listEquality.equals(e1?.blockUserList, e2?.blockUserList) &&
        listEquality.equals(e1?.weMeetUserList, e2?.weMeetUserList) &&
        e1?.lastActive == e2?.lastActive &&
        e1?.isDeactivated == e2?.isDeactivated &&
        e1?.deactivateTime == e2?.deactivateTime &&
        e1?.hideprofileTime == e2?.hideprofileTime &&
        e1?.hideProfile == e2?.hideProfile &&
        e1?.superUser == e2?.superUser &&
        e1?.isSubscriptionActive == e2?.isSubscriptionActive;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.role,
        const ListEquality().hash(e?.blockedUsers),
        e?.banned,
        e?.isNotificationEnabled,
        e?.displayImage,
        const ListEquality().hash(e?.todayUserList),
        const ListEquality().hash(e?.latestUserList),
        e?.dateOfBirth,
        e?.relationshipStatus,
        e?.chldren,
        e?.subCity,
        e?.prompt1answer,
        e?.interest1,
        e?.interest3,
        e?.interest2,
        e?.interest4,
        e?.bio,
        e?.prompt2nswer,
        e?.prompt3answer,
        e?.prompt1question,
        e?.prompt2question,
        e?.prompt3question,
        e?.prompt4question,
        e?.blockUser,
        e?.reportUser,
        const ListEquality().hash(e?.disconnectedUsers),
        const ListEquality().hash(e?.blockUserList),
        const ListEquality().hash(e?.weMeetUserList),
        e?.lastActive,
        e?.isDeactivated,
        e?.deactivateTime,
        e?.hideprofileTime,
        e?.hideProfile,
        e?.superUser,
        e?.isSubscriptionActive
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
