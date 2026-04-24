import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _titre = '';
  String get titre => _titre;
  set titre(String value) {
    _titre = value;
  }

  String _entreprise = '';
  String get entreprise => _entreprise;
  set entreprise(String value) {
    _entreprise = value;
  }

  String _type = '';
  String get type => _type;
  set type(String value) {
    _type = value;
  }

  String _localisation = '';
  String get localisation => _localisation;
  set localisation(String value) {
    _localisation = value;
  }

  String _salaire = '';
  String get salaire => _salaire;
  set salaire(String value) {
    _salaire = value;
  }

  String _duree = '';
  String get duree => _duree;
  set duree(String value) {
    _duree = value;
  }

  String _niveaurequis = '';
  String get niveaurequis => _niveaurequis;
  set niveaurequis(String value) {
    _niveaurequis = value;
  }

  String _description = '';
  String get description => _description;
  set description(String value) {
    _description = value;
  }

  String _datelimite = '';
  String get datelimite => _datelimite;
  set datelimite(String value) {
    _datelimite = value;
  }

  String _competences = '';
  String get competences => _competences;
  set competences(String value) {
    _competences = value;
  }

  String _statut = '';
  String get statut => _statut;
  set statut(String value) {
    _statut = value;
  }

  String _creepar = '';
  String get creepar => _creepar;
  set creepar(String value) {
    _creepar = value;
  }
}
