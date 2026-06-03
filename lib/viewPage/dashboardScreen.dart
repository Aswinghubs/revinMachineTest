import 'package:flutter/material.dart';
import 'package:revinagriproject/widgets/controlPannel.dart';
import 'package:revinagriproject/widgets/gridView.dart';
import 'package:revinagriproject/widgets/telemeteryChart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "AeroFlow Grid Command Center",
          style: TextStyle(color: Colors.white70, fontSize: size.width * 0.045),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const ControlPanel(),

            SizedBox(height: size.height * 0.015),

            SizedBox(height: size.height * 1.15, child: const GridViewWidget()),

            SizedBox(height: size.height * 0.015),

            const TelemetryChart(),
          ],
        ),
      ),
    );
  }
}
