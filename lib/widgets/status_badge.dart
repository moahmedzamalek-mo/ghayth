import 'package:flutter/material.dart';
import '../models/aid_request.dart';
import '../models/nearby_device.dart';

class RequestStatusBadge extends StatelessWidget {
  final RequestStatus status;

  const RequestStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor = Colors.white;
    String text = status.label;

    switch (status) {
      case RequestStatus.savedOnDevice:
        bgColor = const Color(0xFF1E6F34);
        break;
      case RequestStatus.waitingToSync:
        bgColor = const Color(0xFFA58540);
        break;
      case RequestStatus.urgent:
        bgColor = const Color(0xFFA31D1D);
        break;
      case RequestStatus.received:
        bgColor = const Color(0xFF1B6B2E);
        break;
      case RequestStatus.inProgress:
        bgColor = const Color(0xFF2E5B82);
        break;
      case RequestStatus.fulfilled:
        bgColor = const Color(0xFF1B6B2E);
        break;
      case RequestStatus.confirmed:
        bgColor = const Color(0xFF234327);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class DeviceStatusBadge extends StatelessWidget {
  final DeviceStatus status;

  const DeviceStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    String text;

    switch (status) {
      case DeviceStatus.connected:
        bgColor = const Color(0xFF1E5D2F);
        text = 'Connected';
        break;
      case DeviceStatus.connecting:
        bgColor = const Color(0xFFA58540);
        text = 'Connecting';
        break;
      case DeviceStatus.available:
        bgColor = const Color(0xFF9E9E9E);
        text = 'Available';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
