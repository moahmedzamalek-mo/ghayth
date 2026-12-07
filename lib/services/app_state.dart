import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/aid_request.dart';
import '../models/nearby_device.dart';
import '../models/user_profile.dart';

class AppState extends ChangeNotifier {
  static final AppState _instance = AppState._internal();
  factory AppState() => _instance;
  AppState._internal() {
    _initSampleData();
  }

  // Profile
  UserProfile profile = UserProfile(
    fullName: 'Ahmed Hassan',
    email: 'name@example.com',
    phoneNumber: '+20 100 123 4567',
  );

  // Settings
  bool autoSync = true;
  bool nearbyRelay = true;
  bool bluetoothPermission = true;
  bool locationPermission = true;
  bool encryptedStorage = true;

  // Requests
  final List<AidRequest> _requests = [];
  List<AidRequest> get requests => List.unmodifiable(_requests);

  int get savedCount => _requests.where((r) => r.status == RequestStatus.savedOnDevice || r.status == RequestStatus.urgent).length;
  int get waitingCount => _requests.where((r) => r.status == RequestStatus.waitingToSync).length;
  int get confirmedCount => _requests.where((r) => r.status == RequestStatus.confirmed || r.status == RequestStatus.received || r.status == RequestStatus.inProgress || r.status == RequestStatus.fulfilled).length;

  // Nearby devices
  final List<NearbyDevice> _devices = [];
  List<NearbyDevice> get devices => List.unmodifiable(_devices);

  bool isSyncing = false;
  String lastSyncTime = 'Today 09:10';

  void _initSampleData() {
    _requests.addAll([
      AidRequest(
        id: 'GH-0411-A7',
        category: 'Medicine',
        peopleCount: 4,
        isUrgent: true,
        timestamp: 'Today 11:42',
        status: RequestStatus.urgent,
        details: 'Essential antibiotics and insulin required urgently.',
        contactName: 'Ahmed Hassan',
        contactPhone: '0100 123 4567',
        contact: 'Ahmed Hassan (0100 123 4567)',
        questionnaire: {
          'Is any first aid currently available?': true,
          'Are there chronic patients who need regular medication?': true,
          'Is electricity available?': true,
          'Do you have access to the internet?': false,
          'Are there children or elderly?': true,
          'Are there special needs?': false,
          'Are there pregnant women?': false,
        },
        medicationName: 'Insulin (rapid acting)',
      ),
      AidRequest(
        id: 'GH-0411-K3',
        category: 'Water',
        peopleCount: 12,
        isUrgent: false,
        timestamp: 'Today 09:16',
        status: RequestStatus.waitingToSync,
        details: 'Clean drinking water for three families.',
        contactName: 'Ahmed Hassan',
        contactPhone: '0100 123 4567',
        contact: 'Ahmed Hassan (0100 123 4567)',
        questionnaire: {
          'Is any first aid currently available?': false,
          'Are there chronic patients who need regular medication?': false,
          'Is electricity available?': false,
          'Do you have access to the internet?': false,
          'Are there children or elderly?': true,
          'Are there special needs?': false,
          'Are there pregnant women?': true,
        },
      ),
      AidRequest(
        id: 'GH-0409-E1',
        category: 'Food',
        peopleCount: 6,
        isUrgent: false,
        timestamp: 'Wednesday',
        status: RequestStatus.received,
        details: 'Rations package and dry food required.',
        contactName: 'Ahmed Hassan',
        contactPhone: '0100 123 4567',
        contact: 'Ahmed Hassan (0100 123 4567)',
        questionnaire: {
          'Is any first aid currently available?': true,
          'Are there chronic patients who need regular medication?': false,
          'Is electricity available?': true,
          'Do you have access to the internet?': true,
          'Are there children or elderly?': true,
          'Are there special needs?': false,
          'Are there pregnant women?': false,
        },
      ),
      AidRequest(
        id: 'GH-0407-08',
        category: 'Shelter',
        peopleCount: 5,
        isUrgent: false,
        timestamp: 'Mon 12:39',
        status: RequestStatus.inProgress,
        details: 'Emergency tent and winter blankets for 5 family members.',
        contactName: 'Ahmed Hassan',
        contactPhone: '0100 123 4567',
        contact: 'Ahmed Hassan (0100 123 4567)',
        questionnaire: {
          'Is any first aid currently available?': false,
          'Are there chronic patients who need regular medication?': false,
          'Is electricity available?': false,
          'Do you have access to the internet?': false,
          'Are there children or elderly?': true,
          'Are there special needs?': false,
          'Are there pregnant women?': false,
        },
      ),
      AidRequest(
        id: 'GH-0403-M2',
        category: 'Medicine',
        peopleCount: 2,
        isUrgent: false,
        timestamp: 'Sun 20:10',
        status: RequestStatus.fulfilled,
        details: 'Blood pressure medication delivered and confirmed.',
        contactName: 'Ahmed Hassan',
        contactPhone: '0100 123 4567',
        contact: 'Ahmed Hassan (0100 123 4567)',
        questionnaire: {
          'Is any first aid currently available?': true,
          'Are there chronic patients who need regular medication?': true,
          'Is electricity available?': true,
          'Do you have access to the internet?': true,
          'Are there children or elderly?': false,
          'Are there special needs?': false,
          'Are there pregnant women?': false,
        },
      ),
    ]);

    _devices.addAll([
      NearbyDevice(
        id: 'Device 4F2A',
        connectionType: 'Bluetooth',
        signalStrength: 'Strong signal',
        status: DeviceStatus.connected,
      ),
      NearbyDevice(
        id: 'Device 91C7',
        connectionType: 'Wi-Fi Direct',
        signalStrength: 'Medium signal',
        status: DeviceStatus.connecting,
      ),
      NearbyDevice(
        id: 'Device 91C7',
        connectionType: 'Bluetooth',
        signalStrength: 'Weak signal',
        status: DeviceStatus.available,
      ),
    ]);
  }

  void addRequest(AidRequest req) {
    _requests.insert(0, req);
    notifyListeners();
  }

  void cancelRequest(String id) {
    _requests.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void updateRequestStatus(String id, RequestStatus newStatus) {
    final index = _requests.indexWhere((r) => r.id == id);
    if (index != -1) {
      _requests[index].status = newStatus;
      notifyListeners();
    }
  }

  Future<void> syncNow() async {
    isSyncing = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    for (var r in _requests) {
      if (r.status == RequestStatus.savedOnDevice || r.status == RequestStatus.urgent) {
        r.status = RequestStatus.waitingToSync;
      }
    }

    lastSyncTime = 'Just now';
    isSyncing = false;
    notifyListeners();
  }

  void clearLocalData() {
    _requests.clear();
    notifyListeners();
  }

  void updateProfile({required String name, required String email, required String phone}) {
    profile = UserProfile(fullName: name, email: email, phoneNumber: phone);
    notifyListeners();
  }

  void toggleAutoSync(bool val) {
    autoSync = val;
    notifyListeners();
  }

  void toggleNearbyRelay(bool val) {
    nearbyRelay = val;
    notifyListeners();
  }

  void toggleBluetooth(bool val) {
    bluetoothPermission = val;
    notifyListeners();
  }

  void toggleLocation(bool val) {
    locationPermission = val;
    notifyListeners();
  }

  void toggleEncryptedStorage(bool val) {
    encryptedStorage = val;
    notifyListeners();
  }

  String generateRequestId() {
    final random = Random();
    final numPart = (1000 + random.nextInt(9000)).toString();
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ';
    final char1 = chars[random.nextInt(chars.length)];
    final char2 = (1 + random.nextInt(9)).toString();
    return 'GH-$numPart-$char1$char2';
  }
}
