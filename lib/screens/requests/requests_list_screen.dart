import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/aid_request.dart';
import '../../services/app_state.dart';
import '../../widgets/status_badge.dart';
import 'new_request_screen.dart';
import 'request_details_screen.dart';

class RequestsListScreen extends StatefulWidget {
  const RequestsListScreen({super.key});

  @override
  State<RequestsListScreen> createState() => _RequestsListScreenState();
}

class _RequestsListScreenState extends State<RequestsListScreen> {
  final AppState _appState = AppState();
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    _appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'medicine':
        return Icons.medical_services_outlined;
      case 'water':
        return Icons.water_drop_outlined;
      case 'food':
        return Icons.restaurant_rounded;
      case 'shelter':
        return Icons.roofing_rounded;
      case 'blanket':
        return Icons.bed_outlined;
      default:
        return Icons.help_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final allRequests = _appState.requests;

    final onDeviceCount = allRequests
        .where((r) => r.status == RequestStatus.savedOnDevice || r.status == RequestStatus.urgent)
        .length;
    final waitingCount =
        allRequests.where((r) => r.status == RequestStatus.waitingToSync).length;

    final filtered = allRequests.where((req) {
      if (_selectedFilter == 'On device') {
        return req.status == RequestStatus.savedOnDevice || req.status == RequestStatus.urgent;
      }
      if (_selectedFilter == 'Waiting') {
        return req.status == RequestStatus.waitingToSync;
      }
      if (_selectedFilter == 'Confirmed') {
        return req.status == RequestStatus.confirmed ||
            req.status == RequestStatus.received ||
            req.status == RequestStatus.inProgress ||
            req.status == RequestStatus.fulfilled;
      }
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title: "My requests"
              const Text(
                'My requests',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 18),

              // Filter Pills Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('All', 'All ${allRequests.length}'),
                    const SizedBox(width: 8),
                    _buildFilterChip('On device', 'On device $onDeviceCount'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Waiting', 'Waiting $waitingCount'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Confirmed', 'Confirmed'),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Requests List
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.inbox_outlined, size: 56, color: Colors.grey.shade400),
                            const SizedBox(height: 12),
                            const Text(
                              'No requests found',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final req = filtered[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => RequestDetailsScreen(request: req),
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(14),
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: AppColors.border, width: 1.2),
                                ),
                                child: Row(
                                  children: [
                                    // Leading Square Category Icon
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        _getCategoryIcon(req.category),
                                        color: Colors.white,
                                        size: 22,
                                      ),
                                    ),
                                    const SizedBox(width: 14),

                                    // Category, people and sub-info
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${req.category} • ${req.peopleCount} ${req.peopleCount == 1 ? "person" : "people"}',
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${req.id} • ${req.timestamp}',
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Status Badge Pill
                                    RequestStatusBadge(status: req.status),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const NewRequestScreen()),
          );
        },
        backgroundColor: AppColors.primary,
        elevation: 2,
        icon: const Icon(Icons.add, color: Colors.white, size: 22),
        label: const Text(
          'New request',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String key, String label) {
    final isSelected = _selectedFilter == key;

    return GestureDetector(
      onTap: () => setState(() => _selectedFilter = key),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : const Color(0xFFEDE9DF),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
