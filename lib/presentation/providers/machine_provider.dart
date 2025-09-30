import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/machine.dart';

// Async provider that returns a list of machines
final machineListProvider = FutureProvider<List<Machine>>((ref) async {
  await Future.delayed(const Duration(seconds: 1));

  return [
    Machine(
      id: 'M1',
      name: 'Lathe Machine',
      type: 'CNC',
      status: MachineStatus.running,
      currentOee: 0.85,
      availability: 0.90,
      performance: 0.88,
      quality: 0.95,
    ),
    Machine(
      id: 'M2',
      name: 'Drill Press',
      type: 'Manual',
      status: MachineStatus.idle,
      currentOee: 0.65,
      availability: 0.70,
      performance: 0.60,
      quality: 0.92,
    ),
    Machine(
      id: 'M3',
      name: 'Welding Unit',
      type: 'Robot',
      status: MachineStatus.down,
      currentOee: 0.40,
      availability: 0.50,
      performance: 0.45,
      quality: 0.85,
    ),
  ];
});

// ✅ Provider for a single machine by ID
final machineDetailProvider = FutureProvider.family<Machine, String>((
  ref,
  machineId,
) async {
  final machines = await ref.watch(machineListProvider.future);
  return machines.firstWhere((m) => m.id == machineId);
});
