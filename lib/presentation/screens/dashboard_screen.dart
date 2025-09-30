import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shop_floor_monitoring_app/presentation/screens/machine_detail_screen.dart';
import '../providers/oee_provider.dart';
import '../providers/machine_provider.dart';
import '../widgets/charts/oee_gauge.dart';
import '../widgets/common/kpi_card.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/machine.dart';
import '../../config/app_theme.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the providers
    final oeeAsync = ref.watch(overallOeeProvider);
    final machinesAsync = ref.watch(machineListProvider);

    return Scaffold(
      appBar: AppBar(
        // Title aligned left (modern dashboard style)
        title: const Text('Shop-Floor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.invalidate(overallOeeProvider);
              ref.invalidate(machineListProvider);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. Overall OEE (The Hero Element) ---
            oeeAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(
                child: Text(
                  'Error loading OEE: $err',
                  style: TextStyle(color: AppColors.dangerRed),
                ),
              ),
              data: (oee) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: OEEGauge(oeeValue: oee.overall),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- 2. Key Performance Indicators (KPI Cards) ---
            Text(
              'Key Metrics',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),

            oeeAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (err, stack) => const SizedBox.shrink(),
              data: (oee) => GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                // Using 2 columns is often safer for compact, detailed KPIs
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2, // Taller aspect ratio for more data
                children: [
                  KPICard(
                    title: 'Availability',
                    value: oee.availability,
                    icon: Icons.schedule,
                  ),
                  KPICard(
                    title: 'Performance',
                    value: oee.performance,
                    icon: Icons.speed,
                  ),
                  KPICard(
                    title: 'Quality',
                    value: oee.quality,
                    icon: Icons.verified,
                  ),
                  // Add a fourth dynamic metric card for a complete layout
                  KPICard(title: 'Run Time', value: 0.95, icon: Icons.timer),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // --- 3. Machine Status Summary ---
            Text(
              'Live Machine Status',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),

            machinesAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (err, stack) => Center(
                child: Text(
                  'Error loading machines: $err',
                  style: TextStyle(color: AppColors.dangerRed),
                ),
              ),
              data: (machines) => Column(
                children: machines
                    .map((machine) => _MachineListItem(machine: machine))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Private widget for cleaner list rendering (REDESIGNED FOR DARK THEME)
class _MachineListItem extends StatelessWidget {
  final Machine machine;
  const _MachineListItem({required this.machine});

  String _formatOEE(double oee) => NumberFormat.percentPattern().format(oee);

  Color _getStatusColor(MachineStatus status) {
    switch (status) {
      case MachineStatus.running:
        return AppColors.successGreen;
      case MachineStatus.idle:
        return AppColors.warningYellow;
      case MachineStatus.down:
        return AppColors.dangerRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    Color statusColor = _getStatusColor(machine.status);

    return Card(
      // Replacing ListTile with custom content for better control and design
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => MachineDetailScreen(machineId: machine.id),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
          child: Row(
            children: [
              // 1. Status Indicator (Industrial style vertical bar)
              Container(
                width: 8,
                height: 50,
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 16),

              // 2. Machine Info (Expanded to take available space)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      machine.name,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge!.copyWith(fontSize: 17),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ID: ${machine.id} | Status: ${machine.status.name.toUpperCase()}',
                      style: TextStyle(color: Colors.white54, fontSize: 13),
                    ),
                  ],
                ),
              ),

              // 3. OEE Metric (Right Aligned, high contrast)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatOEE(machine.currentOee),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: getOeeColor(machine.currentOee),
                    ),
                  ),
                  Text(
                    machine.type,
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
