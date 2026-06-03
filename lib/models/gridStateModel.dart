import 'package:revinagriproject/models/turbineModels.dart';

class GridState {
  final List<TurbineModel> turbines;
  final double totalPower;
  final double stability;
  final List<double> history;

  GridState({
    required this.turbines,
    required this.totalPower,
    required this.stability,
    required this.history,
  });

  GridState copyWith({
    List<TurbineModel>? turbines,
    double? totalPower,
    double? stability,
    List<double>? history,
  }) {
    return GridState(
      turbines: turbines ?? this.turbines,
      totalPower: totalPower ?? this.totalPower,
      stability: stability ?? this.stability,
      history: history ?? this.history,
    );
  }
}
