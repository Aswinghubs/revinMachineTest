import 'package:flutter/material.dart';
import 'package:revinagriproject/controller/gridController.dart';
import 'package:provider/provider.dart';

class ControlPanel extends StatelessWidget {
  const ControlPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GridProvider>();

    return Container(
      padding: const EdgeInsets.all(14),
      color: Colors.black87,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  const Text(
                    "Grid Health",
                    style: TextStyle(color: Colors.white70),
                  ),
                  Icon(
                    provider.state.stability > 70
                        ? Icons.check_circle
                        : provider.state.stability > 40
                        ? Icons.warning
                        : Icons.error,
                    color: provider.state.stability > 70
                        ? Colors.green
                        : provider.state.stability > 40
                        ? Colors.orange
                        : Colors.red,
                    size: 30,
                  ),
                ],
              ),
              Column(
                children: [
                  const Text(
                    "Total MW",
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    provider.state.totalPower.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.green, fontSize: 20),
                  ),
                ],
              ),
              Column(
                children: [
                  const Text(
                    "Stability",
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    "${provider.state.stability.toStringAsFixed(0)}%",
                    style: const TextStyle(color: Colors.orange, fontSize: 20),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 15),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Wind Speed", style: TextStyle(color: Colors.white)),
          ),

          Slider(
            value: provider.globalWindSpeed,
            min: 0,
            max: 120,
            activeColor: Colors.orange,
            onChanged: (v) {
              context.read<GridProvider>().updateWind(v);
            },
          ),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Blade Angle", style: TextStyle(color: Colors.white)),
          ),

          Slider(
            value: provider.globalBladeAngle,
            min: 0,
            max: 20,
            activeColor: Colors.orange,
            onChanged: (v) {
              context.read<GridProvider>().updateBlade(v);
            },
          ),

          const SizedBox(height: 10),
          SwitchListTile(
            activeColor: Colors.green,
            inactiveThumbColor: Colors.grey,
            title: const Text(
              "Maintenance Mode",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              provider.maintenanceMode
                  ? "Stress reduction enabled"
                  : "Normal operation",
              style: const TextStyle(color: Colors.white70),
            ),
            value: provider.maintenanceMode,
            onChanged: provider.toggleMaintenance,
          ),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Consumer<GridProvider>(
                builder: (context, provider, _) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: provider.selectedPreset == 'calm'
                          ? Colors.green
                          : Colors.grey.shade300,
                      foregroundColor: provider.selectedPreset == 'calm'
                          ? Colors.white
                          : Colors.black,
                    ),
                    onPressed: () {
                      provider.calmDay();
                    },
                    child: const Text("Calm"),
                  );
                },
              ),

              Consumer<GridProvider>(
                builder: (context, provider, _) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: provider.selectedPreset == 'storm'
                          ? Colors.orange
                          : Colors.grey.shade300,
                      foregroundColor: provider.selectedPreset == 'storm'
                          ? Colors.white
                          : Colors.black,
                    ),
                    onPressed: () {
                      provider.stormWarning();
                    },
                    child: const Text("Storm"),
                  );
                },
              ),

              Consumer<GridProvider>(
                builder: (context, provider, _) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: provider.selectedPreset == 'peak'
                          ? Colors.red
                          : Colors.grey.shade300,
                      foregroundColor: provider.selectedPreset == 'peak'
                          ? Colors.white
                          : Colors.black,
                    ),
                    onPressed: () {
                      provider.gridPeak();
                    },
                    child: const Text("Peak"),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
