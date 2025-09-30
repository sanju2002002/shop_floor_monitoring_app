import 'dart:math';
import '../domain/entities/machine.dart';
import '../domain/entities/oee_metric.dart';
import '../domain/repositories/machine_repository.dart';

// Helper to generate a random OEE component (50% to 100%)
double _randomOEE() => 0.5 + Random().nextDouble() * 0.5;

// Mock implementation of the repository
class MockMachineRepository implements MachineRepository {
  final List<Machine> _mockMachines = [
    // Create 5 machines with mock data
    Machine(
      id: 'M001',
      name: 'CNC Mill 1',
      type: 'Milling',
      status: MachineStatus.running,
      currentOee: 0.85,
      availability: 0.92,
      performance: 0.95,
      quality: 0.97,
    ),
    Machine(
      id: 'M002',
      name: 'Lathe 2A',
      type: 'Turning',
      status: MachineStatus.down,
      currentOee: 0.22,
      availability: 0.30,
      performance: 0.90,
      quality: 0.82,
    ),
    Machine(
      id: 'M003',
      name: 'Welding Cell',
      type: 'Assembly',
      status: MachineStatus.running,
      currentOee: 0.91,
      availability: 0.98,
      performance: 0.93,
      quality: 0.95,
    ),
    Machine(
      id: 'M004',
      name: 'Injection Molder',
      type: 'Molding',
      status: MachineStatus.idle,
      currentOee: 0.65,
      availability: 0.75,
      performance: 0.88,
      quality: 0.98,
    ),
    Machine(
      id: 'M005',
      name: 'Press Brake',
      type: 'Forming',
      status: MachineStatus.running,
      currentOee: 0.78,
      availability: 0.85,
      performance: 0.90,
      quality: 0.95,
    ),
  ];

  @override
  Future<List<Machine>> fetchMachines() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockMachines;
  }

  @override
  Future<OEEMetric> fetchOverallOEE() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Calculate overall metrics from mock data
    final avgA =
        _mockMachines.map((m) => m.availability).reduce((a, b) => a + b) /
        _mockMachines.length;
    final avgP =
        _mockMachines.map((m) => m.performance).reduce((a, b) => a + b) /
        _mockMachines.length;
    final avgQ =
        _mockMachines.map((m) => m.quality).reduce((a, b) => a + b) /
        _mockMachines.length;

    return OEEMetric(
      availability: avgA,
      performance: avgP,
      quality: avgQ,
      overall: avgA * avgP * avgQ,
    );
  }

  @override
  Future<Machine> getMachineDetail(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockMachines.firstWhere((m) => m.id == id);
  }
}
