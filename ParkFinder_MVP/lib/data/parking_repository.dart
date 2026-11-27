import '../models/parking.dart';

class ParkingRepository {
  // Temporary local data. Firebase Firestore will replace this repository after setup.
  static const items = <Parking>[
    Parking(id: 'p1', name: 'Hamra Central Parking', area: 'Hamra, Beirut',
      address: 'Hamra Street, Beirut', description: 'Convenient parking near shops, restaurants and universities.',
      hourlyRate: 2.50, distanceKm: 0.8, capacity: 40, available: 12, covered: true),
    Parking(id: 'p2', name: 'Downtown Beirut Parking', area: 'Downtown, Beirut',
      address: 'Downtown Beirut', description: 'Central parking close to Beirut Souks and the waterfront.',
      hourlyRate: 3.00, distanceKm: 1.5, capacity: 30, available: 8, covered: true),
    Parking(id: 'p3', name: 'ABC Verdun Parking', area: 'Verdun, Beirut',
      address: 'Verdun, Beirut', description: 'Parking access near shopping and entertainment.',
      hourlyRate: 2.00, distanceKm: 2.1, capacity: 60, available: 20, covered: true),
    Parking(id: 'p4', name: 'Mar Mikhael Parking', area: 'Mar Mikhael, Beirut',
      address: 'Mar Mikhael, Beirut', description: 'Parking for the Mar Mikhael dining and nightlife area.',
      hourlyRate: 1.75, distanceKm: 3.2, capacity: 25, available: 6),
    Parking(id: 'p5', name: 'Jounieh Waterfront Parking', area: 'Jounieh',
      address: 'Jounieh Waterfront', description: 'Easy access to the waterfront and nearby attractions.',
      hourlyRate: 2.25, distanceKm: 12.0, capacity: 50, available: 15, covered: false),
  ];
}
