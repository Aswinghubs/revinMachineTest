import 'package:flutter/material.dart';
import 'package:revinagriproject/controller/gridController.dart';
import 'package:revinagriproject/widgets/turbineCards.dart';
import 'package:provider/provider.dart';

class GridViewWidget extends StatelessWidget {
  const GridViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<GridProvider, int>(
      selector: (_, provider) => provider.state.turbines.length,

      builder: (_, __, ___) {
        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(12),
          itemCount: context.read<GridProvider>().state.turbines.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: .6,
          ),

          itemBuilder: (_, index) {
            return Selector<GridProvider, dynamic>(
              selector: (_, provider) => provider.state.turbines[index],

              builder: (_, turbine, __) {
                return TurbineCard(turbine: turbine);
              },
            );
          },
        );
      },
    );
  }
}
