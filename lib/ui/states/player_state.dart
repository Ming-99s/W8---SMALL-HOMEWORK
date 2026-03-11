import 'package:flutter/widgets.dart';

import '../../model/songs/song.dart';

class PlayerState extends ChangeNotifier {
  Song? _currentSong;
  bool _isLoad = false;

  Song? get currentSong => _currentSong;
  bool get isload => _isLoad;
  
  void start(Song song) {
    _currentSong = song;

    notifyListeners();
  }

  void setLoad() {
    _isLoad = true;
  }

  void stop() {
    _currentSong = null;

    notifyListeners();
  }
}
