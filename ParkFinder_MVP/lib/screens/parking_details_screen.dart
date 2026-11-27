import 'package:flutter/material.dart';
import '../models/parking.dart';
import '../theme/app_theme.dart';
import 'booking_screen.dart';

class ParkingDetailsScreen extends StatelessWidget {
  final Parking parking;
  const ParkingDetailsScreen({super.key, required this.parking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Parking details')), body: ListView(padding: const EdgeInsets.all(16), children: [
      Container(height: 180, decoration: BoxDecoration(color: AppTheme.pale, borderRadius: BorderRadius.circular(20)),
        child: const Center(child: Icon(Icons.map_outlined, size: 80, color: AppTheme.blue))),
      const SizedBox(height: 18), Text(parking.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      Text(parking.address, style: const TextStyle(color: Colors.grey)),
      const SizedBox(height: 12), Text(parking.description),
      const SizedBox(height: 18), _row(Icons.attach_money, 'Hourly price', '\$${parking.hourlyRate.toStringAsFixed(2)}'),
      _row(Icons.local_parking, 'Available spaces', '${parking.available} / ${parking.capacity}'),
      _row(Icons.location_on, 'Distance', '${parking.distanceKm} km'),
      _row(Icons.roofing, 'Covered', parking.covered ? 'Yes' : 'No'),
      _row(Icons.security, 'Security', parking.security ? 'Available' : 'Not listed'),
      const SizedBox(height: 20), FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingScreen(parking: parking))),
        icon: const Icon(Icons.calendar_month), label: const Text('Reserve parking')),
    ]));
  }

  Widget _row(IconData icon, String label, String value) => ListTile(leading: Icon(icon, color: AppTheme.blue), title: Text(label), trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)));
}
