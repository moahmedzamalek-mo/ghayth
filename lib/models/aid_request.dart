enum RequestStatus {
  savedOnDevice,
  waitingToSync,
  urgent,
  received,
  inProgress,
  fulfilled,
  confirmed;

  String get label {
    switch (this) {
      case RequestStatus.savedOnDevice:
        return 'Saved on device';
      case RequestStatus.waitingToSync:
        return 'Waiting';
      case RequestStatus.urgent:
        return 'Urgent';
      case RequestStatus.received:
        return 'Received';
      case RequestStatus.inProgress:
        return 'In progress';
      case RequestStatus.fulfilled:
        return 'Fulfilled';
      case RequestStatus.confirmed:
        return 'Confirmed';
    }
  }
}

class AidRequest {
  final String id;
  final String category;
  final int peopleCount;
  final bool isUrgent;
  final String timestamp;
  RequestStatus status;
  final String? details;
  final String? contactName;
  final String? contactPhone;
  final String? contact;
  final String? medicationName;
  final Map<String, bool> questionnaire;
  final String locationAccuracy;

  AidRequest({
    required this.id,
    required this.category,
    required this.peopleCount,
    required this.isUrgent,
    required this.timestamp,
    required this.status,
    this.details,
    this.contactName,
    this.contactPhone,
    this.contact,
    this.medicationName,
    required this.questionnaire,
    this.locationAccuracy = 'GPS, accurate to about 15 m',
  });
}
