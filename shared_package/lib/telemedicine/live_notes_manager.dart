import 'package:flutter/foundation.dart';

class LiveNoteVersion {
  final int version;
  final String noteText;
  final String authorId;
  final DateTime timestamp;

  LiveNoteVersion({
    required this.version,
    required this.noteText,
    required this.authorId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'version': version,
        'noteText': noteText,
        'authorId': authorId,
        'timestamp': timestamp.toIso8601String(),
      };
}

class LiveNotesManager {
  String _currentNoteText = '';
  final List<LiveNoteVersion> _versionHistory = [];

  String get currentNoteText => _currentNoteText;
  List<LiveNoteVersion> get versionHistory => List.unmodifiable(_versionHistory);

  /// Autosave & update live clinical notes (Doctor Only)
  void autosaveDoctorNote({
    required String meetingId,
    required String doctorId,
    required String noteText,
  }) {
    if (_currentNoteText == noteText) return;

    _currentNoteText = noteText;
    final newVersion = _versionHistory.length + 1;

    final versionItem = LiveNoteVersion(
      version: newVersion,
      noteText: noteText,
      authorId: doctorId,
      timestamp: DateTime.now(),
    );

    _versionHistory.add(versionItem);
    debugPrint('LiveNotesManager: Autosaved note v$newVersion for meeting $meetingId by Doctor $doctorId');
  }

  /// Patient Read-Only View Fetcher
  String getPatientReadOnlyNote() => _currentNoteText;
}
