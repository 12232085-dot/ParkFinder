# ParkFinder – Smart Parking MVP

**Find. Compare. Reserve. Park.**

ParkFinder is a Flutter mobile app MVP for discovering parking locations in Lebanon, comparing prices and availability, and creating reservations.

## Implemented in this MVP
- Navigation between Home, Bookings, and Profile
- Search parking by name or area
- Filter available parking
- Sort parking options by hourly price
- Parking details screen
- Reservation date/time selection
- Reservation duration and total price calculation
- Booking confirmation screen
- Local in-memory booking list
- QR-token placeholder generated for each booking

## Planned next integrations
- Firebase Authentication
- Cloud Firestore
- Google Maps and location
- QR code rendering and scanner
- Owner dashboard and parking management
- Push notifications
- Payment simulation screen
- Booking conflict validation backed by Firestore

## Important
Current parking records and bookings are local demo data and are not yet persisted or synced. Firebase setup is the next development milestone.

## Run
1. Create Flutter project: `flutter create parkfinder`
2. Copy this package's `lib` folder and `pubspec.yaml` into the new project, replacing existing files.
3. Run `flutter pub get`
4. Start an emulator or connect Android device.
5. Run `flutter run`
