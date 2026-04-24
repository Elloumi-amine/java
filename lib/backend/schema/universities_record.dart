import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UniversitiesRecord extends FirestoreRecord {
  UniversitiesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  // "adresse" field.
  String? _adresse;
  String get adresse => _adresse ?? '';
  bool hasAdresse() => _adresse != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "telephone" field.
  String? _telephone;
  String get telephone => _telephone ?? '';
  bool hasTelephone() => _telephone != null;

  // "directeur" field.
  String? _directeur;
  String get directeur => _directeur ?? '';
  bool hasDirecteur() => _directeur != null;

  // "niveaux" field.
  List<String>? _niveaux;
  List<String> get niveaux => _niveaux ?? const [];
  bool hasNiveaux() => _niveaux != null;

  // "filieres" field.
  List<String>? _filieres;
  List<String> get filieres => _filieres ?? const [];
  bool hasFilieres() => _filieres != null;

  // "departements" field.
  List<String>? _departements;
  List<String> get departements => _departements ?? const [];
  bool hasDepartements() => _departements != null;

  // "nombre_etudiants" field.
  int? _nombreEtudiants;
  int get nombreEtudiants => _nombreEtudiants ?? 0;
  bool hasNombreEtudiants() => _nombreEtudiants != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _nom = snapshotData['nom'] as String?;
    _adresse = snapshotData['adresse'] as String?;
    _email = snapshotData['email'] as String?;
    _telephone = snapshotData['telephone'] as String?;
    _directeur = snapshotData['directeur'] as String?;
    _niveaux = getDataList(snapshotData['niveaux']);
    _filieres = getDataList(snapshotData['filieres']);
    _departements = getDataList(snapshotData['departements']);
    _nombreEtudiants = castToType<int>(snapshotData['nombre_etudiants']);
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('universities');

  static Stream<UniversitiesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UniversitiesRecord.fromSnapshot(s));

  static Future<UniversitiesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UniversitiesRecord.fromSnapshot(s));

  static UniversitiesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UniversitiesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UniversitiesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UniversitiesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UniversitiesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UniversitiesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUniversitiesRecordData({
  String? nom,
  String? adresse,
  String? email,
  String? telephone,
  String? directeur,
  int? nombreEtudiants,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nom': nom,
      'adresse': adresse,
      'email': email,
      'telephone': telephone,
      'directeur': directeur,
      'nombre_etudiants': nombreEtudiants,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class UniversitiesRecordDocumentEquality
    implements Equality<UniversitiesRecord> {
  const UniversitiesRecordDocumentEquality();

  @override
  bool equals(UniversitiesRecord? e1, UniversitiesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nom == e2?.nom &&
        e1?.adresse == e2?.adresse &&
        e1?.email == e2?.email &&
        e1?.telephone == e2?.telephone &&
        e1?.directeur == e2?.directeur &&
        listEquality.equals(e1?.niveaux, e2?.niveaux) &&
        listEquality.equals(e1?.filieres, e2?.filieres) &&
        listEquality.equals(e1?.departements, e2?.departements) &&
        e1?.nombreEtudiants == e2?.nombreEtudiants &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(UniversitiesRecord? e) => const ListEquality().hash([
        e?.nom,
        e?.adresse,
        e?.email,
        e?.telephone,
        e?.directeur,
        e?.niveaux,
        e?.filieres,
        e?.departements,
        e?.nombreEtudiants,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is UniversitiesRecord;
}
