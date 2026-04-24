import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IntershipsRecord extends FirestoreRecord {
  IntershipsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  bool hasTitre() => _titre != null;

  // "entreprise" field.
  String? _entreprise;
  String get entreprise => _entreprise ?? '';
  bool hasEntreprise() => _entreprise != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "localisation" field.
  String? _localisation;
  String get localisation => _localisation ?? '';
  bool hasLocalisation() => _localisation != null;

  // "salaire" field.
  String? _salaire;
  String get salaire => _salaire ?? '';
  bool hasSalaire() => _salaire != null;

  // "duree" field.
  String? _duree;
  String get duree => _duree ?? '';
  bool hasDuree() => _duree != null;

  // "niveau_requis" field.
  String? _niveauRequis;
  String get niveauRequis => _niveauRequis ?? '';
  bool hasNiveauRequis() => _niveauRequis != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "date_limite" field.
  DateTime? _dateLimite;
  DateTime? get dateLimite => _dateLimite;
  bool hasDateLimite() => _dateLimite != null;

  // "competences" field.
  List<String>? _competences;
  List<String> get competences => _competences ?? const [];
  bool hasCompetences() => _competences != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "cree_par" field.
  String? _creePar;
  String get creePar => _creePar ?? '';
  bool hasCreePar() => _creePar != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _titre = snapshotData['titre'] as String?;
    _entreprise = snapshotData['entreprise'] as String?;
    _type = snapshotData['type'] as String?;
    _localisation = snapshotData['localisation'] as String?;
    _salaire = snapshotData['salaire'] as String?;
    _duree = snapshotData['duree'] as String?;
    _niveauRequis = snapshotData['niveau_requis'] as String?;
    _description = snapshotData['description'] as String?;
    _dateLimite = snapshotData['date_limite'] as DateTime?;
    _competences = getDataList(snapshotData['competences']);
    _statut = snapshotData['statut'] as String?;
    _creePar = snapshotData['cree_par'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('interships');

  static Stream<IntershipsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IntershipsRecord.fromSnapshot(s));

  static Future<IntershipsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IntershipsRecord.fromSnapshot(s));

  static IntershipsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IntershipsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IntershipsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IntershipsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IntershipsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IntershipsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIntershipsRecordData({
  String? titre,
  String? entreprise,
  String? type,
  String? localisation,
  String? salaire,
  String? duree,
  String? niveauRequis,
  String? description,
  DateTime? dateLimite,
  String? statut,
  String? creePar,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titre': titre,
      'entreprise': entreprise,
      'type': type,
      'localisation': localisation,
      'salaire': salaire,
      'duree': duree,
      'niveau_requis': niveauRequis,
      'description': description,
      'date_limite': dateLimite,
      'statut': statut,
      'cree_par': creePar,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class IntershipsRecordDocumentEquality implements Equality<IntershipsRecord> {
  const IntershipsRecordDocumentEquality();

  @override
  bool equals(IntershipsRecord? e1, IntershipsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.titre == e2?.titre &&
        e1?.entreprise == e2?.entreprise &&
        e1?.type == e2?.type &&
        e1?.localisation == e2?.localisation &&
        e1?.salaire == e2?.salaire &&
        e1?.duree == e2?.duree &&
        e1?.niveauRequis == e2?.niveauRequis &&
        e1?.description == e2?.description &&
        e1?.dateLimite == e2?.dateLimite &&
        listEquality.equals(e1?.competences, e2?.competences) &&
        e1?.statut == e2?.statut &&
        e1?.creePar == e2?.creePar &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(IntershipsRecord? e) => const ListEquality().hash([
        e?.titre,
        e?.entreprise,
        e?.type,
        e?.localisation,
        e?.salaire,
        e?.duree,
        e?.niveauRequis,
        e?.description,
        e?.dateLimite,
        e?.competences,
        e?.statut,
        e?.creePar,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is IntershipsRecord;
}
