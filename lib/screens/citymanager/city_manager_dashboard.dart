import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class CityManagerDashboard extends StatefulWidget {
  const CityManagerDashboard({super.key});

  @override
  State<CityManagerDashboard> createState() => _CityManagerDashboardState();
}

class _CityManagerDashboardState extends State<CityManagerDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _volunteers = [
    {
      'name': 'Arjun Sharma',
      'role': 'Field Volunteer',
      'status': 'Active',
      'tasks': 5,
      'attendance': '95%',
    },
    {
      'name': 'Priya Menon',
      'role': 'Camp Coordinator',
      'status': 'Active',
      'tasks': 3,
      'attendance': '88%',
    },
    {
      'name': 'Karthik Raja',
      'role': 'Helpline Support',
      'status': 'Inactive',
      'tasks': 0,
      'attendance': '60%',
    },
    {
      'name': 'Sneha Iyer',
      'role': 'Donor Manager',
      'status': 'Active',
      'tasks': 7,
      'attendance': '99%',
    },
    {
      'name': 'Rohit Verma',
      'role': 'Field Volunteer',
      'status': 'Active',
      'tasks': 4,
      'attendance': '80%',
    },
  ];

  final List<Map<String, dynamic>> _events = [
    {
      'name': 'Blood Donation Camp',
      'location': 'Anna Nagar, Chennai',
      'date': 'Feb 22',
      'volunteers': 8,
      'status': 'Upcoming',
      'target': 100,
      'registered': 67,
    },
    {
      'name': 'Awareness Drive',
      'location': 'IIT Madras',
      'date': 'Feb 25',
      'volunteers': 5,
      'status': 'Upcoming',
      'target': 60,
      'registered': 34,
    },
    {
      'name': 'Corporate Camp',
      'location': 'Tidel Park',
      'date': 'Feb 18',
      'volunteers': 6,
      'status': 'Completed',
      'target': 80,
      'registered': 80,
    },
    {
      'name': 'Community Drive',
      'location': 'T Nagar',
      'date': 'Feb 10',
      'volunteers': 4,
      'status': 'Completed',
      'target': 50,
      'registered': 43,
    },
  ];

  final List<Map<String, dynamic>> _bloodRequests = [
    {
      'blood': 'O-',
      'hospital': 'St. Thomas Hospital',
      'units': 3,
      'urgency': 'Critical',
      'time': '5m ago',
    },
    {
      'blood': 'AB+',
      'hospital': 'Apollo Hospital',
      'units': 2,
      'urgency': 'High',
      'time': '1h ago',
    },
    {
      'blood': 'B+',
      'hospital': 'Fortis Chennai',
      'units': 4,
      'urgency': 'Medium',
      'time': '3h ago',
    },
    {
      'blood': 'A-',
      'hospital': 'MIOT Hospital',
      'units': 1,
      'urgency': 'Low',
      'time': '6h ago',
    },
  ];

  // Create Event Dialog
  void _showCreateEventDialog() {
    final nameController = TextEditingController();
    final locationController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '➕ Create New Event',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w800,
            fontSize: 14,
            color: AppColors.dark,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _dialogField(nameController, 'Event Name', Icons.event),
            const SizedBox(height: 10),
            _dialogField(locationController, 'Location', Icons.location_on),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: GoogleFonts.poppins(color: AppColors.gray),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                setState(() {
                  _events.insert(0, {
                    'name': nameController.text,
                    'location': locationController.text.isEmpty
                        ? 'Chennai'
                        : locationController.text,
                    'date': 'Mar 5',
                    'volunteers': 0,
                    'status': 'Upcoming',
                    'target': 50,
                    'registered': 0,
                  });
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Event created!',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                    backgroundColor: AppColors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Create',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dialogField(TextEditingController ctrl, String hint, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.light,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: TextField(
        controller: ctrl,
        style: GoogleFonts.poppins(fontSize: 12, color: AppColors.dark),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.gray),
          border: InputBorder.none,
          prefixIcon: Icon(icon, size: 16, color: AppColors.orange),
        ),
      ),
    );
  }

  Color _urgencyColor(String urgency) {
    switch (urgency) {
      case 'Critical':
        return AppColors.red;
      case 'High':
        return AppColors.orange;
      case 'Medium':
        return AppColors.blue;
      default:
        return AppColors.gray;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
                children: [
                  _buildOverviewTab(),
                  _buildVolunteersTab(),
                  _buildEventsTab(),
                  _buildRequestsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return Container(
      color: AppColors.orange,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'City Manager',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  'Chennai Cluster',
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Stack(
            children: [
              const Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 22,
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: AppColors.orange,
      child: TabBar(
        controller: _tabController,
        indicatorColor: Colors.white,
        indicatorWeight: 3,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        isScrollable: true,
        labelStyle: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11),
        tabs: const [
          Tab(text: 'Overview'),
          Tab(text: 'Volunteers'),
          Tab(text: 'Events'),
          Tab(text: '🚨 Requests'),
        ],
      ),
    );
  }

  // ── OVERVIEW TAB ──────────────────────────────────────────────
  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildManagerCard(),
          const SizedBox(height: 16),
          _buildSectionTitle('City Statistics'),
          _buildStatsGrid(),
          const SizedBox(height: 16),
          _buildSectionTitle('Blood Demand Forecast 🔮'),
          _buildForecastBanner(),
          const SizedBox(height: 16),
          _buildSectionTitle('Recent Activity'),
          _buildRecentActivity(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildManagerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.orange, Color(0xFFBF360C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.orange.withValues(alpha: 0.4),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Text('🏙️', style: TextStyle(fontSize: 26)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Rajesh Kumar',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'City Manager • Chennai',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '🟢 Active',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildHeroStat('42', 'Volunteers'),
                _buildHeroStat('6', 'Events'),
                _buildHeroStat('89%', 'Efficiency'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 9),
        ),
      ],
    );
  }

  Widget _buildStatsGrid() {
    final stats = [
      {
        'icon': '👥',
        'value': '42',
        'label': 'Total Volunteers',
        'color': AppColors.orangeLight,
        'sub': '+3 this month',
      },
      {
        'icon': '🩸',
        'value': '218',
        'label': 'Donors Registered',
        'color': AppColors.redLight,
        'sub': '+12 this week',
      },
      {
        'icon': '📅',
        'value': '6',
        'label': 'Events This Month',
        'color': AppColors.blueLight,
        'sub': '2 upcoming',
      },
      {
        'icon': '🚨',
        'value': '4',
        'label': 'Active Requests',
        'color': AppColors.purpleLight,
        'sub': '1 critical',
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.5,
      ),
      itemCount: stats.length,
      itemBuilder: (context, index) {
        final s = stats[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: s['color'] as Color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        s['icon'] as String,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    s['value'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.dark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                s['label'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: AppColors.dark,
                ),
              ),
              Text(
                s['sub'] as String,
                style: GoogleFonts.poppins(fontSize: 8, color: AppColors.gray),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildForecastBanner() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.redLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.red.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('⚠️', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'O-Negative demand likely to spike this weekend',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.red,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Based on last 3 weekends, O- requests increase by ~40%. Recommend scheduling a micro donation drive by Friday.',
            style: GoogleFonts.poppins(fontSize: 10, color: AppColors.dark),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _showCreateEventDialog,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Schedule Drive',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.red),
                  ),
                  child: Text(
                    'Dismiss',
                    style: GoogleFonts.poppins(
                      color: AppColors.red,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {
        'icon': '✅',
        'text': 'Corporate Camp at Tidel Park completed — 80 units collected',
        'time': '2h ago',
        'color': AppColors.green,
      },
      {
        'icon': '🚨',
        'text': 'Critical O- request raised at St. Thomas Hospital',
        'time': '5m ago',
        'color': AppColors.red,
      },
      {
        'icon': '👤',
        'text': 'New volunteer Sneha Iyer onboarded to Chennai cluster',
        'time': '1d ago',
        'color': AppColors.blue,
      },
      {
        'icon': '📅',
        'text': 'Blood Donation Camp scheduled for Feb 22 at Anna Nagar',
        'time': '2d ago',
        'color': AppColors.orange,
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8),
        ],
      ),
      child: Column(
        children: activities.map((a) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 36,
                  decoration: BoxDecoration(
                    color: a['color'] as Color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    a['text'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.dark,
                    ),
                  ),
                ),
                Text(
                  a['time'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 9,
                    color: AppColors.gray,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ── VOLUNTEERS TAB ────────────────────────────────────────────
  Widget _buildVolunteersTab() {
    final active = _volunteers.where((v) => v['status'] == 'Active').length;
    return Column(
      children: [
        // Summary bar
        Container(
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '$active Active  •  ${_volunteers.length - active} Inactive',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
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
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '+ Add Volunteer',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
            itemCount: _volunteers.length,
            itemBuilder: (context, index) {
              final v = _volunteers[index];
              final isActive = v['status'] == 'Active';
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border(
                    left: BorderSide(
                      color: isActive ? AppColors.green : AppColors.gray,
                      width: 4,
                    ),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.greenLight
                            : AppColors.light,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          v['name'].toString().substring(0, 1),
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: isActive ? AppColors.green : AppColors.gray,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            v['name'],
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.dark,
                            ),
                          ),
                          Text(
                            v['role'],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.gray,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _miniChip(
                                '${v['tasks']} tasks',
                                AppColors.blueLight,
                                AppColors.blue,
                              ),
                              const SizedBox(width: 6),
                              _miniChip(
                                '${v['attendance']}',
                                AppColors.greenLight,
                                AppColors.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _volunteers[index]['status'] = isActive
                              ? 'Inactive'
                              : 'Active';
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppColors.greenLight
                              : AppColors.light,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          v['status'],
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: isActive ? AppColors.green : AppColors.gray,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _miniChip(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 8,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }

  // ── EVENTS TAB ────────────────────────────────────────────────
  Widget _buildEventsTab() {
    return Column(
      children: [
        // Header bar
        Container(
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_events.length} Total Events',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.dark,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _showCreateEventDialog,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '+ Create Event',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
            itemCount: _events.length,
            itemBuilder: (context, index) {
              final e = _events[index];
              final isUpcoming = e['status'] == 'Upcoming';
              final progress = (e['registered'] as int) / (e['target'] as int);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isUpcoming
                                ? AppColors.orangeLight
                                : AppColors.greenLight,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              isUpcoming ? '📅' : '✅',
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                e['name'],
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.dark,
                                ),
                              ),
                              Text(
                                '${e['location']} • ${e['date']}',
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
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isUpcoming
                                ? AppColors.orangeLight
                                : AppColors.greenLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            e['status'],
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: isUpcoming
                                  ? AppColors.orange
                                  : AppColors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          '${e['registered']}/${e['target']} units',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.dark,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isUpcoming
                                ? AppColors.orange
                                : AppColors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: AppColors.border,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isUpcoming ? AppColors.orange : AppColors.green,
                        ),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.people_outline,
                          size: 12,
                          color: AppColors.gray,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${e['volunteers']} volunteers assigned',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── REQUESTS TAB ──────────────────────────────────────────────
  Widget _buildRequestsTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      itemCount: _bloodRequests.length,
      itemBuilder: (context, index) {
        final r = _bloodRequests[index];
        final isCritical = r['urgency'] == 'Critical';
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: isCritical
                ? Border.all(color: AppColors.red, width: 1.5)
                : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            children: [
              if (isCritical)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: const BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(13),
                    ),
                  ),
                  child: Text(
                    '🚨 CRITICAL — IMMEDIATE RESPONSE NEEDED',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: _urgencyColor(
                          r['urgency'],
                        ).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          r['blood'],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: _urgencyColor(r['urgency']),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            r['hospital'],
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppColors.dark,
                            ),
                          ),
                          Text(
                            '${r['units']} units needed • ${r['time']}',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: AppColors.gray,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: _urgencyColor(
                                r['urgency'],
                              ).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              r['urgency'],
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: _urgencyColor(r['urgency']),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '🎯 Match Donors',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.orangeLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '⬆️ Escalate',
                          style: GoogleFonts.poppins(
                            color: AppColors.orange,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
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

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.dashboard_rounded, 'label': 'Overview'},
      {'icon': Icons.people_rounded, 'label': 'Volunteers'},
      {'icon': Icons.event_rounded, 'label': 'Events'},
      {'icon': Icons.bloodtype_rounded, 'label': 'Requests'},
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isActive = _currentIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() => _currentIndex = index);
                  _tabController.animateTo(index);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      items[index]['icon'] as IconData,
                      color: isActive ? AppColors.orange : AppColors.gray,
                      size: 22,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[index]['label'] as String,
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        color: isActive ? AppColors.orange : AppColors.gray,
                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
