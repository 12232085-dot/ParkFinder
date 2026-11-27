import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final Booking booking;
  const BookingConfirmationScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Booking confirmed')), body: Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.check_circle, color: Colors.green, size: 80), const SizedBox(height: 14),
      const Text('Reservation successful!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8), Text(booking.parkingName, textAlign: TextAlign.center),
      const SizedBox(height: 20), Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        Text('Booking ID: ${booking.id}'), const SizedBox(height: 8), Text('Total: \$${booking.total.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12), const Icon(Icons.qr_code_2, size: 120), const Text('QR preview placeholder'),
        const SizedBox(height: 8), Text('Token: ${booking.qrToken.substring(0, 8)}…'),
      ]))),
      const SizedBox(height: 20), FilledButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text('Back to Home')),
    ])))));
  }
}
