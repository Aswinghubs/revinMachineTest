import 'package:flutter/material.dart';
import 'package:revinagriproject/controller/gridController.dart';
import 'package:revinagriproject/core/constants/colors.dart';
import 'package:revinagriproject/models/turbineModels.dart';
import 'package:provider/provider.dart';

class TurbineCard extends StatelessWidget {
  final TurbineModel turbine;

  const TurbineCard({super.key, required this.turbine});

  Color getColor() {
    switch (turbine.health) {
      case TurbineHealth.optimal:
        return AppColors.optimal;
      case TurbineHealth.warning:
        return AppColors.warning;
      case TurbineHealth.critical:
        return AppColors.critical;
      case TurbineHealth.offline:
        return AppColors.offline;
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var provider = context.watch<GridProvider>();

    // If Peak selected → make card red
    Color cardColor = provider.selectedPreset == 'peak'
        ? Colors.red
        : getColor();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: EdgeInsets.all(size.width * 0.025),
      padding: EdgeInsets.all(size.width * 0.04),
      decoration: BoxDecoration(
        color: cardColor.withOpacity(.15),
        borderRadius: BorderRadius.circular(size.width * 0.05),
        border: Border.all(color: cardColor, width: size.width * 0.005),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wind_power, color: cardColor, size: size.width * 0.10),

          SizedBox(height: size.height * 0.012),

          Text(
            "Turbine ${turbine.id + 1}",
            style: TextStyle(color: Colors.white, fontSize: size.width * 0.04),
          ),

          SizedBox(height: size.height * 0.012),

          Text(
            "${turbine.power.toStringAsFixed(1)} MW",
            style: TextStyle(
              color: cardColor,
              fontSize: size.width * 0.045,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: size.height * 0.008),

          Text(
            "Stress ${turbine.stress.toStringAsFixed(0)}",
            style: TextStyle(
              color: Colors.white70,
              fontSize: size.width * 0.035,
            ),
          ),

          SizedBox(height: size.height * 0.01),

          LinearProgressIndicator(value: turbine.power / 120, color: cardColor),

          SizedBox(height: size.height * 0.015),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.read<GridProvider>().toggleShutdown(turbine.id);
              },
              child: Text(
                turbine.shutdown ? "Start" : "Shutdown",
                style: TextStyle(
                  fontSize: size.width * 0.035,
                  color: provider.selectedPreset == 'peak'
                      ? Colors.red
                      : getColor(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
