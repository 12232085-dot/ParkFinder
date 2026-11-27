import 'dart:math';
import '../models/booking.dart';
import '../models/parking.dart';

class BookingService {
  static final List<Booking> _bookings = [];

  static List<Booking> get bookings => List.unmodifiable(_bookings);

  static Booking create(Parking parking, DateTime start, DateTime end) {
    if (!end.isAfter(start)) throw ArgumentError('End time must be after start time.');
    final hours = end.difference(start).inMinutes / 60.0;
    final token = List.generate(24, (_) => Random.secure().nextInt(16).toRadixString(16)).join();
    final booking = Booking(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      parkingId: parking.id, parkingName: parking.name, area: parking.area,
      start: start, end: end, total: parking.hourlyRate * hours,
      status: 'Confirmed', qrToken: token,
    );
    _bookings.insert(0, booking);
    return booking;
  }
}
