import '../../domain/atmosphere.dart';
export '../../domain/atmosphere.dart';
import 'package:flutter/foundation.dart';
import '../../domain/need.dart';
export '../../domain/need.dart';

/// Saari screens yahan se user ki choices share karti hain.
/// (Screens 5-21 isi se data uthati hain.)
class SessionState extends ChangeNotifier {
  Need? need;
  int minutes = 5;
  Atmosphere atmosphere = Atmosphere.rain;

  void chooseAtmosphere(Atmosphere a) {
    atmosphere = a;
    minutes = 10; // Relax session hamesha 10 minute
    notifyListeners();
  }

  void setNeed(Need n) {
    need = n;
    notifyListeners();
  }

  void setMinutes(int m) {
    minutes = m;
    notifyListeners();
  }
}

final session = SessionState();
