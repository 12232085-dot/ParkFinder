import 'package:flutter/material.dart';
import '../models/parking.dart';
import '../services/booking_service.dart';
import 'booking_confirmation_screen.dart';

class BookingScreen extends StatefulWidget {
  final Parking parking;
  const BookingScreen({super.key, required this.parking});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime start = DateTime.now().add(const Duration(hours: 1));
  int durationHours = 1;

  double get total => widget.parking.hourlyRate * durationHours;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Reserve parking')), body: ListView(padding: const EdgeInsets.all(16), children: [
      Card(child: ListTile(title: Text(widget.parking.name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(widget.parking.area), trailing: Text('\$${widget.parking.hourlyRate}/hr'))),
      const SizedBox(height: 18), const Text('Start time', style: TextStyle(fontWeight: FontWeight.bold)),
      ListTile(title: Text('${start.toLocal()}'.split('.')[0]), trailing: const Icon(Icons.schedule), onTap: _chooseStart),
      const SizedBox(height: 8), const Text('Duration', style: TextStyle(fontWeight: FontWeight.bold)),
      DropdownButtonFormField<int>(value: durationHours, items: List.generate(12, (i) => DropdownMenuItem(value: i+1, child: Text('${i+1} hour${i==0?'':'s'}'))),
        onChanged: (v) => setState(() => durationHours = v ?? 1)),
      const SizedBox(height: 18), Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        Row(children: [const Text('Hourly rate'), const Spacer(), Text('\$${widget.parking.hourlyRate.toStringAsFixed(2)}')]),
        const Divider(), Row(children: [const Text('Duration'), const Spacer(), Text('$durationHours hour(s)')]),
        const Divider(), Row(children: [const Text('Total', style: TextStyle(fontWeight: FontWeight.bold)), const Spacer(), Text('\$${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]),
      ]))),
      const SizedBox(height: 20), FilledButton(onPressed: _confirm, child: const Text('Continue to payment simulation')),
    ]));
  }

  Future<void> _chooseStart() async {
    final date = await showDatePicker(context: context, initialDate: start, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 90)));
    if (date == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(start));
    if (time == null) return;
    setState(() => start = DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  void _confirm() {
    final booking = BookingService.create(widget.parking, start, start.add(Duration(hours: durationHours)));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BookingConfirmationScreen(booking: booking)));
  }
}
