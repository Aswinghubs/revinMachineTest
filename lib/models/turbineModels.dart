enum TurbineHealth { optimal, warning, critical, offline }

class TurbineModel {
  final int id;
  final double windSpeed;
  final double bladeAngle;
  final double stress;
  final double power;
  final bool maintenanceMode;
  final bool shutdown;
  final TurbineHealth health;

  TurbineModel({
    required this.id,
    required this.windSpeed,
    required this.bladeAngle,
    required this.stress,
    required this.power,
    required this.maintenanceMode,
    required this.shutdown,
    required this.health,
  });

  TurbineModel copyWith({
    double? windSpeed,
    double? bladeAngle,
    double? stress,
    double? power,
    bool? maintenanceMode,
    bool? shutdown,
    TurbineHealth? health,
  }) {
    return TurbineModel(
      id: id,
      windSpeed: windSpeed ?? this.windSpeed,
      bladeAngle: bladeAngle ?? this.bladeAngle,
      stress: stress ?? this.stress,
      power: power ?? this.power,
      maintenanceMode: maintenanceMode ?? this.maintenanceMode,
      shutdown: shutdown ?? this.shutdown,
      health: health ?? this.health,
    );
  }
}
