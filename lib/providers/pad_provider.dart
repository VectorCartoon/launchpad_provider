import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class PadProvider with ChangeNotifier {
  final Color initialColorCenter;
  final Color initialColorOutline;
  final String note;

  late Color _currentColorCenter;
  late Color _currentColorOUtline;
  final AudioPlayer _player = AudioPlayer();

  PadProvider({
    required this.initialColorCenter,
    required this.initialColorOutline,
    required this.note,
  }) : _currentColorCenter = initialColorCenter,
       _currentColorOUtline = initialColorOutline;

  Color get currentColorCenter => _currentColorCenter;
  Color get currentColorOutline => _currentColorOUtline;

  Future<void> playNote() async {
    _currentColorCenter = Colors.white;
    _currentColorOUtline = Colors.white;
    notifyListeners();

    await _player.play(AssetSource(note));

    await Future.delayed(const Duration(milliseconds: 500));

    _currentColorCenter = initialColorCenter;
    _currentColorOUtline = initialColorOutline;
    notifyListeners();
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
