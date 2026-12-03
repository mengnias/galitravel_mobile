import '../models/booking_models.dart';

const List<Airport> kAirports = [
  Airport(code: 'CGK', city: 'Jakarta', name: 'Bandara Internasional Soekarno-Hatta'),
  Airport(code: 'SIN', city: 'Singapore', name: 'Bandara Internasional Changi'),
  Airport(code: 'DPS', city: 'Denpasar - Bali', name: 'Bandara Internasional I Gusti Ngurah Rai'),
  Airport(code: 'SUB', city: 'Surabaya', name: 'Bandara Internasional Juanda'),
  Airport(code: 'KUL', city: 'Kuala Lumpur', name: 'Bandara Internasional Kuala Lumpur'),
  Airport(code: 'HND', city: 'Tokyo', name: 'Bandara Internasional Haneda'),
];

const List<FlightOption> kSampleFlights = [
  FlightOption(
    id: 'FL-1',
    airline: 'Garuda Indonesia',
    flightNumber: 'GA-824',
    departureTime: '08:30',
    arrivalTime: '11:15',
    duration: '1j 45m',
    transitInfo: 'Langsung',
    pricePerPax: 2150000,
    baggage: '30 kg Bagasi + 7 kg Kabin',
    terminal: 'Terminal 3 Internasional',
    isRecommended: true,
  ),
  FlightOption(
    id: 'FL-2',
    airline: 'Singapore Airlines',
    flightNumber: 'SQ-953',
    departureTime: '10:15',
    arrivalTime: '13:00',
    duration: '1j 45m',
    transitInfo: 'Langsung',
    pricePerPax: 2680000,
    baggage: '30 kg Bagasi + 7 kg Kabin',
    terminal: 'Terminal 3 Internasional',
  ),
  FlightOption(
    id: 'FL-3',
    airline: 'Batik Air',
    flightNumber: 'ID-7151',
    departureTime: '14:20',
    arrivalTime: '17:10',
    duration: '1j 50m',
    transitInfo: 'Langsung',
    pricePerPax: 1490000,
    baggage: '20 kg Bagasi + 7 kg Kabin',
    terminal: 'Terminal 2F Internasional',
  ),
];

List<BookingOrder> getInitialDummyOrders() {
  return [
    BookingOrder(
      bookingCode: 'XK92LM',
      orderId: 'INV-20260818-001',
      customerName: 'Budi Santoso',
      customerEmail: 'budi.santoso@corporate.id',
      customerPhone: '081234567890',
      origin: kAirports[0],
      destination: kAirports[1],
      departDate: '18 Agustus 2026',
      returnDate: '20 Agustus 2026',
      isRoundTrip: true,
      flight: kSampleFlights[0],
      cabinClass: 'Ekonomi',
      passengers: [
        PassengerData(title: 'Tuan', fullName: 'Budi Santoso', idNumber: 'E4829104'),
        PassengerData(title: 'Nyonya', fullName: 'Siti Rahmawati', idNumber: 'E4829105'),
      ],
      totalAmount: 4300000,
      status: 'ISSUED',
      virtualAccount: '8801928374651234',
    ),
    BookingOrder(
      bookingCode: 'TR74PQ',
      orderId: 'INV-20260905-002',
      customerName: 'Andi Wijaya',
      customerEmail: 'andi.wijaya@perhutani.co.id',
      customerPhone: '081399887766',
      origin: kAirports[0],
      destination: kAirports[2],
      departDate: '05 September 2026',
      returnDate: '',
      isRoundTrip: false,
      flight: kSampleFlights[2],
      cabinClass: 'Ekonomi',
      passengers: [
        PassengerData(title: 'Tuan', fullName: 'Andi Wijaya', idNumber: '3174012809900002'),
      ],
      totalAmount: 1490000,
      status: 'PENDING',
      virtualAccount: '8801928399001122',
    ),
    BookingOrder(
      bookingCode: 'SG55MN',
      orderId: 'INV-20260912-003',
      customerName: 'Rina Kusuma',
      customerEmail: 'rina.kusuma@telkom.co.id',
      customerPhone: '081122334455',
      origin: kAirports[0],
      destination: kAirports[5],
      departDate: '12 September 2026',
      returnDate: '18 September 2026',
      isRoundTrip: true,
      flight: kSampleFlights[1],
      cabinClass: 'Bisnis',
      passengers: [
        PassengerData(title: 'Nyonya', fullName: 'Rina Kusuma', idNumber: 'C9928112'),
      ],
      totalAmount: 5360000,
      status: 'PENDING',
      virtualAccount: '8801928355443322',
    ),
  ];
}

String formatRupiah(int amount) {
  final str = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
    buffer.write(str[i]);
  }
  return 'Rp $buffer';
}

List<AppUser> getInitialDummyUsers() {
  return [
    AppUser(
      id: 'USR-001',
      name: 'Admin Operasional',
      email: 'admin@travel.id',
      password: 'admin123',
      phone: '082225259256',
      isAdmin: true,
      createdAt: '01 Agu 2026',
    ),
    AppUser(
      id: 'USR-002',
      name: 'Budi Santoso',
      email: 'budi.santoso@corporate.id',
      password: 'password123',
      phone: '081234567890',
      isAdmin: false,
      createdAt: '10 Agu 2026',
    ),
    AppUser(
      id: 'USR-003',
      name: 'Rina Kusuma',
      email: 'rina.kusuma@telkom.co.id',
      password: 'password123',
      phone: '081122334455',
      isAdmin: false,
      createdAt: '15 Agu 2026',
    ),
  ];
}