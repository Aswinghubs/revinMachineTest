import 'dart:async';
import 'package:flutter/material.dart';
import 'package:revinagriproject/core/engine/gridEngine.dart';
import 'package:revinagriproject/models/gridStateModel.dart';
import 'package:revinagriproject/models/turbineModels.dart';

class GridProvider extends ChangeNotifier {
  final GridEngine _engine = GridEngine();

  Timer? _timer;

  late GridState state;

  double globalWindSpeed = 40;
  double globalBladeAngle = 8;

  GridProvider() {
    state = GridState(
      turbines: List.generate(
        6,
        (i) => TurbineModel(
          id: i,
          windSpeed: globalWindSpeed,
          bladeAngle: globalBladeAngle,
          stress: 0,
          power: 0,
          maintenanceMode: false,
          shutdown: false,
          health: TurbineHealth.optimal,
        ),
      ),
      totalPower: 0,
      stability: 100,
      history: [],
    );

    start();
  }

  void start() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      state = _engine.next(state);
      notifyListeners();
    });
  }

  void updateWind(double value) {
    globalWindSpeed = value;

    state = state.copyWith(
      turbines: state.turbines
          .map((e) => e.copyWith(windSpeed: value))
          .toList(),
    );

    notifyListeners();
  }

  void updateBlade(double value) {
    globalBladeAngle = value;

    state = state.copyWith(
      turbines: state.turbines
          .map((e) => e.copyWith(bladeAngle: value))
          .toList(),
    );

    notifyListeners();
  }

  bool maintenanceMode = false;

  void toggleMaintenance(bool value) {
    maintenanceMode = value;

    state = state.copyWith(
      turbines: state.turbines
          .map((e) => e.copyWith(maintenanceMode: value))
          .toList(),
    );

    notifyListeners();
  }

  void toggleShutdown(int index) {
    final updated = List<TurbineModel>.from(state.turbines);

    updated[index] = updated[index].copyWith(
      shutdown: !updated[index].shutdown,
    );

    state = state.copyWith(turbines: updated);

    notifyListeners();
  }

  String selectedPreset = '';

  void selectPreset(String preset) {
    selectedPreset = preset;
    notifyListeners();
  }

  void calmDay() {
    selectedPreset = 'calm';
    updateWind(25);
    updateBlade(8);
  }

  void stormWarning() {
    selectedPreset = 'storm';
    updateWind(95);
    updateBlade(4);
  }

  void gridPeak() {
    selectedPreset = 'peak';

    updateWind(65);
    updateBlade(12);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
