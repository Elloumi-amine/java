import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ApplicationsRecord extends FirestoreRecord {
  ApplicationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_id" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "nom_etudiant" field.
  String? _nomEtudiant;
  String get nomEtudiant => _nomEtudiant ?? '';
  bool hasNomEtudiant() => _nomEtudiant != null;

  // "cv_url" field.
  String? _cvUrl;
  String get cvUrl => _cvUrl ?? '';
  bool hasCvUrl() => _cvUrl != null;

  // "lettre" field.
  String? _lettre;
  String get lettre => _lettre ?? '';
  bool hasLettre() => _lettre != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "commentaire" field.
  String? _commentaire;
  String get commentaire => _commentaire ?? '';
  bool hasCommentaire() => _commentaire != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _userId = snapshotData['user_id'] as String?;
    _nomEtudiant = snapshotData['nom_etudiant'] as String?;
    _cvUrl = snapshotData['cv_url'] as String?;
    _lettre = snapshotData['lettre'] as String?;
    _statut = snapshotData['statut'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _commentaire = snapshotData['commentaire'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('applications')
          : FirebaseFirestore.instance.collectionGroup('applications');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('applications').doc(id);

  static Stream<ApplicationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ApplicationsRecord.fromSnapshot(s));

  static Future<ApplicationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ApplicationsRecord.fromSnapshot(s));

  static ApplicationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ApplicationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ApplicationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ApplicationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ApplicationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ApplicationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createApplicationsRecordData({
  String? userId,
  String? nomEtudiant,
  String? cvUrl,
  String? lettre,
  String? statut,
  DateTime? date,
  String? commentaire,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'nom_etudiant': nomEtudiant,
      'cv_url': cvUrl,
      'lettre': lettre,
      'statut': statut,
      'date': date,
      'commentaire': commentaire,
    }.withoutNulls,
  );

  return firestoreData;
}

class ApplicationsRecordDocumentEquality
    implements Equality<ApplicationsRecord> {
  const ApplicationsRecordDocumentEquality();

  @override
  bool equals(ApplicationsRecord? e1, ApplicationsRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.nomEtudiant == e2?.nomEtudiant &&
        e1?.cvUrl == e2?.cvUrl &&
        e1?.lettre == e2?.lettre &&
        e1?.statut == e2?.statut &&
        e1?.date == e2?.date &&
        e1?.commentaire == e2?.commentaire;
  }

  @override
  int hash(ApplicationsRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.nomEtudiant,
        e?.cvUrl,
        e?.lettre,
        e?.statut,
        e?.date,
        e?.commentaire
      ]);

  @override
  bool isValidKey(Object? o) => o is ApplicationsRecord;
}
