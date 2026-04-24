import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InscriptionsRecord extends FirestoreRecord {
  InscriptionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_id" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "qr_code" field.
  String? _qrCode;
  String get qrCode => _qrCode ?? '';
  bool hasQrCode() => _qrCode != null;

  // "present" field.
  bool? _present;
  bool get present => _present ?? false;
  bool hasPresent() => _present != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _userId = snapshotData['user_id'] as String?;
    _nom = snapshotData['nom'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _qrCode = snapshotData['qr_code'] as String?;
    _present = snapshotData['present'] as bool?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('inscriptions')
          : FirebaseFirestore.instance.collectionGroup('inscriptions');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('inscriptions').doc(id);

  static Stream<InscriptionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InscriptionsRecord.fromSnapshot(s));

  static Future<InscriptionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InscriptionsRecord.fromSnapshot(s));

  static InscriptionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InscriptionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InscriptionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InscriptionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InscriptionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InscriptionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInscriptionsRecordData({
  String? userId,
  String? nom,
  DateTime? date,
  String? qrCode,
  bool? present,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'nom': nom,
      'date': date,
      'qr_code': qrCode,
      'present': present,
    }.withoutNulls,
  );

  return firestoreData;
}

class InscriptionsRecordDocumentEquality
    implements Equality<InscriptionsRecord> {
  const InscriptionsRecordDocumentEquality();

  @override
  bool equals(InscriptionsRecord? e1, InscriptionsRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.nom == e2?.nom &&
        e1?.date == e2?.date &&
        e1?.qrCode == e2?.qrCode &&
        e1?.present == e2?.present;
  }

  @override
  int hash(InscriptionsRecord? e) => const ListEquality()
      .hash([e?.userId, e?.nom, e?.date, e?.qrCode, e?.present]);

  @override
  bool isValidKey(Object? o) => o is InscriptionsRecord;
}
