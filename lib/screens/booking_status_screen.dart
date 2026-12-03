import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';
import 'flight_itinerary_screen.dart';

class BookingStatusScreen extends StatefulWidget {
  final List<BookingOrder> orders;
  final bool isLoggedIn;
  final ValueChanged<String> onConfirmPayment;

  const BookingStatusScreen({
    super.key,
    required this.orders,
    required this.isLoggedIn,
    required this.onConfirmPayment,
  });

  @override
  State<BookingStatusScreen> createState() => _BookingStatusScreenState();
}

class _BookingStatusScreenState extends State<BookingStatusScreen> {
  String _filterStatus = 'ALL';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.orders.where((o) {
      if (_filterStatus == 'ALL') return true;
      return o.status == _filterStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Status Pemesanan')),
      body: Column(
        children: [
          Container(
            color: AppColors.cardWhite,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStatusChip('Semua', 'ALL'),
                  const SizedBox(width: 8),
                  _buildStatusChip('Menunggu Bayar', 'PENDING'),
                  const SizedBox(width: 8),
                  _buildStatusChip('E-Tiket Terbit', 'ISSUED'),
                  const SizedBox(width: 8),
                  _buildStatusChip('Dibatalkan', 'CANCELLED'),
                ],
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: const BoxDecoration(
                              color: AppColors.softGoldBg,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.airplane_ticket_outlined,
                              size: 42,
                              color: AppColors.primaryGoldDark,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Belum Ada Pemesanan',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            widget.isLoggedIn
                                ? 'Anda belum memiliki riwayat pemesanan tiket pesawat. Silakan cari dan pesan tiket melalui tab Beranda.'
                                : 'Silakan masuk ke akun Anda atau buat pemesanan baru melalui tab Beranda.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final order = filtered[index];
                      final isIssued = order.status == 'ISSUED';
                      final isCancelled = order.status == 'CANCELLED';

                      Color badgeBg = AppColors.warningAmber.withValues(alpha: 0.15);
                      Color badgeText = AppColors.warningAmber;
                      String badgeLabel = 'Menunggu Pembayaran';

                      if (isIssued) {
                        badgeBg = AppColors.successGreen.withValues(alpha: 0.12);
                        badgeText = AppColors.successGreen;
                        badgeLabel = 'E-Tiket Terbit';
                      } else if (isCancelled) {
                        badgeBg = AppColors.dangerRed.withValues(alpha: 0.12);
                        badgeText = AppColors.dangerRed;
                        badgeLabel = 'Dibatalkan';
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.borderLight),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Order ID: ${order.orderId}',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: badgeBg,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    badgeLabel,
                                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: badgeText),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  '${order.origin.city} (${order.origin.code})',
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.primaryGoldDark),
                                ),
                                Text(
                                  '${order.destination.city} (${order.destination.code})',
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${order.departDate} • ${order.flight.airline} (${order.flight.flightNumber})',
                              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                            if (order.status == 'PENDING') ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.softGoldBg,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text('Virtual Account Pembayaran',
                                            style: TextStyle(fontSize: 10.5, color: AppColors.textSecondary)),
                                        Text(order.virtualAccount,
                                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                                      ],
                                    ),
                                    IconButton(
                                      onPressed: () {
                                        Clipboard.setData(ClipboardData(text: order.virtualAccount));
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Nomor Virtual Account disalin')),
                                        );
                                      },
                                      icon: const Icon(Icons.copy_rounded, size: 18),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const Divider(height: 22),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Total',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                    Text(
                                      formatRupiah(order.totalAmount),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                                if (isIssued)
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => FlightItineraryScreen(order: order),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.darkSurface,
                                      foregroundColor: AppColors.primaryGold,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    icon: const Icon(Icons.qr_code_2_rounded, size: 18),
                                    label: const Text('Lihat Flight Itinerary',
                                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                  )
                                else if (order.status == 'PENDING')
                                  ElevatedButton(
                                    onPressed: () {
                                      widget.onConfirmPayment(order.orderId);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                            content: Text('Pembayaran berhasil dikonfirmasi! E-Tiket diterbitkan.')),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryGold,
                                      foregroundColor: AppColors.textPrimary,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    child: const Text('Simulasi Bayar',
                                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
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

  Widget _buildStatusChip(String label, String value) {
    final active = _filterStatus == value;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      selectedColor: AppColors.primaryGold,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: active ? AppColors.textPrimary : AppColors.textSecondary,
      ),
      onSelected: (_) => setState(() => _filterStatus = value),
    );
  }
}