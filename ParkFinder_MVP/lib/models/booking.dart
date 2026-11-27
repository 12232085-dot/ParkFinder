class Booking {
  final String id, parkingId, parkingName, area, status;
  final DateTime start, end;
  final double total;
  final String qrToken;

  const Booking({
    required this.id, required this.parkingId, required this.parkingName,
    required this.area, required this.start, required this.end,
    required this.total, required this.status, required this.qrToken,
  });
}
