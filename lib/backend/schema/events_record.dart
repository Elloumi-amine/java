import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EventsRecord extends FirestoreRecord {
  EventsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  bool hasTitre() => _titre != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "date_debut" field.
  DateTime? _dateDebut;
  DateTime? get dateDebut => _dateDebut;
  bool hasDateDebut() => _dateDebut != null;

  // "date_fin" field.
  DateTime? _dateFin;
  DateTime? get dateFin => _dateFin;
  bool hasDateFin() => _dateFin != null;

  // "lieu" field.
  String? _lieu;
  String get lieu => _lieu ?? '';
  bool hasLieu() => _lieu != null;

  // "capacite_max" field.
  int? _capaciteMax;
  int get capaciteMax => _capaciteMax ?? 0;
  bool hasCapaciteMax() => _capaciteMax != null;

  // "inscrits_actuels" field.
  int? _inscritsActuels;
  int get inscritsActuels => _inscritsActuels ?? 0;
  bool hasInscritsActuels() => _inscritsActuels != null;

  // "affiche_url" field.
  String? _afficheUrl;
  String get afficheUrl => _afficheUrl ?? '';
  bool hasAfficheUrl() => _afficheUrl != null;

  // "organisateur_id" field.
  String? _organisateurId;
  String get organisateurId => _organisateurId ?? '';
  bool hasOrganisateurId() => _organisateurId != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _titre = snapshotData['titre'] as String?;
    _type = snapshotData['type'] as String?;
    _description = snapshotData['description'] as String?;
    _dateDebut = snapshotData['date_debut'] as DateTime?;
    _dateFin = snapshotData['date_fin'] as DateTime?;
    _lieu = snapshotData['lieu'] as String?;
    _capaciteMax = castToType<int>(snapshotData['capacite_max']);
    _inscritsActuels = castToType<int>(snapshotData['inscrits_actuels']);
    _afficheUrl = snapshotData['affiche_url'] as String?;
    _organisateurId = snapshotData['organisateur_id'] as String?;
    _statut = snapshotData['statut'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events');

  static Stream<EventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsRecord.fromSnapshot(s));

  static Future<EventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsRecord.fromSnapshot(s));

  static EventsRecord fromSnapshot(DocumentSnapshot snapshot) => EventsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EventsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EventsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EventsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EventsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEventsRecordData({
  String? titre,
  String? type,
  String? description,
  DateTime? dateDebut,
  DateTime? dateFin,
  String? lieu,
  int? capaciteMax,
  int? inscritsActuels,
  String? afficheUrl,
  String? organisateurId,
  String? statut,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titre': titre,
      'type': type,
      'description': description,
      'date_debut': dateDebut,
      'date_fin': dateFin,
      'lieu': lieu,
      'capacite_max': capaciteMax,
      'inscrits_actuels': inscritsActuels,
      'affiche_url': afficheUrl,
      'organisateur_id': organisateurId,
      'statut': statut,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class EventsRecordDocumentEquality implements Equality<EventsRecord> {
  const EventsRecordDocumentEquality();

  @override
  bool equals(EventsRecord? e1, EventsRecord? e2) {
    return e1?.titre == e2?.titre &&
        e1?.type == e2?.type &&
        e1?.description == e2?.description &&
        e1?.dateDebut == e2?.dateDebut &&
        e1?.dateFin == e2?.dateFin &&
        e1?.lieu == e2?.lieu &&
        e1?.capaciteMax == e2?.capaciteMax &&
        e1?.inscritsActuels == e2?.inscritsActuels &&
        e1?.afficheUrl == e2?.afficheUrl &&
        e1?.organisateurId == e2?.organisateurId &&
        e1?.statut == e2?.statut &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(EventsRecord? e) => const ListEquality().hash([
        e?.titre,
        e?.type,
        e?.description,
        e?.dateDebut,
        e?.dateFin,
        e?.lieu,
        e?.capaciteMax,
        e?.inscritsActuels,
        e?.afficheUrl,
        e?.organisateurId,
        e?.statut,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is EventsRecord;
}
