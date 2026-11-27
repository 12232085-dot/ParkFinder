import 'package:flutter/material.dart';
import '../data/parking_repository.dart';
import '../models/parking.dart';
import '../theme/app_theme.dart';
import 'parking_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();
  bool availableOnly = false;

  List<Parking> get filtered => ParkingRepository.items.where((p) {
    final matches = '${p.name} ${p.area}'.toLowerCase().contains(search.text.toLowerCase());
    return matches && (!availableOnly || p.available > 0);
  }).toList()..sort((a,b) => a.hourlyRate.compareTo(b.hourlyRate));

  @override
  void dispose() { search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ParkFinder', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: const Icon(Icons.local_parking, color: AppTheme.blue),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined))]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(
          color: AppTheme.navy, borderRadius: BorderRadius.circular(22)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Find your parking spot', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 8), Text('Find. Compare. Reserve. Park.', style: TextStyle(color: Colors.white70)),
          ])),
        const SizedBox(height: 16),
        TextField(controller: search, onChanged: (_) => setState(() {}),
          decoration: InputDecoration(hintText: 'Search area or parking...', prefixIcon: const Icon(Icons.search),
            filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none))),
        const SizedBox(height: 8),
        SwitchListTile(value: availableOnly, onChanged: (v) => setState(() => availableOnly = v),
          title: const Text('Show available parking only'), contentPadding: EdgeInsets.zero),
        const Row(children: [Text('Parking options', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Spacer(), Text('Lowest price first', style: TextStyle(color: Colors.grey))]),
        const SizedBox(height: 10),
        ...filtered.map((p) => _card(p)),
        if (filtered.isEmpty) const Padding(padding: EdgeInsets.all(30), child: Text('No parking found for your search.')),
      ]),
    );
  }

  Widget _card(Parking p) => Card(margin: const EdgeInsets.only(bottom: 12), child: Padding(padding: const EdgeInsets.all(15), child: Column(children: [
    Row(children: [
      Container(width: 56, height: 56, decoration: BoxDecoration(color: AppTheme.pale, borderRadius: BorderRadius.circular(14)),
        child: const Icon(Icons.local_parking, color: AppTheme.blue, size: 30)),
      const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)), Text(p.area, style: const TextStyle(color: Colors.grey)),
      ])),
      Text('\$${p.hourlyRate.toStringAsFixed(2)}/hr', style: const TextStyle(color: AppTheme.blue, fontWeight: FontWeight.bold)),
    ]),
    const SizedBox(height: 12),
    Row(children: [const Icon(Icons.check_circle, color: AppTheme.green, size: 18), const SizedBox(width: 5),
      Text('${p.available} spaces available'), const Spacer(), const Icon(Icons.location_on_outlined, size: 18), Text('${p.distanceKm} km')]),
    const SizedBox(height: 10), SizedBox(width: double.infinity, child: FilledButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ParkingDetailsScreen(parking: p))), child: const Text('View details & reserve'))),
  ])));
}
