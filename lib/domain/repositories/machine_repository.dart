import '../entities/machine.dart';
import '../entities/oee_metric.dart';

abstract class MachineRepository {
  Future<List<Machine>> fetchMachines();
  Future<OEEMetric> fetchOverallOEE();
  Future<Machine> getMachineDetail(String id);
}
