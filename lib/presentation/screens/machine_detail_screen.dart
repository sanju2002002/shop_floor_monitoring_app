import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../config/app_theme.dart';
import '../../domain/entities/machine.dart';
import '../providers/machine_provider.dart';
import '../widgets/charts/downtime_pie_chart.dart';
import '../widgets/common/kpi_card.dart'; // Reusing this for individual metrics

class MachineDetailScreen extends ConsumerWidget {
  final String machineId;

  const MachineDetailScreen({super.key, required this.machineId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the FutureProvider for machine details
    final machineAsync = ref.watch(machineDetailProvider(machineId));

    return Scaffold(
      appBar: AppBar(
        title: machineAsync.when(
          data: (machine) => Text('${machine.name} - Detail'),
          loading: () => const Text('Loading Details...'),
          error: (err, stack) => const Text('Machine Detail'),
        ),
      ),
      body: machineAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Failed to load data: $err')),
        data: (machine) => SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. Header & Status Badge ---
              _buildStatusHeader(machine),
              const SizedBox(height: 20),

              // --- 2. Primary Metrics ---
              _buildPrimaryMetrics(machine),
              const SizedBox(height: 20),

              // --- 3. Downtime Pie Chart ---
              // Mocking specific data for the chart demonstration
              DowntimePieChart(
                data: [
                  DowntimeReason('Tool Change', 8.5, AppColors.dangerRed),
                  DowntimeReason('Maintenance', 3.2, AppColors.accentBlue),
                  DowntimeReason(
                    'Material Shortage',
                    1.5,
                    AppColors.warningYellow,
                  ),
                  DowntimeReason('No Operator', 0.8, Colors.grey.shade600),
                ],
              ),
              const SizedBox(height: 20),

              // --- 4. Historical Log (Placeholder for future development) ---
              Text(
                'Recent Downtime Events',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              const Text(
                'This section would show a chronological list of events, reasons, and duration logs.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusHeader(Machine machine) {
    Color statusColor = machine.status == MachineStatus.running
        ? AppColors.successGreen
        : machine.status == MachineStatus.down
        ? AppColors.dangerRed
        : AppColors.warningYellow;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor, width: 2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                machine.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Type: ${machine.type} | ID: ${machine.id}',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
          Chip(
            label: Text(machine.status.name.toUpperCase()),
            backgroundColor: statusColor,
            labelStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryMetrics(Machine machine) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.2,
      children: [
        KPICard(
          title: 'Overall OEE',
          value: machine.currentOee,
          icon: Icons.insights,
        ),
        KPICard(
          title: 'Availability',
          value: machine.availability,
          icon: Icons.schedule,
        ),
        KPICard(
          title: 'Performance',
          value: machine.performance,
          icon: Icons.speed,
        ),
        KPICard(title: 'Quality', value: machine.quality, icon: Icons.verified),
      ],
    );
  }
}
