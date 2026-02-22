import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class VolunteerDashboard extends StatefulWidget {
  const VolunteerDashboard({super.key});

  @override
  State<VolunteerDashboard> createState() => _VolunteerDashboardState();
}

class _VolunteerDashboardState extends State<VolunteerDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;
  bool _isAvailable = true;

  // ⭐ AI Command Bar state
  final _commandController = TextEditingController();
  bool _showCommandResults = false;
  List<Map<String, dynamic>> _commandResults = [];
  bool _isSearching = false;

  final List<Map<String, dynamic>> _myTasks = [
    {
      'title': 'Blood Camp Setup — Anna Nagar',
      'due': 'Feb 22',
      'priority': 'High',
      'status': 'In Progress',
    },
    {
      'title': 'Donor Follow-up Calls',
      'due': 'Feb 20',
      'priority': 'Medium',
      'status': 'Pending',
    },
    {
      'title': 'Awareness Drive — College',
      'due': 'Feb 25',
      'priority': 'High',
      'status': 'Pending',
    },
    {
      'title': 'Update Donor Records',
      'due': 'Feb 19',
      'priority': 'Low',
      'status': 'Completed',
    },
  ];

  final List<Map<String, dynamic>> _upcomingEvents = [
    {
      'name': 'Blood Donation Camp',
      'location': 'Anna Nagar, Chennai',
      'date': 'Feb 22',
      'slots': 3,
    },
    {
      'name': 'Awareness Drive',
      'location': 'IIT Madras',
      'date': 'Feb 25',
      'slots': 5,
    },
    {
      'name': 'Corporate Camp',
      'location': 'Tidel Park, Chennai',
      'date': 'Mar 2',
      'slots': 8,
    },
  ];

  final List<Map<String, dynamic>> _allDonors = [
    {
      'name': 'Arjun Sharma',
      'blood': 'B+',
      'city': 'Chennai',
      'status': 'Active',
    },
    {
      'name': 'Priya Menon',
      'blood': 'O+',
      'city': 'Mumbai',
      'status': 'Active',
    },
    {
      'name': 'Karthik Raja',
      'blood': 'O-',
      'city': 'Chennai',
      'status': 'Active',
    },
    {
      'name': 'Sneha Iyer',
      'blood': 'AB+',
      'city': 'Bangalore',
      'status': 'Active',
    },
    {
      'name': 'Rohit Verma',
      'blood': 'B-',
      'city': 'Mumbai',
      'status': 'Active',
    },
    {
      'name': 'Meera Pillai',
      'blood': 'B+',
      'city': 'Kochi',
      'status': 'Active',
    },
    {
      'name': 'Vijay Krishnan',
      'blood': 'O+',
      'city': 'Chennai',
      'status': 'Inactive',
    },
    {
      'name': 'Divya Nair',
      'blood': 'A-',
      'city': 'Hyderabad',
      'status': 'Unavailable',
    },
  ];

  // ⭐ UNIQUE FEATURE: AI Quick Command Interface
  void _processCommand(String command) async {
    setState(() {
      _isSearching = true;
      _showCommandResults = true;
      _commandResults = [];
    });

    await Future.delayed(const Duration(milliseconds: 600));

    final lower = command.toLowerCase();
    List<Map<String, dynamic>> results = [];

    // Parse blood group
    final bloodGroups = ['o-', 'o+', 'a-', 'a+', 'b-', 'b+', 'ab-', 'ab+'];
    String? detectedBlood;
    for (final bg in bloodGroups) {
      if (lower.contains(bg)) {
        detectedBlood = bg.toUpperCase();
        break;
      }
    }

    // Parse city
    final cities = [
      'chennai',
      'mumbai',
      'delhi',
      'bangalore',
      'hyderabad',
      'kolkata',
      'kochi',
    ];
    String? detectedCity;
    for (final city in cities) {
      if (lower.contains(city)) {
        detectedCity = city[0].toUpperCase() + city.substring(1);
        break;
      }
    }

    // Filter donors
    results = _allDonors.where((donor) {
      final matchBlood =
          detectedBlood == null ||
          donor['blood'].toString().toUpperCase() == detectedBlood;
      final matchCity =
          detectedCity == null ||
          donor['city'].toString().toLowerCase() == detectedCity!.toLowerCase();
      final matchStatus = lower.contains('active')
          ? donor['status'] == 'Active'
          : true;
      return matchBlood && matchCity && matchStatus;
    }).toList();

    setState(() {
      _commandResults = results;
      _isSearching = false;
    });
  }

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return AppColors.red;
      case 'Medium':
        return AppColors.orange;
      case 'Low':
        return AppColors.gray;
      default:
        return AppColors.gray;
    }
  }

  Color _taskStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return AppColors.green;
      case 'In Progress':
        return AppColors.blue;
      case 'Pending':
        return AppColors.orange;
      default:
        return AppColors.gray;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _commandController.dispose();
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
                  _buildHomeTab(),
                  _buildTasksTab(),
                  _buildSearchTab(),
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
              'Volunteer Dashboard',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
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
          Tab(text: 'Home'),
          Tab(text: 'My Tasks'),
          Tab(text: '🤖 AI Search'),
        ],
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProfileCard(),
          const SizedBox(height: 16),
          _buildSectionTitle('My Stats'),
          _buildStatsRow(),
          const SizedBox(height: 16),
          _buildSectionTitle('Upcoming Events'),
          _buildEventsList(),
          const SizedBox(height: 16),
          _buildSectionTitle('Recent Notifications'),
          _buildNotifications(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildTasksTab() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      itemCount: _myTasks.length,
      itemBuilder: (context, index) {
        final task = _myTasks[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border(
              left: BorderSide(
                color: _priorityColor(task['priority']),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task['title'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.dark,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _taskStatusColor(
                        task['status'],
                      ).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      task['status'],
                      style: GoogleFonts.poppins(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: _taskStatusColor(task['status']),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 12,
                    color: AppColors.gray,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Due ${task['due']}',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: AppColors.gray,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: _priorityColor(
                        task['priority'],
                      ).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${task['priority']} Priority',
                      style: GoogleFonts.poppins(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: _priorityColor(task['priority']),
                      ),
                    ),
                  ),
                ],
              ),
              if (task['status'] != 'Completed') ...[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _myTasks[index]['status'] = 'Completed';
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.greenLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '✓ Mark as Complete',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  // ⭐ UNIQUE FEATURE: AI Quick Command Interface Tab
  Widget _buildSearchTab() {
    return Column(
      children: [
        // AI Command Bar
        Container(
          color: AppColors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.purpleLight,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('🤖', style: TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AI Quick Command',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.dark,
                          ),
                        ),
                        Text(
                          'Type natural commands to find donors instantly',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.gray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.light,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: TextField(
                        controller: _commandController,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.dark,
                        ),
                        decoration: InputDecoration(
                          hintText: 'e.g. Find O- donors in Chennai',
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.gray,
                          ),
                          border: InputBorder.none,
                          prefixIcon: const Icon(
                            Icons.search,
                            color: AppColors.purple,
                            size: 18,
                          ),
                        ),
                        onSubmitted: _processCommand,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _processCommand(_commandController.text),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.purple,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Example commands
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children:
                    [
                      'O- donors Chennai',
                      'B+ donors Mumbai',
                      'Active O+ donors',
                      'AB- donors',
                    ].map((cmd) {
                      return GestureDetector(
                        onTap: () {
                          _commandController.text = cmd;
                          _processCommand(cmd);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.purpleLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            cmd,
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: AppColors.purple,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        ),
        // Results
        Expanded(
          child: _isSearching
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(color: AppColors.purple),
                      const SizedBox(height: 12),
                      Text(
                        '🤖 AI is searching...',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppColors.purple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              : _showCommandResults
              ? _commandResults.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('🔍', style: TextStyle(fontSize: 48)),
                            const SizedBox(height: 12),
                            Text(
                              'No donors found',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.gray,
                              ),
                            ),
                            Text(
                              'Try a different command',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                        itemCount: _commandResults.length,
                        itemBuilder: (context, index) {
                          final donor = _commandResults[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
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
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: const BoxDecoration(
                                    color: AppColors.redLight,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      donor['blood'],
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.red,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        donor['name'],
                                        style: GoogleFonts.poppins(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.dark,
                                        ),
                                      ),
                                      Text(
                                        '${donor['city']} • ${donor['blood']}',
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
                                    color: donor['status'] == 'Active'
                                        ? AppColors.greenLight
                                        : AppColors.light,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    donor['status'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: donor['status'] == 'Active'
                                          ? AppColors.green
                                          : AppColors.gray,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('🤖', style: TextStyle(fontSize: 56)),
                      const SizedBox(height: 16),
                      Text(
                        'AI Quick Command',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.dark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          'Type commands like "Find O- donors in Chennai" to instantly search donors',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.gray,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.red, AppColors.redDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.red.withValues(alpha: 0.4),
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
                  child: Text('🙋', style: TextStyle(fontSize: 26)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Arjun Sharma',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Field Volunteer • Chennai',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
              // Availability toggle
              Column(
                children: [
                  Text(
                    _isAvailable ? '🟢 Available' : '🔴 Unavailable',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  GestureDetector(
                    onTap: () => setState(() => _isAvailable = !_isAvailable),
                    child: Container(
                      width: 44,
                      height: 24,
                      decoration: BoxDecoration(
                        color: _isAvailable
                            ? Colors.white.withValues(alpha: 0.3)
                            : Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 200),
                        alignment: _isAvailable
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          width: 20,
                          height: 20,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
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
                _buildHeroStat('24', 'Tasks Done'),
                _buildHeroStat('95%', 'Attendance'),
                _buildHeroStat('Jan 23', 'Joined'),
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

  Widget _buildStatsRow() {
    final stats = [
      {
        'icon': '📋',
        'value': '24',
        'label': 'Tasks Done',
        'color': AppColors.blueLight,
      },
      {
        'icon': '📅',
        'value': '95%',
        'label': 'Attendance',
        'color': AppColors.greenLight,
      },
      {
        'icon': '⭐',
        'value': '4.8',
        'label': 'Rating',
        'color': AppColors.orangeLight,
      },
    ];

    return Row(
      children: List.generate(stats.length, (index) {
        final stat = stats[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index < stats.length - 1 ? 10 : 0),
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
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: stat['color'] as Color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      stat['icon'] as String,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  stat['value'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.dark,
                  ),
                ),
                Text(
                  stat['label'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 8,
                    color: AppColors.gray,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildEventsList() {
    return Column(
      children: _upcomingEvents.map((event) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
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
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.redLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text('📅', style: TextStyle(fontSize: 20)),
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
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.dark,
                      ),
                    ),
                    Text(
                      event['location'],
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    event['date'],
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.red,
                    ),
                  ),
                  Text(
                    '${event['slots']} slots',
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: AppColors.gray,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNotifications() {
    final notifs = [
      {
        'icon': '🚨',
        'text': 'Urgent O+ request at St. Thomas Hospital',
        'time': '5m',
        'color': AppColors.red,
      },
      {
        'icon': '📋',
        'text': 'New task assigned: Donor Follow-up Calls',
        'time': '2h',
        'color': AppColors.blue,
      },
      {
        'icon': '📅',
        'text': 'Blood camp tomorrow at Anna Nagar',
        'time': '1d',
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
        children: notifs.map((n) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 36,
                  decoration: BoxDecoration(
                    color: n['color'] as Color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    n['text'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.dark,
                    ),
                  ),
                ),
                Text(
                  n['time'] as String,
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
      {'icon': Icons.dashboard_rounded, 'label': 'Home'},
      {'icon': Icons.task_rounded, 'label': 'Tasks'},
      {'icon': Icons.search_rounded, 'label': 'AI Search'},
      {'icon': Icons.person_rounded, 'label': 'Profile'},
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
                onTap: () => setState(() => _currentIndex = index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      items[index]['icon'] as IconData,
                      color: isActive ? AppColors.red : AppColors.gray,
                      size: 22,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[index]['label'] as String,
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        color: isActive ? AppColors.red : AppColors.gray,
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
