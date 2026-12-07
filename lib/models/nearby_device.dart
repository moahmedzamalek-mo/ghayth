enum DeviceStatus {
  connected,
  connecting,
  available;

  String get label {
    switch (this) {
      case DeviceStatus.connected:
        return 'Connected';
      case DeviceStatus.connecting:
        return 'Connecting';
      case DeviceStatus.available:
        return 'Available';
    }
  }
}

class NearbyDevice {
  final String id;
  final String connectionType;
  final String signalStrength;
  DeviceStatus status;

  NearbyDevice({
    required this.id,
    required this.connectionType,
    required this.signalStrength,
    required this.status,
  });
}
