enum Need { calmDown, feelBetter, prepareForSleep, relax }

extension NeedLabel on Need {
  String get title => switch (this) {
        Need.calmDown => 'Calm down',
        Need.feelBetter => 'Feel better',
        Need.prepareForSleep => 'Prepare for sleep',
        Need.relax => 'Relax',
      };
}

extension NeedWord on Need {
  /// Word used in "Your ___ session is ready".
  String get sessionWord => switch (this) {
        Need.calmDown => 'calm',
        Need.feelBetter => 'feel better',
        Need.prepareForSleep => 'sleep',
        Need.relax => 'relax',
      };
}

