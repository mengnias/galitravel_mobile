import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';

class FlightDetailPassengerScreen extends StatefulWidget {
  final Airport origin;
  final Airport destination;
  final String departDate;
  final String returnDate;
  final bool isRoundTrip;
  final FlightOption flight;
  final int passengerCount;
  final String cabinClass;
  final String userName;
  final String userEmail;
  final Function(BookingOrder) onConfirmOrder;

  const FlightDetailPassengerScreen({
    super.key,
    required this.origin,
    required this.destination,
    required this.departDate,
    required this.returnDate,
    required this.isRoundTrip,
    required this.flight,
    required this.passengerCount,
    required this.cabinClass,
    required this.userName,
    required this.userEmail,
    required this.onConfirmOrder,
  });

  @override
  State<FlightDetailPassengerScreen> createState() => _FlightDetailPassengerScreenState();
}

class _FlightDetailPassengerScreenState extends State<FlightDetailPassengerScreen> {
  late final TextEditingController _contactNameController;
  late final TextEditingController _contactEmailController;
  final _contactPhoneController = TextEditingController();
  late List<PassengerData> _passengers;
  bool _extraInsurance = true;

  @override
  void initState() {
    super.initState();
    _contactNameController = TextEditingController(text: widget.userName);
    _contactEmailController = TextEditingController(text: widget.userEmail);
    _passengers = List.generate(
      widget.passengerCount,
      (i) => PassengerData(
        title: i == 0 ? 'Tuan' : 'Nyonya',
        fullName: (i == 0 && widget.userName.isNotEmpty) ? widget.userName : '',
        idNumber: '',
      ),
    );
  }

  @override
  void dispose() {
    _contactNameController.dispose();
    _contactEmailController.dispose();
    _contactPhoneController.dispose();
    super.dispose();
  }

  int get _totalPrice {
    final base = widget.flight.pricePerPax * widget.passengerCount;
    final insurance = _extraInsurance ? (95000 * widget.passengerCount) : 0;
    return base + insurance;
  }

  void _submitOrder() {
    final name = _contactNameController.text.trim();
    final email = _contactEmailController.text.trim();
    final phone = _contactPhoneController.text.trim();

    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama lengkap dan alamat email pemesan wajib diisi.')),
      );
      return;
    }

    // Pastikan nama penumpang terisi default jika dibiarkan kosong
    for (int i = 0; i < _passengers.length; i++) {
      if (_passengers[i].fullName.trim().isEmpty) {
        _passengers[i].fullName = i == 0 ? name : 'Penumpang ${i + 1}';
      }
      if (_passengers[i].idNumber.trim().isEmpty) {
        _passengers[i].idNumber = 'ID-${1000 + i}';
      }
    }

    final newOrder = BookingOrder(
      bookingCode: 'BN${DateTime.now().millisecond.toString().padLeft(3, '0')}X',
      orderId: 'INV-2026-${DateTime.now().second.toString().padLeft(4, '0')}',
      customerName: name,
      customerEmail: email,
      customerPhone: phone.isEmpty ? '-' : phone,
      origin: widget.origin,
      destination: widget.destination,
      departDate: widget.departDate,
      returnDate: widget.returnDate,
      isRoundTrip: widget.isRoundTrip,
      flight: widget.flight,
      cabinClass: widget.cabinClass,
      passengers: _passengers,
      totalAmount: _totalPrice,
      status: 'PENDING',
      virtualAccount: '8801928374659988',
    );
    widget.onConfirmOrder(newOrder);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail & Data Penumpang')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.origin.city} (${widget.origin.code}) → ${widget.destination.city} (${widget.destination.code})',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${widget.flight.airline} (${widget.flight.flightNumber}) • ${widget.cabinClass}',
                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.departDate} • ${widget.flight.departureTime} - ${widget.flight.arrivalTime} (${widget.flight.duration})',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  const Divider(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.luggage_outlined, size: 16, color: AppColors.primaryGoldDark),
                      const SizedBox(width: 6),
                      Text(widget.flight.baggage, style: const TextStyle(fontSize: 11.5)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.apartment_outlined, size: 16, color: AppColors.primaryGoldDark),
                      const SizedBox(width: 6),
                      Text(widget.flight.terminal, style: const TextStyle(fontSize: 11.5)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text('Data Pemesan (Untuk E-Tiket)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _contactNameController,
                    decoration: const InputDecoration(labelText: 'Nama Lengkap Pemesan', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _contactEmailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Alamat Email', border: OutlineInputBorder()),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _contactPhoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Nomor WhatsApp / Telepon',
                      hintText: 'Contoh: 081234567890',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text('Detail Penumpang', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            const SizedBox(height: 8),
            ...List.generate(_passengers.length, (idx) {
              final pax = _passengers[idx];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Penumpang ${idx + 1} (Dewasa)', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: pax.title,
                      decoration: const InputDecoration(labelText: 'Titel', border: OutlineInputBorder()),
                      items: ['Tuan', 'Nyonya', 'Nona'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                      onChanged: (val) => setState(() => pax.title = val ?? 'Tuan'),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: pax.fullName,
                      decoration: const InputDecoration(
                        labelText: 'Nama Lengkap Sesuai Paspor/KTP',
                        hintText: 'Masukkan nama penumpang',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) => pax.fullName = val,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: pax.idNumber,
                      decoration: const InputDecoration(
                        labelText: 'Nomor Paspor / NIK',
                        hintText: 'Masukkan nomor identitas',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (val) => pax.idNumber = val,
                    ),
                  ],
                ),
              );
            }),
            Container(
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: SwitchListTile(
                activeColor: AppColors.primaryGoldDark,
                title: const Text('Asuransi Perjalanan Lengkap', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                subtitle: const Text('Perlindungan keterlambatan & pembatalan (+Rp 95.000/pax)', style: TextStyle(fontSize: 11.5)),
                value: _extraInsurance,
                onChanged: (val) => setState(() => _extraInsurance = val),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        decoration: const BoxDecoration(
          color: AppColors.cardWhite,
          border: Border(top: BorderSide(color: AppColors.borderLight)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Total Pembayaran', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                Text(
                  formatRupiah(_totalPrice),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _submitOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGold,
                foregroundColor: AppColors.textPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Lanjut Pembayaran', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
          ],
        ),
      ),
    );
  }
}