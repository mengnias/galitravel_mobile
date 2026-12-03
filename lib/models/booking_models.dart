class Airport {
  final String code;
  final String city;
  final String name;

  const Airport({required this.code, required this.city, required this.name});
}

class FlightOption {
  final String id;
  final String airline;
  final String flightNumber;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final String transitInfo;
  final int pricePerPax;
  final String baggage;
  final String terminal;
  final bool isRecommended;

  const FlightOption({
    required this.id,
    required this.airline,
    required this.flightNumber,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.transitInfo,
    required this.pricePerPax,
    required this.baggage,
    required this.terminal,
    this.isRecommended = false,
  });
}

class PassengerData {
  String title;
  String fullName;
  String idNumber;
  String nationality;

  PassengerData({
    this.title = 'Tuan',
    this.fullName = '',
    this.idNumber = '',
    this.nationality = 'Indonesia',
  });
}

class BookingOrder {
  final String bookingCode;
  final String orderId;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final Airport origin;
  final Airport destination;
  final String departDate;
  final String returnDate;
  final bool isRoundTrip;
  final FlightOption flight;
  final String cabinClass;
  final List<PassengerData> passengers;
  final int totalAmount;
  String status; // 'PENDING', 'ISSUED', 'CANCELLED'
  final String virtualAccount;

  BookingOrder({
    required this.bookingCode,
    required this.orderId,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.origin,
    required this.destination,
    required this.departDate,
    required this.returnDate,
    required this.isRoundTrip,
    required this.flight,
    required this.cabinClass,
    required this.passengers,
    required this.totalAmount,
    required this.status,
    required this.virtualAccount,
  });
}

class AppUser {
  final String id;
  final String name;
  final String email;
  final String password;
  final String phone;
  final bool isAdmin;
  final String createdAt;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    this.isAdmin = false,
    required this.createdAt,
  });
}