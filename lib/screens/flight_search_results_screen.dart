import 'package:material_ui/material_ui.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';
import 'flight_detail_passenger_screen.dart';

class FlightSearchResultsScreen extends StatefulWidget {
  final Airport origin;
  final Airport destination;
  final String departDate;
  final String returnDate;
  final bool isRoundTrip;
  final int passengerCount;
  final String cabinClass;
  final String userName;
  final String userEmail;
  final Function(BookingOrder) onBookingCompleted;

  const FlightSearchResultsScreen({
    super.key,
    required this.origin,
    required this.destination,
    required this.departDate,
    required this.returnDate,
    required this.isRoundTrip,
    required this.passengerCount,
    required this.cabinClass,
    required this.userName,
    required this.userEmail,
    required this.onBookingCompleted,
  });

  @override
  State<FlightSearchResultsScreen> createState() => _FlightSearchResultsScreenState();
}

class _FlightSearchResultsScreenState extends State<FlightSearchResultsScreen> {
  String _selectedFilter = 'Rekomendasi';

  List<FlightOption> get _filteredFlights {
    final list = List<FlightOption>.from(kSampleFlights);
    if (_selectedFilter == 'Termurah') {
      list.sort((a, b) => a.pricePerPax.compareTo(b.pricePerPax));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${widget.origin.code} → ${widget.destination.code}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            Text(
              '${widget.departDate} • ${widget.passengerCount} Dewasa • ${widget.cabinClass}',
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.cardWhite,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Rekomendasi', 'Termurah', 'Langsung'].map((filter) {
                  final active = _selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: active,
                      selectedColor: AppColors.primaryGold,
                      labelStyle: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: active ? AppColors.textPrimary : AppColors.textSecondary,
                      ),
                      onSelected: (_) => setState(() => _selectedFilter = filter),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredFlights.length,
              itemBuilder: (context, index) {
                final flight = _filteredFlights[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.cardWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: flight.isRecommended ? AppColors.primaryGold : AppColors.borderLight,
                      width: flight.isRecommended ? 1.5 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColors.softGoldBg,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.flight_rounded, size: 18, color: AppColors.primaryGoldDark),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(flight.airline, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                                  Text(flight.flightNumber, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                ],
                              ),
                            ],
                          ),
                          if (flight.isRecommended)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.softGoldBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'Rekomendasi',
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.primaryGoldDark),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(flight.departureTime, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                              Text(widget.origin.code, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            ],
                          ),
                          Column(
                            children: [
                              Text(flight.duration, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                              const SizedBox(height: 4),
                              Container(width: 72, height: 1.5, color: AppColors.borderLight),
                              const SizedBox(height: 4),
                              Text(flight.transitInfo, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.successGreen)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(flight.arrivalTime, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                              Text(widget.destination.code, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                            ],
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                formatRupiah(flight.pricePerPax),
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                              ),
                              const Text('/ penumpang', style: TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => FlightDetailPassengerScreen(
                                    origin: widget.origin,
                                    destination: widget.destination,
                                    departDate: widget.departDate,
                                    returnDate: widget.returnDate,
                                    isRoundTrip: widget.isRoundTrip,
                                    flight: flight,
                                    passengerCount: widget.passengerCount,
                                    cabinClass: widget.cabinClass,
                                    userName: widget.userName,
                                    userEmail: widget.userEmail,
                                    onConfirmOrder: (order) {
                                      widget.onBookingCompleted(order);
                                      Navigator.of(context).popUntil((route) => route.isFirst);
                                    },
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryGold,
                              foregroundColor: AppColors.textPrimary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text('Pilih', style: TextStyle(fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}