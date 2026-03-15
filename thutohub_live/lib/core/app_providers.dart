import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  String? selectedGrade;
  String? selectedSubject;

  void setGrade(String? grade) {
    selectedGrade = grade;
    notifyListeners();
  }

  void setSubject(String? subject) {
    selectedSubject = subject;
    notifyListeners();
  }

  bool get canStartTutor => selectedGrade != null && selectedSubject != null;

  void resetSelection() {
    selectedGrade = null;
    selectedSubject = null;
    notifyListeners();
  }
}