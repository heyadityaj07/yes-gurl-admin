// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GuestDataStruct extends FFFirebaseStruct {
  GuestDataStruct({
    String? email,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _email = email,
        super(firestoreUtilData);

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  static GuestDataStruct fromMap(Map<String, dynamic> data) => GuestDataStruct(
        email: data['email'] as String?,
      );

  static GuestDataStruct? maybeFromMap(dynamic data) => data is Map
      ? GuestDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'email': _email,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
      }.withoutNulls;

  static GuestDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      GuestDataStruct(
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'GuestDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is GuestDataStruct && email == other.email;
  }

  @override
  int get hashCode => const ListEquality().hash([email]);
}

GuestDataStruct createGuestDataStruct({
  String? email,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GuestDataStruct(
      email: email,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GuestDataStruct? updateGuestDataStruct(
  GuestDataStruct? guestData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    guestData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGuestDataStructData(
  Map<String, dynamic> firestoreData,
  GuestDataStruct? guestData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (guestData == null) {
    return;
  }
  if (guestData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && guestData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final guestDataData = getGuestDataFirestoreData(guestData, forFieldValue);
  final nestedData = guestDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = guestData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGuestDataFirestoreData(
  GuestDataStruct? guestData, [
  bool forFieldValue = false,
]) {
  if (guestData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(guestData.toMap());

  // Add any Firestore field values
  mapToFirestore(guestData.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGuestDataListFirestoreData(
  List<GuestDataStruct>? guestDatas,
) =>
    guestDatas?.map((e) => getGuestDataFirestoreData(e, true)).toList() ?? [];
