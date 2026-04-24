import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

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

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "niveau" field.
  String? _niveau;
  String get niveau => _niveau ?? '';
  bool hasNiveau() => _niveau != null;

  // "filiere" field.
  String? _filiere;
  String get filiere => _filiere ?? '';
  bool hasFiliere() => _filiere != null;

  // "universite_id" field.
  String? _universiteId;
  String get universiteId => _universiteId ?? '';
  bool hasUniversiteId() => _universiteId != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  bool hasPhone() => _phone != null;

  // "is_active" field.
  bool? _isActive;
  bool get isActive => _isActive ?? false;
  bool hasIsActive() => _isActive != null;

  // "children_ids" field.
  List<String>? _childrenIds;
  List<String> get childrenIds => _childrenIds ?? const [];
  bool hasChildrenIds() => _childrenIds != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _nom = snapshotData['nom'] as String?;
    _role = snapshotData['role'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _niveau = snapshotData['niveau'] as String?;
    _filiere = snapshotData['filiere'] as String?;
    _universiteId = snapshotData['universite_id'] as String?;
    _phone = snapshotData['phone'] as String?;
    _isActive = snapshotData['is_active'] as bool?;
    _childrenIds = getDataList(snapshotData['children_ids']);
    _createdAt = snapshotData['created_at'] as DateTime?;
    _uid = snapshotData['uid'] as String?;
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
      other is UserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserRecordData({
  String? email,
  String? nom,
  String? role,
  String? photoUrl,
  String? niveau,
  String? filiere,
  String? universiteId,
  String? phone,
  bool? isActive,
  DateTime? createdAt,
  String? uid,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'nom': nom,
      'role': role,
      'photo_url': photoUrl,
      'niveau': niveau,
      'filiere': filiere,
      'universite_id': universiteId,
      'phone': phone,
      'is_active': isActive,
      'created_at': createdAt,
      'uid': uid,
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
        e1?.nom == e2?.nom &&
        e1?.role == e2?.role &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.niveau == e2?.niveau &&
        e1?.filiere == e2?.filiere &&
        e1?.universiteId == e2?.universiteId &&
        e1?.phone == e2?.phone &&
        e1?.isActive == e2?.isActive &&
        listEquality.equals(e1?.childrenIds, e2?.childrenIds) &&
        e1?.createdAt == e2?.createdAt &&
        e1?.uid == e2?.uid;
  }

  @override
  int hash(UserRecord? e) => const ListEquality().hash([
        e?.email,
        e?.nom,
        e?.role,
        e?.photoUrl,
        e?.niveau,
        e?.filiere,
        e?.universiteId,
        e?.phone,
        e?.isActive,
        e?.childrenIds,
        e?.createdAt,
        e?.uid
      ]);

  @override
  bool isValidKey(Object? o) => o is UserRecord;
}
