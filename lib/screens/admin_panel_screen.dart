import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';
import 'flight_itinerary_screen.dart';

class AdminPanelScreen extends StatefulWidget {
  final List<BookingOrder> orders;
  final List<AppUser> users;
  final Function(String orderId, String newStatus) onUpdateStatus;
  final Function(String orderId) onDeleteOrder;
  final Function(AppUser newUser) onAddUser;
  final Function(String userId) onDeleteUser;

  const AdminPanelScreen({
    super.key,
    required this.orders,
    required this.users,
    required this.onUpdateStatus,
    required this.onDeleteOrder,
    required this.onAddUser,
    required this.onDeleteUser,
  });

  @override
  State<AdminPanelScreen> createState() => _AdminPanelScreenState();
}

class _AdminPanelScreenState extends State<AdminPanelScreen> {
  int _activeTab = 0; // 0: Data Pemesanan, 1: Kelola User
  String _searchQuery = '';
  String _statusFilter = 'ALL';

  int get _totalRevenue => widget.orders
      .where((o) => o.status == 'ISSUED')
      .fold(0, (sum, item) => sum + item.totalAmount);

  int get _pendingCount => widget.orders.where((o) => o.status == 'PENDING').length;
  int get _issuedCount => widget.orders.where((o) => o.status == 'ISSUED').length;

  List<BookingOrder> get _filteredOrders {
    return widget.orders.where((o) {
      final matchesStatus = _statusFilter == 'ALL' || o.status == _statusFilter;
      final q = _searchQuery.toLowerCase();
      final matchesQuery = q.isEmpty ||
          o.bookingCode.toLowerCase().contains(q) ||
          o.orderId.toLowerCase().contains(q) ||
          o.customerName.toLowerCase().contains(q) ||
          o.origin.code.toLowerCase().contains(q) ||
          o.destination.code.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }

  void _showAddUserModal() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final passCtrl = TextEditingController(text: 'user123');
    bool isAdminRole = false;
    String? errorMsg;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cardWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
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
                    const Text(
                      'Tambah Akun User Baru',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Akun yang dibuat langsung dapat digunakan untuk login di aplikasi.',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                    if (errorMsg != null) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.dangerRed.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          errorMsg!,
                          style: const TextStyle(color: AppColors.dangerRed, fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    TextField(
                      controller: nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nama Lengkap',
                        prefixIcon: Icon(Icons.person_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Alamat Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Nomor Telepon / WhatsApp',
                        prefixIcon: Icon(Icons.phone_outlined),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: passCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Kata Sandi Awal',
                        prefixIcon: Icon(Icons.lock_outline),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text('Pilih Role Akun', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            label: const Center(child: Text('User Corporate')),
                            selected: !isAdminRole,
                            selectedColor: AppColors.primaryGold,
                            onSelected: (_) => setModalState(() => isAdminRole = false),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ChoiceChip(
                            label: const Center(child: Text('Admin Sistem')),
                            selected: isAdminRole,
                            selectedColor: AppColors.darkSurface,
                            labelStyle: TextStyle(
                              color: isAdminRole ? AppColors.primaryGold : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setModalState(() => isAdminRole = true),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final name = nameCtrl.text.trim();
                          final email = emailCtrl.text.trim();
                          final phone = phoneCtrl.text.trim();
                          final pass = passCtrl.text.trim();

                          if (name.isEmpty || email.isEmpty || pass.isEmpty) {
                            setModalState(() => errorMsg = 'Nama, Email, dan Kata Sandi wajib diisi.');
                            return;
                          }

                          final exists = widget.users.any((u) => u.email.toLowerCase() == email.toLowerCase());
                          if (exists) {
                            setModalState(() => errorMsg = 'Email tersebut sudah terdaftar.');
                            return;
                          }

                          final newUser = AppUser(
                            id: 'USR-${(widget.users.length + 1).toString().padLeft(3, '0')}',
                            name: name,
                            email: email,
                            password: pass,
                            phone: phone.isEmpty ? '-' : phone,
                            isAdmin: isAdminRole,
                            createdAt: '03 Des 2026',
                          );

                          widget.onAddUser(newUser);
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('User ${newUser.name} berhasil ditambahkan & siap login!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryGold,
                          foregroundColor: AppColors.textPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.person_add_alt_1_rounded),
                        label: const Text('Simpan & Aktifkan User', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.admin_panel_settings_rounded, color: AppColors.primaryGold, size: 20),
            SizedBox(width: 8),
            Text('Admin Panel', style: TextStyle(color: Colors.white, fontSize: 15.5)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _showAddUserModal,
              style: TextButton.styleFrom(
                backgroundColor: AppColors.primaryGold,
                foregroundColor: AppColors.textPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              icon: const Icon(Icons.person_add_rounded, size: 16),
              label: const Text('Tambah User', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // HEADER RINGKASAN + SWITCH TAB ADMIN
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            decoration: const BoxDecoration(
              color: AppColors.darkSurface,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: Column(
              children: [
                // TAB PEMESANAN vs KELOLA USER
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildAdminTabButton('Data Pemesanan (${widget.orders.length})', 0),
                      ),
                      Expanded(
                        child: _buildAdminTabButton('Kelola User (${widget.users.length})', 1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                if (_activeTab == 0) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Total Pendapatan (Issued)', style: TextStyle(color: Colors.white60, fontSize: 11)),
                            const SizedBox(height: 2),
                            Text(
                              formatRupiah(_totalRevenue),
                              style: const TextStyle(color: AppColors.primaryGold, fontSize: 18, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryGold.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.payments_outlined, color: AppColors.primaryGold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _StatBox(label: 'Total Order', value: '${widget.orders.length}', color: Colors.white)),
                      const SizedBox(width: 8),
                      Expanded(child: _StatBox(label: 'Menunggu Bayar', value: '$_pendingCount', color: AppColors.warningAmber)),
                      const SizedBox(width: 8),
                      Expanded(child: _StatBox(label: 'E-Tiket Terbit', value: '$_issuedCount', color: AppColors.successGreen)),
                    ],
                  ),
                ] else ...[
                  Row(
                    children: [
                      Expanded(
                        child: _StatBox(
                          label: 'Total Akun Terdaftar',
                          value: '${widget.users.length}',
                          color: AppColors.primaryGold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatBox(
                          label: 'Role Admin',
                          value: '${widget.users.where((u) => u.isAdmin).length}',
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _StatBox(
                          label: 'User Corporate',
                          value: '${widget.users.where((u) => !u.isAdmin).length}',
                          color: AppColors.successGreen,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // KONTEN SESUAI TAB
          if (_activeTab == 0) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
              child: TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Cari PNR, Order ID, Nama Pemesan, Rute...',
                  hintStyle: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  filled: true,
                  fillColor: AppColors.cardWhite,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(
                children: [
                  _buildFilterChip('Semua (${widget.orders.length})', 'ALL'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Pending ($_pendingCount)', 'PENDING'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Issued ($_issuedCount)', 'ISSUED'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Cancelled', 'CANCELLED'),
                ],
              ),
            ),
            Expanded(
              child: _filteredOrders.isEmpty
                  ? const Center(
                      child: Text('Tidak ada data pemesanan yang cocok.', style: TextStyle(color: AppColors.textSecondary)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) {
                        final order = _filteredOrders[index];
                        return _AdminOrderCard(
                          order: order,
                          onApproveIssue: () {
                            widget.onUpdateStatus(order.orderId, 'ISSUED');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('E-Tiket untuk ${order.bookingCode} berhasil diterbitkan!')),
                            );
                          },
                          onCancelOrder: () {
                            widget.onUpdateStatus(order.orderId, 'CANCELLED');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Pesanan ${order.orderId} dibatalkan.')),
                            );
                          },
                          onDeleteOrder: () {
                            widget.onDeleteOrder(order.orderId);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Data ${order.orderId} dihapus.')),
                            );
                          },
                        );
                      },
                    ),
            ),
          ] else ...[
            // TAB KELOLA USER
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Daftar Akun Pengguna Aktif',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  ElevatedButton.icon(
                    onPressed: _showAddUserModal,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGold,
                      foregroundColor: AppColors.textPrimary,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('User Baru', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                itemCount: widget.users.length,
                itemBuilder: (context, index) {
                  final u = widget.users[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.cardWhite,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: u.isAdmin ? AppColors.darkSurface : AppColors.softGoldBg,
                          child: Icon(
                            u.isAdmin ? Icons.admin_panel_settings : Icons.person,
                            color: u.isAdmin ? AppColors.primaryGold : AppColors.primaryGoldDark,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      u.name,
                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: u.isAdmin ? AppColors.darkSurface : AppColors.softGoldBg,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      u.isAdmin ? 'ADMIN' : 'USER',
                                      style: TextStyle(
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                        color: u.isAdmin ? AppColors.primaryGold : AppColors.primaryGoldDark,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(u.email, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                              Text(
                                'Telp: ${u.phone} • Pass: ${u.password}',
                                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        if (u.id != 'USR-001')
                          IconButton(
                            onPressed: () {
                              widget.onDeleteUser(u.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Akun ${u.name} dihapus.')),
                              );
                            },
                            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.dangerRed, size: 20),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAdminTabButton(String title, int index) {
    final active = _activeTab == index;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.primaryGold : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? AppColors.textPrimary : Colors.white70,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final active = _statusFilter == value;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      selectedColor: AppColors.primaryGold,
      labelStyle: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        color: active ? AppColors.textPrimary : AppColors.textSecondary,
      ),
      onSelected: (_) => setState(() => _statusFilter = value),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatBox({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _AdminOrderCard extends StatelessWidget {
  final BookingOrder order;
  final VoidCallback onApproveIssue;
  final VoidCallback onCancelOrder;
  final VoidCallback onDeleteOrder;

  const _AdminOrderCard({
    required this.order,
    required this.onApproveIssue,
    required this.onCancelOrder,
    required this.onDeleteOrder,
  });

  @override
  Widget build(BuildContext context) {
    final isIssued = order.status == 'ISSUED';
    final isPending = order.status == 'PENDING';

    Color statusColor = AppColors.dangerRed;
    if (isIssued) statusColor = AppColors.successGreen;
    if (isPending) statusColor = AppColors.warningAmber;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.darkSurface,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'PNR: ${order.bookingCode}',
                      style: const TextStyle(color: AppColors.primaryGold, fontSize: 11, fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(order.orderId, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  order.status,
                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${order.customerName} (${order.passengers.length} Penumpang)',
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
          ),
          Text(
            '${order.customerEmail} • ${order.customerPhone}',
            style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.pageBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${order.origin.code} → ${order.destination.code} (${order.flight.flightNumber})',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                    ),
                    Text(
                      '${order.departDate} • ${order.cabinClass}',
                      style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                    ),
                  ],
                ),
                Text(
                  formatRupiah(order.totalAmount),
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (isPending) ...[
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onApproveIssue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.successGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.check_circle_outline, size: 16),
                    label: const Text('Terbitkan Tiket', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: onCancelOrder,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.dangerRed,
                    side: const BorderSide(color: AppColors.dangerRed),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Batalkan', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600)),
                ),
              ],
              if (isIssued)
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => FlightItineraryScreen(order: order)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkSurface,
                      foregroundColor: AppColors.primaryGold,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.qr_code_2_rounded, size: 16),
                    label: const Text('Lihat E-Tiket', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                  ),
                ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: onDeleteOrder,
                tooltip: 'Hapus Data',
                icon: const Icon(Icons.delete_outline_rounded, color: AppColors.textSecondary, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}