import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/booking_models.dart';
import '../data/dummy_data.dart';
import 'home_screen.dart';
import 'booking_status_screen.dart';
import 'official_info_screen.dart';
import 'login_account_screen.dart';
import 'admin_panel_screen.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;
  bool _isLoggedIn = false;
  bool _isAdmin = false;
  String _userName = '';
  String _userEmail = '';

  late List<BookingOrder> _orders;
  late List<AppUser> _users;

  @override
  void initState() {
    super.initState();
    _orders = getInitialDummyOrders();
    _users = getInitialDummyUsers();
  }

  // Filter pesanan khusus milik user yang sedang login
  List<BookingOrder> get _currentUserOrders {
    if (!_isLoggedIn) {
      // Jika belum login, tampilkan pesanan tamu (guest) jika ada
      return _orders.where((o) => o.customerEmail.isEmpty).toList();
    }
    if (_isAdmin) {
      // Admin dapat melihat semua pesanan
      return _orders;
    }
    return _orders
        .where((o) => o.customerEmail.toLowerCase() == _userEmail.toLowerCase())
        .toList();
  }

  void _addNewBooking(BookingOrder order) {
    setState(() {
      _orders.insert(0, order);
      _selectedIndex = 1;
    });
  }

  void _updateOrderStatus(String orderId, String newStatus) {
    setState(() {
      final index = _orders.indexWhere((o) => o.orderId == orderId);
      if (index != -1) {
        _orders[index].status = newStatus;
      }
    });
  }

  void _deleteOrder(String orderId) {
    setState(() {
      _orders.removeWhere((o) => o.orderId == orderId);
    });
  }

  void _addUser(AppUser newUser) {
    setState(() {
      _users.insert(0, newUser);
    });
  }

  void _deleteUser(String userId) {
    setState(() {
      _users.removeWhere((u) => u.id == userId);
    });
  }

  void _openLoginScreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LoginAccountScreen(
          isLoggedIn: _isLoggedIn,
          isAdmin: _isAdmin,
          userName: _userName,
          userEmail: _userEmail,
          registeredUsers: _users,
          onAuthSuccess: (name, email, asAdmin) {
            setState(() {
              _isLoggedIn = true;
              _isAdmin = asAdmin;
              _userName = name;
              _userEmail = email;
              if (asAdmin) {
                _selectedIndex = 3;
              }
            });
          },
          onLogout: () {
            setState(() {
              _isLoggedIn = false;
              _isAdmin = false;
              _userName = '';
              _userEmail = '';
              if (_selectedIndex >= 3) {
                _selectedIndex = 0;
              }
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userOrders = _currentUserOrders;

    final screens = <Widget>[
      HomeScreen(
        isLoggedIn: _isLoggedIn,
        isAdmin: _isAdmin,
        userName: _userName,
        userEmail: _userEmail,
        onOpenAccount: _openLoginScreen,
        onBookingCreated: _addNewBooking,
      ),
      BookingStatusScreen(
        orders: userOrders,
        isLoggedIn: _isLoggedIn,
        onConfirmPayment: (id) => _updateOrderStatus(id, 'ISSUED'),
      ),
      const OfficialInfoScreen(),
      if (_isAdmin)
        AdminPanelScreen(
          orders: _orders,
          users: _users,
          onUpdateStatus: _updateOrderStatus,
          onDeleteOrder: _deleteOrder,
          onAddUser: _addUser,
          onDeleteUser: _deleteUser,
        ),
    ];

    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.home_outlined),
        selectedIcon: Icon(Icons.home_rounded, color: AppColors.primaryGoldDark),
        label: 'Beranda',
      ),
      NavigationDestination(
        icon: Badge(
          isLabelVisible: userOrders.any((o) => o.status == 'PENDING'),
          backgroundColor: AppColors.primaryGold,
          child: const Icon(Icons.airplane_ticket_outlined),
        ),
        selectedIcon: const Icon(Icons.airplane_ticket_rounded, color: AppColors.primaryGoldDark),
        label: 'Pesanan',
      ),
      const NavigationDestination(
        icon: Icon(Icons.verified_user_outlined),
        selectedIcon: Icon(Icons.verified_user_rounded, color: AppColors.primaryGoldDark),
        label: 'Legal & Kontak',
      ),
      if (_isAdmin)
        NavigationDestination(
          icon: Badge(
            label: Text('${_orders.length}'),
            backgroundColor: AppColors.darkSurface,
            textColor: AppColors.primaryGold,
            child: const Icon(Icons.admin_panel_settings_outlined),
          ),
          selectedIcon: const Icon(Icons.admin_panel_settings_rounded, color: AppColors.primaryGoldDark),
          label: 'Admin Panel',
        ),
    ];

    final safeIndex = _selectedIndex >= screens.length ? 0 : _selectedIndex;

    return Scaffold(
      body: IndexedStack(
        index: safeIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.cardWhite,
          border: Border(top: BorderSide(color: AppColors.borderLight, width: 1)),
        ),
        child: NavigationBar(
          height: 68,
          backgroundColor: AppColors.cardWhite,
          indicatorColor: AppColors.softGoldBg,
          selectedIndex: safeIndex,
          onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
          destinations: destinations,
        ),
      ),
    );
  }
}