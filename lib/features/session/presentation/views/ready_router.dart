import 'package:flutter/material.dart';
import 'package:unwind/features/session/presentation/view_models/session_view_model.dart';
import 'package:unwind/features/session/presentation/views/calm_ready_screen.dart';
import 'package:unwind/features/session/presentation/views/feel_better_ready_screen.dart';
import 'package:unwind/features/session/presentation/views/relax_ready_screen.dart';
import 'package:unwind/features/session/presentation/views/sleep_ready_screen.dart';

/// Opens the right "Your ___ session is ready" screen for the chosen need.
Widget readyScreenFor(Need? need) => switch (need) {
      Need.feelBetter => const FeelBetterReadyScreen(),
      Need.prepareForSleep => const SleepReadyScreen(),
      Need.relax => const RelaxReadyScreen(),
      _ => const CalmReadyScreen(),
    };
