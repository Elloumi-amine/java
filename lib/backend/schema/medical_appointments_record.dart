import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MedicalAppointmentsRecord extends FirestoreRecord {
  MedicalAppointmentsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_id" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "doctor_id" field.
  String? _doctorId;
  String get doctorId => _doctorId ?? '';
  bool hasDoctorId() => _doctorId != null;

  // "doctor_name" field.
  String? _doctorName;
  String get doctorName => _doctorName ?? '';
  bool hasDoctorName() => _doctorName != null;

  // "specialite" field.
  String? _specialite;
  String get specialite => _specialite ?? '';
  bool hasSpecialite() => _specialite != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "heure_debut" field.
  String? _heureDebut;
  String get heureDebut => _heureDebut ?? '';
  bool hasHeureDebut() => _heureDebut != null;

  // "heure_fin" field.
  String? _heureFin;
  String get heureFin => _heureFin ?? '';
  bool hasHeureFin() => _heureFin != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  // "motif" field.
  String? _motif;
  String get motif => _motif ?? '';
  bool hasMotif() => _motif != null;

  // "localisation" field.
  String? _localisation;
  String get localisation => _localisation ?? '';
  bool hasLocalisation() => _localisation != null;

  // "prescription_url" field.
  String? _prescriptionUrl;
  String get prescriptionUrl => _prescriptionUrl ?? '';
  bool hasPrescriptionUrl() => _prescriptionUrl != null;

  // "diagnostic" field.
  String? _diagnostic;
  String get diagnostic => _diagnostic ?? '';
  bool hasDiagnostic() => _diagnostic != null;

  // "is_recurring" field.
  bool? _isRecurring;
  bool get isRecurring => _isRecurring ?? false;
  bool hasIsRecurring() => _isRecurring != null;

  // "recurring_days" field.
  List<String>? _recurringDays;
  List<String> get recurringDays => _recurringDays ?? const [];
  bool hasRecurringDays() => _recurringDays != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  void _initializeFields() {
    _userId = snapshotData['user_id'] as String?;
    _doctorId = snapshotData['doctor_id'] as String?;
    _doctorName = snapshotData['doctor_name'] as String?;
    _specialite = snapshotData['specialite'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _heureDebut = snapshotData['heure_debut'] as String?;
    _heureFin = snapshotData['heure_fin'] as String?;
    _statut = snapshotData['statut'] as String?;
    _motif = snapshotData['motif'] as String?;
    _localisation = snapshotData['localisation'] as String?;
    _prescriptionUrl = snapshotData['prescription_url'] as String?;
    _diagnostic = snapshotData['diagnostic'] as String?;
    _isRecurring = snapshotData['is_recurring'] as bool?;
    _recurringDays = getDataList(snapshotData['recurring_days']);
    _createdAt = snapshotData['created_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('medical_appointments');

  static Stream<MedicalAppointmentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MedicalAppointmentsRecord.fromSnapshot(s));

  static Future<MedicalAppointmentsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => MedicalAppointmentsRecord.fromSnapshot(s));

  static MedicalAppointmentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MedicalAppointmentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MedicalAppointmentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MedicalAppointmentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MedicalAppointmentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MedicalAppointmentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMedicalAppointmentsRecordData({
  String? userId,
  String? doctorId,
  String? doctorName,
  String? specialite,
  DateTime? date,
  String? heureDebut,
  String? heureFin,
  String? statut,
  String? motif,
  String? localisation,
  String? prescriptionUrl,
  String? diagnostic,
  bool? isRecurring,
  DateTime? createdAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'doctor_id': doctorId,
      'doctor_name': doctorName,
      'specialite': specialite,
      'date': date,
      'heure_debut': heureDebut,
      'heure_fin': heureFin,
      'statut': statut,
      'motif': motif,
      'localisation': localisation,
      'prescription_url': prescriptionUrl,
      'diagnostic': diagnostic,
      'is_recurring': isRecurring,
      'created_at': createdAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class MedicalAppointmentsRecordDocumentEquality
    implements Equality<MedicalAppointmentsRecord> {
  const MedicalAppointmentsRecordDocumentEquality();

  @override
  bool equals(MedicalAppointmentsRecord? e1, MedicalAppointmentsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.userId == e2?.userId &&
        e1?.doctorId == e2?.doctorId &&
        e1?.doctorName == e2?.doctorName &&
        e1?.specialite == e2?.specialite &&
        e1?.date == e2?.date &&
        e1?.heureDebut == e2?.heureDebut &&
        e1?.heureFin == e2?.heureFin &&
        e1?.statut == e2?.statut &&
        e1?.motif == e2?.motif &&
        e1?.localisation == e2?.localisation &&
        e1?.prescriptionUrl == e2?.prescriptionUrl &&
        e1?.diagnostic == e2?.diagnostic &&
        e1?.isRecurring == e2?.isRecurring &&
        listEquality.equals(e1?.recurringDays, e2?.recurringDays) &&
        e1?.createdAt == e2?.createdAt;
  }

  @override
  int hash(MedicalAppointmentsRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.doctorId,
        e?.doctorName,
        e?.specialite,
        e?.date,
        e?.heureDebut,
        e?.heureFin,
        e?.statut,
        e?.motif,
        e?.localisation,
        e?.prescriptionUrl,
        e?.diagnostic,
        e?.isRecurring,
        e?.recurringDays,
        e?.createdAt
      ]);

  @override
  bool isValidKey(Object? o) => o is MedicalAppointmentsRecord;
}
