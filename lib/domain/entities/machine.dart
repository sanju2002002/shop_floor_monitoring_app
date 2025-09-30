enum MachineStatus { running, idle, down }

class Machine {
  final String id;
  final String name;
  final String type;
  final MachineStatus status;
  final double currentOee;
  final double availability;
  final double performance;
  final double quality;

  Machine({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.currentOee,
    required this.availability,
    required this.performance,
    required this.quality,
  });
}
