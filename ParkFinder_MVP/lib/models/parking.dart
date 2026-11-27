class Parking {
  final String id, name, area, address, description;
  final double hourlyRate, distanceKm;
  final int capacity, available;
  final bool covered, security;

  const Parking({
    required this.id, required this.name, required this.area,
    required this.address, required this.description,
    required this.hourlyRate, required this.distanceKm,
    required this.capacity, required this.available,
    this.covered = false, this.security = true,
  });
}
