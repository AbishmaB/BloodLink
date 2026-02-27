import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Upcoming', 'Ongoing', 'Completed'];

  final List<Map<String, dynamic>> _events = [
    {
      'name': 'Blood Donation Camp',
      'location': 'Anna Nagar Community Hall',
      'city': 'Chennai',
      'date': 'Feb 22, 2025',
      'time': '9:00 AM - 4:00 PM',
      'status': 'Upcoming',
      'volunteersNeeded': 8,
      'volunteersAssigned': 5,
      'expectedDonors': 120,
      'registeredDonors': 87,
      'organizer': 'Arjun Sharma',
      'description': 'Annual community blood donation drive at Anna Nagar.',
    },
    {
      'name': 'Corporate Blood Drive',
      'location': 'Tidel Park',
      'city': 'Chennai',
      'date': 'Mar 2, 2025',
      'time': '10:00 AM - 3:00 PM',
      'status': 'Upcoming',
      'volunteersNeeded': 6,
      'volunteersAssigned': 6,
      'expectedDonors': 80,
      'registeredDonors': 62,
      'organizer': 'Priya Menon',
      'description': 'Corporate blood donation camp at Tidel Park IT hub.',
    },
    {
      'name': 'College Awareness Drive',
      'location': 'IIT Madras',
      'city': 'Chennai',
      'date': 'Feb 25, 2025',
      'time': '11:00 AM - 2:00 PM',
      'status': 'Upcoming',
      'volunteersNeeded': 4,
      'volunteersAssigned': 3,
      'expectedDonors': 60,
      'registeredDonors': 41,
      'organizer': 'Karthik Raja',
      'description': 'Awareness and donation camp at IIT Madras campus.',
    },
    {
      'name': 'Hospital Camp — Apollo',
      'location': 'Apollo Hospital',
      'city': 'Chennai',
      'date': 'Feb 14, 2025',
      'time': '8:00 AM - 5:00 PM',
      'status': 'Completed',
      'volunteersNeeded': 10,
      'volunteersAssigned': 10,
      'expectedDonors': 150,
      'registeredDonors': 143,
      'organizer': 'Sneha Iyer',
      'description': 'Completed camp at Apollo Hospital.',
    },
    {
      'name': 'Mumbai Mega Drive',
      'location': 'Bandra Kurla Complex',
      'city': 'Mumbai',
      'date': 'Feb 20, 2025',
      'time': '9:00 AM - 6:00 PM',
      'status': 'Ongoing',
      'volunteersNeeded': 12,
      'volunteersAssigned': 12,
      'expectedDonors': 200,
      'registeredDonors': 178,
      'organizer': 'Rohit Verma',
      'description': 'Large scale blood donation mega drive in Mumbai.',
    },
  ];

  List<Map<String, dynamic>> get _filteredEvents {
    if (_selectedFilter == 'All') return _events;
    return _events.where((e) => e['status'] == _selectedFilter).toList();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Upcoming':
        return AppColors.blue;
      case 'Ongoing':
        return AppColors.green;
      case 'Completed':
        return AppColors.gray;
      default:
        return AppColors.gray;
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'Upcoming':
        return AppColors.blueLight;
      case 'Ongoing':
        return AppColors.greenLight;
      case 'Completed':
        return AppColors.light;
      default:
        return AppColors.light;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildEventsTab(), _buildCreateEventTab()],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.red,
        onPressed: () => _tabController.animateTo(1),
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          'New Event',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: AppColors.red,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Events & Camps',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Icon(
            Icons.calendar_month_outlined,
            color: Colors.white,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.red,
      child: TabBar(
        controller: _tabController,
        indicatorColor: Colors.white,
        indicatorWeight: 3,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        labelStyle: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11),
        tabs: const [
          Tab(text: 'All Events'),
          Tab(text: '+ Create Event'),
        ],
      ),
    );
  }

  Widget _buildEventsTab() {
    return Column(
      children: [
        _buildSummaryStrip(),
        _buildFilterChips(),
        Expanded(
          child: _filteredEvents.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('📅', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 12),
                      Text(
                        'No events found',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  itemCount: _filteredEvents.length,
                  itemBuilder: (context, index) {
                    return _buildEventCard(_filteredEvents[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSummaryStrip() {
    final upcoming = _events.where((e) => e['status'] == 'Upcoming').length;
    final ongoing = _events.where((e) => e['status'] == 'Ongoing').length;
    final completed = _events.where((e) => e['status'] == 'Completed').length;

    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStripStat('$upcoming', 'Upcoming', AppColors.blue),
          _buildDivider(),
          _buildStripStat('$ongoing', 'Ongoing', AppColors.green),
          _buildDivider(),
          _buildStripStat('$completed', 'Completed', AppColors.gray),
          _buildDivider(),
          _buildStripStat('${_events.length}', 'Total', AppColors.red),
        ],
      ),
    );
  }

  Widget _buildStripStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 9, color: AppColors.gray),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 32, color: AppColors.border);
  }

  Widget _buildFilterChips() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: SizedBox(
        height: 32,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _filters.length,
          itemBuilder: (context, index) {
            final selected = _selectedFilter == _filters[index];
            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = _filters[index]),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: selected ? AppColors.red : AppColors.light,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? AppColors.red : AppColors.border,
                  ),
                ),
                child: Text(
                  _filters[index],
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : AppColors.gray,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    final assignedPct = event['volunteersAssigned'] / event['volunteersNeeded'];
    final donorPct = event['registeredDonors'] / event['expectedDonors'];
    final isOngoing = event['status'] == 'Ongoing';

    return GestureDetector(
      onTap: () => _showEventDetail(event),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: isOngoing
              ? Border.all(color: AppColors.green, width: 1.5)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isOngoing ? AppColors.greenLight : AppColors.light,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _statusBg(event['status']),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        isOngoing ? '🔴' : '📅',
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event['name'],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.dark,
                          ),
                        ),
                        Text(
                          '${event['location']}, ${event['city']}',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _statusBg(event['status']),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      event['status'],
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: _statusColor(event['status']),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Body
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 12,
                        color: AppColors.gray,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        event['date'],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: AppColors.gray,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.access_time,
                        size: 12,
                        color: AppColors.gray,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        event['time'],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Volunteer progress
                  _buildProgressRow(
                    '🙋 Volunteers',
                    '${event['volunteersAssigned']}/${event['volunteersNeeded']}',
                    assignedPct,
                    assignedPct >= 1.0 ? AppColors.green : AppColors.orange,
                  ),
                  const SizedBox(height: 8),
                  // Donor progress
                  _buildProgressRow(
                    '❤️ Donors',
                    '${event['registeredDonors']}/${event['expectedDonors']}',
                    donorPct,
                    AppColors.red,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        size: 12,
                        color: AppColors.gray,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Organizer: ${event['organizer']}',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: AppColors.gray,
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => _showEventDetail(event),
                        child: Text(
                          'View Details →',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressRow(
    String label,
    String value,
    double pct,
    Color color,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.dark,
              ),
            ),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: pct.clamp(0.0, 1.0),
            backgroundColor: AppColors.border,
            color: color,
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  void _showEventDetail(Map<String, dynamic> event) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.95,
        minChildSize: 0.5,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            controller: controller,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        event['name'],
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.dark,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _statusBg(event['status']),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        event['status'],
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: _statusColor(event['status']),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  event['description'],
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.gray,
                  ),
                ),
                const SizedBox(height: 16),
                _buildDetailRow(
                  Icons.location_on_outlined,
                  '${event['location']}, ${event['city']}',
                  AppColors.red,
                ),
                _buildDetailRow(
                  Icons.calendar_today,
                  event['date'],
                  AppColors.blue,
                ),
                _buildDetailRow(
                  Icons.access_time,
                  event['time'],
                  AppColors.orange,
                ),
                _buildDetailRow(
                  Icons.person_outline,
                  'Organizer: ${event['organizer']}',
                  AppColors.green,
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.light,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildDetailStat(
                        '${event['volunteersAssigned']}/${event['volunteersNeeded']}',
                        'Volunteers',
                        '🙋',
                      ),
                      _buildDetailStat(
                        '${event['registeredDonors']}/${event['expectedDonors']}',
                        'Donors',
                        '❤️',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildSectionTitle('Volunteer Progress'),
                _buildProgressRow(
                  '🙋 Volunteers Assigned',
                  '${event['volunteersAssigned']}/${event['volunteersNeeded']}',
                  event['volunteersAssigned'] / event['volunteersNeeded'],
                  AppColors.blue,
                ),
                const SizedBox(height: 10),
                _buildProgressRow(
                  '❤️ Donors Registered',
                  '${event['registeredDonors']}/${event['expectedDonors']}',
                  event['registeredDonors'] / event['expectedDonors'],
                  AppColors.red,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.red),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: Text(
                          'Edit Event',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.red,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: Text(
                          '🙋 Assign Volunteers',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.dark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailStat(String value, String label, String icon) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.dark,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 9, color: AppColors.gray),
        ),
      ],
    );
  }

  Widget _buildCreateEventTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.blueLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.blue.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Text('📋', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Fill in the details below to create a new blood donation camp or awareness event.',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: AppColors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionTitle('Event Details'),
          _buildFormField('Event Name', '📋', 'e.g. Blood Donation Camp'),
          _buildFormField('Venue / Location', '📍', 'e.g. Anna Nagar Hall'),
          _buildFormField('City', '🏙️', 'e.g. Chennai'),
          _buildFormField('Date', '📅', 'e.g. Mar 15, 2025'),
          _buildFormField('Time', '⏰', 'e.g. 9:00 AM - 4:00 PM'),
          const SizedBox(height: 4),
          _buildSectionTitle('Capacity'),
          Row(
            children: [
              Expanded(
                child: _buildFormField('Volunteers Needed', '🙋', 'e.g. 8'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFormField('Expected Donors', '❤️', 'e.g. 100'),
              ),
            ],
          ),
          _buildSectionTitle('Organizer'),
          _buildFormField('Organizer Name', '👤', 'Enter organizer name'),
          _buildFormField('Contact Number', '📞', '+91 XXXXX XXXXX'),
          _buildFormField(
            'Description',
            '📝',
            'Brief description of the event...',
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                _tabController.animateTo(0);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '✅ Event created successfully!',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    backgroundColor: AppColors.green,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                '📅 Create Event',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildFormField(String label, String icon, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Text(icon, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 10),
                Text(
                  hint,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.gray,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.dark,
        ),
      ),
    );
  }
}
