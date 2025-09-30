import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/machine_data_source.dart';
import '../../domain/entities/oee_metric.dart';
import '../../domain/repositories/machine_repository.dart';

// Dependency Injection: Provide the concrete repository implementation
final machineRepositoryProvider = Provider<MachineRepository>((ref) {
  return MockMachineRepository();
});

// StateProvider for the Overall OEE (AsyncValue handles loading/error states)
final overallOeeProvider = FutureProvider<OEEMetric>((ref) async {
  final repository = ref.watch(machineRepositoryProvider);
  return repository.fetchOverallOEE();
});
