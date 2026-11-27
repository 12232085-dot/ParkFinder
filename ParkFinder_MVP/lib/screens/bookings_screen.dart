import 'package:flutter/material.dart';
import '../services/booking_service.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final bookings = BookingService.bookings;
    return Scaffold(appBar: AppBar(title: const Text('My Bookings')), body: bookings.isEmpty
      ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.event_busy, size: 60, color: Colors.grey), SizedBox(height: 12), Text('You have no bookings yet.')]))
      : ListView.builder(padding: const EdgeInsets.all(16), itemCount: bookings.length, itemBuilder: (_, i) {
        final b = bookings[i];
        return Card(child: ListTile(leading: const Icon(Icons.local_parking), title: Text(b.parkingName), subtitle: Text('${b.area}\n${b.start}'), trailing: Text('\$${b.total.toStringAsFixed(2)}')));
      }));
  }
}
