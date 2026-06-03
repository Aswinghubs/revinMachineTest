import 'package:revinagriproject/models/gridStateModel.dart';
import 'package:revinagriproject/models/turbineModels.dart';

class GridEngine {
  GridState next(GridState current) {
    List<TurbineModel> updated = [];

    for (var t in current.turbines) {
      if (t.shutdown) {
        updated.add(t.copyWith(power: 0, health: TurbineHealth.offline));
        continue;
      }

      double stress = (t.windSpeed - (t.bladeAngle * 5)).abs();

      if (t.maintenanceMode) {
        stress -= 20;
      }

      stress = stress.clamp(0, 150);

      double power = (t.windSpeed * (100 - stress)) / 100;

      TurbineHealth health;

      if (stress > 120) {
        health = TurbineHealth.offline;
        power = 0;
      } else if (stress > 90) {
        health = TurbineHealth.critical;
      } else if (stress > 60) {
        health = TurbineHealth.warning;
      } else {
        health = TurbineHealth.optimal;
      }

      updated.add(t.copyWith(stress: stress, power: power, health: health));
    }

    double total = updated.fold(0, (a, b) => a + b.power);

    double stability =
        updated.where((e) => e.health != TurbineHealth.offline).length /
        updated.length *
        100;

    List<double> history = List.from(current.history);

    history.add(total);

    if (history.length > 120) {
      history.removeAt(0);
    }

    return current.copyWith(
      turbines: updated,
      totalPower: total,
      stability: stability,
      history: history,
    );
  }
}
