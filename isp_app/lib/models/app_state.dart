import 'package:flutter/material.dart';

class UserModel {
  final String name;
  final String email;
  final String phone;
  final String accountNo;
  final String address;
  final String memberSince;
  final String avatarInitials;

  const UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.accountNo,
    required this.address,
    required this.memberSince,
    required this.avatarInitials,
  });
}

class PlanModel {
  final String name;
  final String speed;
  final int dataGB; // -1 = unlimited
  final double priceNPR;
  final bool staticIP;
  final bool isCurrentPlan;
  final String badge;

  const PlanModel({
    required this.name,
    required this.speed,
    required this.dataGB,
    required this.priceNPR,
    required this.staticIP,
    this.isCurrentPlan = false,
    this.badge = '',
  });
}

class DeviceModel {
  final String name;
  final String ip;
  final String mac;
  final String type;
  bool isOnline;
  bool isBlocked;

  DeviceModel({
    required this.name,
    required this.ip,
    required this.mac,
    required this.type,
    this.isOnline = true,
    this.isBlocked = false,
  });
}

class TicketModel {
  final String id;
  final String title;
  final String status;
  final String date;

  const TicketModel({
    required this.id,
    required this.title,
    required this.status,
    required this.date,
  });
}

class BillModel {
  final String invoiceNo;
  final double amount;
  final String date;
  final String method;
  final bool isPaid;

  const BillModel({
    required this.invoiceNo,
    required this.amount,
    required this.date,
    required this.method,
    required this.isPaid,
  });
}

class AppState extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String _selectedPaymentMethod = 'esewa';

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String get selectedPaymentMethod => _selectedPaymentMethod;

  final UserModel currentUser = const UserModel(
    name: 'Rajesh Kumar',
    email: 'rajesh.kumar@gmail.com',
    phone: '+977-9841234567',
    accountNo: 'NL-48291',
    address: 'Baneshwor, Kathmandu',
    memberSince: 'March 2022',
    avatarInitials: 'RK',
  );

  double _downloadSpeed = 0;
  double _uploadSpeed = 0;
  double _ping = 0;
  bool _isSpeedTesting = false;
  String _speedTestStatus = '';

  double get downloadSpeed => _downloadSpeed;
  double get uploadSpeed => _uploadSpeed;
  double get ping => _ping;
  bool get isSpeedTesting => _isSpeedTesting;
  String get speedTestStatus => _speedTestStatus;

  final double usedGB = 312;
  final double totalGB = 500;
  double get usagePercent => usedGB / totalGB;

  final List<DeviceModel> devices = [
    DeviceModel(name: "Rajesh's MacBook", ip: '192.168.1.102', mac: 'AA:BB:CC:DD:EE:01', type: 'laptop'),
    DeviceModel(name: "Sita's iPhone 15", ip: '192.168.1.105', mac: 'AA:BB:CC:DD:EE:02', type: 'phone'),
    DeviceModel(name: 'Samsung Smart TV', ip: '192.168.1.110', mac: 'AA:BB:CC:DD:EE:03', type: 'tv'),
    DeviceModel(name: 'PlayStation 5', ip: '192.168.1.114', mac: 'AA:BB:CC:DD:EE:04', type: 'gaming'),
    DeviceModel(name: 'Unknown Device', ip: '192.168.1.118', mac: 'AA:BB:CC:DD:EE:05', type: 'unknown'),
  ];

  final List<PlanModel> plans = const [
    PlanModel(name: 'Fiber Lite 30', speed: '30/15 Mbps', dataGB: 200, priceNPR: 799, staticIP: false, badge: 'Budget'),
    PlanModel(name: 'Fiber Pro 100', speed: '100/50 Mbps', dataGB: 500, priceNPR: 1499, staticIP: true, isCurrentPlan: true, badge: 'Current'),
    PlanModel(name: 'Fiber Max 300', speed: '300/150 Mbps', dataGB: -1, priceNPR: 2799, staticIP: true, badge: 'Popular'),
    PlanModel(name: 'Business 1Gbps', speed: '1000/1000 Mbps', dataGB: -1, priceNPR: 9999, staticIP: true, badge: 'Enterprise'),
  ];

  final List<TicketModel> tickets = const [
    TicketModel(id: 'TKT-2026-0876', title: 'Slow speed in evenings', status: 'In Progress', date: 'May 20, 2026'),
    TicketModel(id: 'TKT-2026-0834', title: 'Router replacement request', status: 'Resolved', date: 'May 5, 2026'),
    TicketModel(id: 'TKT-2026-0801', title: 'Billing discrepancy', status: 'Resolved', date: 'Apr 18, 2026'),
  ];

  final List<BillModel> bills = const [
    BillModel(invoiceNo: 'INV-2026-047', amount: 1724, date: 'May 1, 2026', method: 'eSewa', isPaid: true),
    BillModel(invoiceNo: 'INV-2026-046', amount: 1724, date: 'Apr 1, 2026', method: 'Khalti', isPaid: true),
    BillModel(invoiceNo: 'INV-2026-045', amount: 1724, date: 'Mar 1, 2026', method: 'Visa ••••4231', isPaid: true),
    BillModel(invoiceNo: 'INV-2026-044', amount: 1499, date: 'Feb 1, 2026', method: 'eSewa', isPaid: true),
  ];

  // Notifications
  bool billReminders = true;
  bool usageAlerts = true;
  bool outageAlerts = true;
  bool promoOffers = false;

  // WiFi Settings
  String wifiSSID = 'NetLink_Home_48291';
  bool hideSSID = false;
  bool guestNetwork = true;
  bool bandSteering = true;

  void setLoggedIn(bool val) {
    _isLoggedIn = val;
    notifyListeners();
  }

  void setPaymentMethod(String method) {
    _selectedPaymentMethod = method;
    notifyListeners();
  }

  void toggleDevice(int index) {
    devices[index].isBlocked = !devices[index].isBlocked;
    notifyListeners();
  }

  void toggleNotification(String type) {
    switch (type) {
      case 'bill': billReminders = !billReminders; break;
      case 'usage': usageAlerts = !usageAlerts; break;
      case 'outage': outageAlerts = !outageAlerts; break;
      case 'promo': promoOffers = !promoOffers; break;
    }
    notifyListeners();
  }

  void toggleWifi(String setting) {
    switch (setting) {
      case 'hide': hideSSID = !hideSSID; break;
      case 'guest': guestNetwork = !guestNetwork; break;
      case 'band': bandSteering = !bandSteering; break;
    }
    notifyListeners();
  }

  Future<void> runSpeedTest() async {
    _isSpeedTesting = true;
    _downloadSpeed = 0;
    _uploadSpeed = 0;
    _ping = 0;
    _speedTestStatus = 'Connecting to server...';
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));
    _speedTestStatus = 'Testing ping...';
    notifyListeners();

    // Simulate ping test
    for (double i = 0; i <= 8; i += 0.5) {
      await Future.delayed(const Duration(milliseconds: 60));
      _ping = i;
      notifyListeners();
    }

    _speedTestStatus = 'Testing download speed...';
    notifyListeners();

    // Simulate download test
    for (double i = 0; i <= 94.2; i += 2.5) {
      await Future.delayed(const Duration(milliseconds: 50));
      _downloadSpeed = i;
      notifyListeners();
    }
    _downloadSpeed = 94.2;

    _speedTestStatus = 'Testing upload speed...';
    notifyListeners();

    // Simulate upload test
    for (double i = 0; i <= 48.7; i += 2) {
      await Future.delayed(const Duration(milliseconds: 50));
      _uploadSpeed = i;
      notifyListeners();
    }
    _uploadSpeed = 48.7;

    _speedTestStatus = 'Test complete!';
    _isSpeedTesting = false;
    notifyListeners();
  }
}
