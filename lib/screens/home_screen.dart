import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';
import 'flight_search_results_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isLoggedIn;
  final bool isAdmin;
  final String userName;
  final String userEmail;
  final VoidCallback onOpenAccount;
  final Function(BookingOrder) onBookingCreated;

  const HomeScreen({
    super.key,
    required this.isLoggedIn,
    required this.isAdmin,
    required this.userName,
    required this.userEmail,
    required this.onOpenAccount,
    required this.onBookingCreated,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Airport _origin = kAirports[0];
  Airport _destination = kAirports[1];
  final String _departDate = '18 Agustus 2026';
  int _passengerCount = 2;
  String _cabinClass = 'Ekonomi';

  void _swapAirports() {
    setState(() {
      final temp = _origin;
      _origin = _destination;
      _destination = temp;
    });
  }

  void _pickAirport(bool isOrigin) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isOrigin ? 'Pilih Bandara Keberangkatan' : 'Pilih Bandara Tujuan',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...kAirports.map((airport) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.softGoldBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      airport.code,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryGoldDark,
                      ),
                    ),
                  ),
                  title: Text(airport.city, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                  subtitle: Text(airport.name, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  onTap: () {
                    setState(() {
                      if (isOrigin) {
                        _origin = airport;
                      } else {
                        _destination = airport;
                      }
                    });
                    Navigator.pop(ctx);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _pickPassengersAndClass() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Penumpang & Kelas Kabin',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dewasa', style: TextStyle(fontWeight: FontWeight.w600)),
                          Text('Usia 12 tahun ke atas', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _passengerCount > 1
                                ? () {
                                    setModalState(() => _passengerCount--);
                                    setState(() {});
                                  }
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('$_passengerCount', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                          IconButton(
                            onPressed: _passengerCount < 6
                                ? () {
                                    setModalState(() => _passengerCount++);
                                    setState(() {});
                                  }
                                : null,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Text('Kelas Penerbangan', style: TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: ['Ekonomi', 'Bisnis', 'First Class'].map((cls) {
                      final selected = _cabinClass == cls;
                      return ChoiceChip(
                        label: Text(cls),
                        selected: selected,
                        selectedColor: AppColors.primaryGold,
                        labelStyle: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: selected ? AppColors.textPrimary : AppColors.textSecondary,
                        ),
                        onSelected: (_) {
                          setModalState(() => _cabinClass = cls);
                          setState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryGold,
                        foregroundColor: AppColors.textPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Terapkan', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _startFlightSearch() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FlightSearchResultsScreen(
          origin: _origin,
          destination: _destination,
          departDate: _departDate,
          returnDate: '',
          isRoundTrip: false,
          passengerCount: _passengerCount,
          cabinClass: _cabinClass,
          userName: widget.userName,
          userEmail: widget.userEmail,
          onBookingCompleted: widget.onBookingCreated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0E0E0E), Color(0xFF231D10), Color(0xFF141414)],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.flight_takeoff_rounded, color: AppColors.primaryGold, size: 16),
                              SizedBox(width: 6),
                              Text(
                                'Layanan Tiket Pesawat',
                                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: widget.onOpenAccount,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: widget.isLoggedIn ? Colors.white12 : AppColors.primaryGold,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  widget.isAdmin
                                      ? Icons.admin_panel_settings
                                      : (widget.isLoggedIn ? Icons.account_circle : Icons.login_rounded),
                                  size: 16,
                                  color: widget.isLoggedIn ? AppColors.primaryGold : AppColors.textPrimary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  widget.isLoggedIn ? widget.userName.split(' ').first : 'Masuk',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: widget.isLoggedIn ? Colors.white : AppColors.textPrimary,
                                  ),
                                ),
                                if (widget.isAdmin) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryGold,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Text(
                                      'ADMIN',
                                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                          color: Colors.white,
                        ),
                        children: const [
                          TextSpan(text: 'Jelajahi '),
                          TextSpan(
                            text: 'Destinasi Impian\n',
                            style: TextStyle(color: AppColors.primaryGold),
                          ),
                          TextSpan(text: 'Tanpa Batasan'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.only(left: 10),
                      decoration: const BoxDecoration(
                        border: Border(left: BorderSide(color: AppColors.primaryGold, width: 2.5)),
                      ),
                      child: const Text(
                        'Eksplorasi ribuan destinasi eksotis dari maskapai pilihan. Rencanakan perjalanan berkesan Anda hari ini.',
                        style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.5),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // KARTU PENCARIAN PENERBANGAN (SEKALI JALAN)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.darkCard,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Pilihan Destinasi Kamu',
                            style: TextStyle(
                              color: AppColors.primaryGold,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // BAR PENUMPANG & KELAS
                          InkWell(
                            onTap: _pickPassengersAndClass,
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.people_outline, color: AppColors.primaryGold, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    '$_passengerCount Dewasa  •  $_cabinClass',
                                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                                  ),
                                  const Spacer(),
                                  const Icon(Icons.keyboard_arrow_down, color: Colors.white54, size: 18),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // BANDARA ASAL & TUJUAN + TOMBOL SWAP
                          Stack(
                            alignment: Alignment.centerRight,
                            children: [
                              Column(
                                children: [
                                  _buildAirportField('Dari', _origin, () => _pickAirport(true)),
                                  const SizedBox(height: 8),
                                  _buildAirportField('Ke', _destination, () => _pickAirport(false)),
                                ],
                              ),
                              Positioned(
                                right: 14,
                                child: GestureDetector(
                                  onTap: _swapAirports,
                                  child: Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: AppColors.darkSurface,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.primaryGold, width: 1.5),
                                    ),
                                    child: const Icon(Icons.swap_vert_rounded, color: AppColors.primaryGold, size: 20),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          // TANGGAL KEBERANGKATAN
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                            decoration: BoxDecoration(
                              color: AppColors.cardWhite,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Tanggal Keberangkatan', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.primaryGoldDark),
                                    const SizedBox(width: 8),
                                    Text(
                                      _departDate,
                                      style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),

                          // TOMBOL CARI TIKET
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _startFlightSearch,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryGold,
                                foregroundColor: AppColors.textPrimary,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                elevation: 0,
                              ),
                              icon: const Icon(Icons.search_rounded, size: 20),
                              label: const Text(
                                'Cari Tiket Pesawat',
                                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // KEUNGGULAN LAYANAN
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(width: 18, height: 4, decoration: BoxDecoration(color: AppColors.primaryGold, borderRadius: BorderRadius.circular(2))),
                    const SizedBox(width: 5),
                    Container(width: 8, height: 4, decoration: BoxDecoration(color: AppColors.textPrimary, borderRadius: BorderRadius.circular(2))),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Mengapa Memilih Layanan Kami?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Perjalanan lebih mudah, nyaman, dan terpercaya dengan dukungan pemesanan praktis serta layanan siaga 24/7.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isSmall = constraints.maxWidth < 340;
                    return GridView.count(
                      crossAxisCount: isSmall ? 1 : 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: isSmall ? 2.4 : 1.05,
                      children: const [
                        _FeatureCard(
                          icon: Icons.event_note_rounded,
                          title: 'Perencanaan Ahli',
                          desc: 'Tim berpengalaman siap siaga 24/7 memastikan setiap detail terorganisir.',
                        ),
                        _FeatureCard(
                          icon: Icons.handshake_outlined,
                          title: 'Harga & Mitra',
                          desc: 'Akses jaringan maskapai & hotel terpercaya dengan tarif eksklusif.',
                        ),
                        _FeatureCard(
                          icon: Icons.auto_awesome_outlined,
                          title: 'Personalisasi',
                          desc: 'Merancang perjalanan sesuai minat untuk pengalaman berkesan.',
                        ),
                        _FeatureCard(
                          icon: Icons.person_pin_circle_outlined,
                          title: 'Fokus Pada Anda',
                          desc: 'Semua kerumitan logistik ditangani agar Anda bebas bersantai.',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),

          // MITRA PERUSAHAAN (AUTO-SCROLL MARQUEE + ICON ASSET)
          const _PartnerMarqueeSection(),
        ],
      ),
    );
  }

  Widget _buildAirportField(String label, Airport airport, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
            const SizedBox(height: 1),
            Text(
              '${airport.city} (${airport.code})',
              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            Text(
              airport.name,
              style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _FeatureCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.softGoldBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryGoldDark, size: 20),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              desc,
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, height: 1.35),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerItem {
  final String assetPath;

  const _PartnerItem({required this.assetPath});
}

class _PartnerMarqueeSection extends StatefulWidget {
  const _PartnerMarqueeSection();

  @override
  State<_PartnerMarqueeSection> createState() => _PartnerMarqueeSectionState();
}

class _PartnerMarqueeSectionState extends State<_PartnerMarqueeSection> {
  late final ScrollController _scrollController;
  bool _isDisposed = false;

  static final List<_PartnerItem> _partners = List.generate(
    33,
    (index) => _PartnerItem(assetPath: 'assets/g${index + 1}.png'),
  );

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _startAutoScroll());
  }

  Future<void> _startAutoScroll() async {
    while (!_isDisposed && mounted) {
      await Future.delayed(const Duration(milliseconds: 30));
      if (_isDisposed || !mounted || !_scrollController.hasClients) break;

      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.offset;

      if (currentScroll >= maxScroll) {
        _scrollController.jumpTo(0);
      } else {
        _scrollController.jumpTo(currentScroll + 1.0);
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loopedList = [..._partners, ..._partners];

    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(vertical: 20),
      color: AppColors.darkSurface,
      child: Column(
        children: [
          const Text(
            'Dipercaya oleh Ratusan Perusahaan',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 56,
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: loopedList.length,
              itemBuilder: (context, index) {
                return _PartnerBadge(partner: loopedList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerBadge extends StatelessWidget {
  final _PartnerItem partner;
  const _PartnerBadge({required this.partner});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 96,
      height: 56,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Image.asset(
          partner.assetPath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.business_rounded,
              size: 22,
              color: AppColors.primaryGoldDark,
            );
          },
        ),
      ),
    );
  }
}