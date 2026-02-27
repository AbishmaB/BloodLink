import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'This Month';
  final List<String> _periods = [
    'This Week',
    'This Month',
    'This Quarter',
    'This Year',
  ];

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
                  _buildCityTab(),
                  _buildVolunteerTab(),
                  _buildForecastTab(),
                ],
              ),
            ),
          ],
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
              'Reports & Analytics',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Icon(Icons.share_outlined, color: Colors.white, size: 22),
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
          Tab(text: 'Overview'),
          Tab(text: 'By City'),
          Tab(text: 'Volunteers'),
          Tab(text: '📈 Forecast'),
        ],
      ),
    );
  }

  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPeriodSelector(),
          const SizedBox(height: 16),
          _buildTopStatsRow(),
          const SizedBox(height: 16),
          _buildSectionTitle('Donations Over Time'),
          _buildLineChart(),
          const SizedBox(height: 16),
          _buildSectionTitle('Blood Group Distribution'),
          _buildBloodGroupChart(),
          const SizedBox(height: 16),
          _buildSectionTitle('Request Status Summary'),
          _buildRequestStatusCards(),
          const SizedBox(height: 16),
          _buildSectionTitle('Export Reports'),
          _buildExportOptions(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildCityTab() {
    final cities = [
      {
        'city': 'Chennai',
        'donations': 342,
        'volunteers': 38,
        'camps': 4,
        'pct': 0.87,
      },
      {
        'city': 'Mumbai',
        'donations': 289,
        'volunteers': 31,
        'camps': 3,
        'pct': 0.72,
      },
      {
        'city': 'Delhi',
        'donations': 241,
        'volunteers': 27,
        'camps': 2,
        'pct': 0.65,
      },
      {
        'city': 'Bangalore',
        'donations': 198,
        'volunteers': 22,
        'camps': 3,
        'pct': 0.58,
      },
      {
        'city': 'Hyderabad',
        'donations': 156,
        'volunteers': 18,
        'camps': 2,
        'pct': 0.49,
      },
      {
        'city': 'Kolkata',
        'donations': 134,
        'volunteers': 15,
        'camps': 1,
        'pct': 0.42,
      },
      {
        'city': 'Kochi',
        'donations': 98,
        'volunteers': 11,
        'camps': 1,
        'pct': 0.35,
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('City-wise Performance'),
          ...cities.map((c) => _buildCityCard(c)).toList(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildVolunteerTab() {
    final volunteers = [
      {
        'name': 'Arjun S.',
        'city': 'Chennai',
        'tasks': 24,
        'rate': 0.96,
        'badge': '🥇',
      },
      {
        'name': 'Priya M.',
        'city': 'Mumbai',
        'tasks': 21,
        'rate': 0.91,
        'badge': '🥇',
      },
      {
        'name': 'Karthik R.',
        'city': 'Chennai',
        'tasks': 18,
        'rate': 0.88,
        'badge': '🥈',
      },
      {
        'name': 'Sneha I.',
        'city': 'Bangalore',
        'tasks': 15,
        'rate': 0.85,
        'badge': '🥈',
      },
      {
        'name': 'Rohit V.',
        'city': 'Mumbai',
        'tasks': 12,
        'rate': 0.79,
        'badge': '🥉',
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildVolunteerSummaryCards(),
          const SizedBox(height: 16),
          _buildSectionTitle('Top Performers'),
          ...List.generate(volunteers.length, (index) {
            final v = volunteers[index];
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
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.redLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        '${index + 1}',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppColors.red,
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
                          '${v['badge']} ${v['name']}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.dark,
                          ),
                        ),
                        Text(
                          '${v['city']} • ${v['tasks']} tasks completed',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.gray,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: v['rate'] as double,
                            backgroundColor: AppColors.border,
                            color: AppColors.red,
                            minHeight: 5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${((v['rate'] as double) * 100).toInt()}%',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.red,
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _periods.length,
        itemBuilder: (context, index) {
          final selected = _selectedPeriod == _periods[index];
          return GestureDetector(
            onTap: () => setState(() => _selectedPeriod = _periods[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? AppColors.red : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: selected ? AppColors.red : AppColors.border,
                ),
              ),
              child: Text(
                _periods[index],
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
    );
  }

  Widget _buildTopStatsRow() {
    final stats = [
      {'label': 'Total Donations', 'value': '1,284', 'color': AppColors.red},
      {'label': 'Lives Saved', 'value': '3,852', 'color': AppColors.green},
    ];
    return Row(
      children: List.generate(stats.length, (index) {
        final s = stats[index];
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index == 0 ? 10 : 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: s['color'] as Color,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: (s['color'] as Color).withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s['value'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  s['label'] as String,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLineChart() {
    final data = [
      30.0,
      55.0,
      40.0,
      70.0,
      60.0,
      85.0,
      75.0,
      90.0,
      80.0,
      95.0,
      88.0,
      100.0,
    ];
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 100,
            child: CustomPaint(
              painter: _LineChartPainter(data),
              child: Container(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: months
                .map(
                  (m) => Text(
                    m,
                    style: GoogleFonts.poppins(
                      fontSize: 7,
                      color: AppColors.gray,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBloodGroupChart() {
    final groups = [
      {'group': 'O+', 'count': 892, 'pct': 0.35, 'color': AppColors.red},
      {'group': 'A+', 'count': 641, 'pct': 0.25, 'color': AppColors.blue},
      {'group': 'B+', 'count': 513, 'pct': 0.20, 'color': AppColors.green},
      {'group': 'AB+', 'count': 308, 'pct': 0.12, 'color': AppColors.orange},
      {'group': 'Others', 'count': 205, 'pct': 0.08, 'color': AppColors.gray},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        children: groups.map((g) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: (g['color'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      g['group'] as String,
                      style: GoogleFonts.poppins(
                        fontSize: 8,
                        fontWeight: FontWeight.w800,
                        color: g['color'] as Color,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${g['count']} donors',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppColors.dark,
                            ),
                          ),
                          Text(
                            '${((g['pct'] as double) * 100).toInt()}%',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: g['color'] as Color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: g['pct'] as double,
                          backgroundColor: AppColors.border,
                          color: g['color'] as Color,
                          minHeight: 6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRequestStatusCards() {
    final statuses = [
      {
        'label': 'Completed',
        'count': '847',
        'icon': '✅',
        'color': AppColors.green,
        'bg': AppColors.greenLight,
      },
      {
        'label': 'In Progress',
        'count': '124',
        'icon': '⏳',
        'color': AppColors.blue,
        'bg': AppColors.blueLight,
      },
      {
        'label': 'Pending',
        'count': '12',
        'icon': '🔴',
        'color': AppColors.orange,
        'bg': AppColors.orangeLight,
      },
      {
        'label': 'Escalated',
        'count': '3',
        'icon': '🚨',
        'color': AppColors.red,
        'bg': AppColors.redLight,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.6,
      ),
      itemCount: statuses.length,
      itemBuilder: (context, index) {
        final s = statuses[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: s['bg'] as Color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(s['icon'] as String, style: const TextStyle(fontSize: 20)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s['count'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: s['color'] as Color,
                    ),
                  ),
                  Text(
                    s['label'] as String,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: s['color'] as Color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExportOptions() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.green),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            icon: const Icon(
              Icons.table_chart_outlined,
              color: AppColors.green,
              size: 18,
            ),
            label: Text(
              'Export as CSV',
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.green,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            icon: const Icon(
              Icons.picture_as_pdf_outlined,
              color: AppColors.red,
              size: 18,
            ),
            label: Text(
              'Export as PDF',
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.red,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCityCard(Map<String, dynamic> c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                c['city'] as String,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.dark,
                ),
              ),
              Text(
                '${((c['pct'] as double) * 100).toInt()}%',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: AppColors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: c['pct'] as double,
              backgroundColor: AppColors.border,
              color: AppColors.red,
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCityStat('❤️', '${c['donations']}', 'Donations'),
              _buildCityStat('🙋', '${c['volunteers']}', 'Volunteers'),
              _buildCityStat('📅', '${c['camps']}', 'Camps'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCityStat(String icon, String value, String label) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 2),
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

  Widget _buildVolunteerSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildVolSummaryCard(
            '143',
            'Active',
            AppColors.green,
            AppColors.greenLight,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildVolSummaryCard(
            '89%',
            'Avg Rate',
            AppColors.blue,
            AppColors.blueLight,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildVolSummaryCard(
            '1,284',
            'Tasks Done',
            AppColors.red,
            AppColors.redLight,
          ),
        ),
      ],
    );
  }

  Widget _buildVolSummaryCard(
    String value,
    String label,
    Color color,
    Color bg,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(label, style: GoogleFonts.poppins(fontSize: 9, color: color)),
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

  Widget _buildForecastTab() {
    final shortageAlerts = [
      {
        'blood': 'O-',
        'city': 'Chennai',
        'level': 'Critical',
        'deadline': 'Feb 28',
        'color': AppColors.red,
        'bg': AppColors.redLight,
        'action': 'Schedule camp immediately',
        'stock': 0.12,
      },
      {
        'blood': 'AB-',
        'city': 'Mumbai',
        'level': 'Warning',
        'deadline': 'Mar 5',
        'color': AppColors.orange,
        'bg': AppColors.orangeLight,
        'action': 'Plan donor outreach this week',
        'stock': 0.28,
      },
      {
        'blood': 'B-',
        'city': 'Delhi',
        'level': 'Watch',
        'deadline': 'Mar 12',
        'color': AppColors.blue,
        'bg': AppColors.blueLight,
        'action': 'Monitor closely — consider camp',
        'stock': 0.41,
      },
    ];

    final bloodGroupForecast = [
      {
        'group': 'O-',
        'level': 'Critical',
        'stock': 0.12,
        'color': AppColors.red,
      },
      {
        'group': 'AB-',
        'level': 'Low',
        'stock': 0.28,
        'color': AppColors.orange,
      },
      {'group': 'B-', 'level': 'Low', 'stock': 0.35, 'color': AppColors.orange},
      {
        'group': 'O+',
        'level': 'Medium',
        'stock': 0.55,
        'color': AppColors.blue,
      },
      {
        'group': 'A-',
        'level': 'Medium',
        'stock': 0.62,
        'color': AppColors.blue,
      },
      {'group': 'B+', 'level': 'Good', 'stock': 0.74, 'color': AppColors.green},
      {'group': 'A+', 'level': 'Good', 'stock': 0.81, 'color': AppColors.green},
      {
        'group': 'AB+',
        'level': 'High',
        'stock': 0.92,
        'color': AppColors.green,
      },
    ];

    // Historical + forecast data points
    final historicalData = [45.0, 52.0, 48.0, 61.0, 55.0, 67.0];
    final forecastData = [63.0, 58.0, 71.0];
    final allLabels = [
      'Sep',
      'Oct',
      'Nov',
      'Dec',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blue.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('📈', style: TextStyle(fontSize: 22)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Predictive Demand Intelligence',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'AI-powered shortage forecasting — next 90 days',
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          _buildSectionTitle('🔴 Shortage Alerts'),

          // Shortage alert cards
          ...shortageAlerts.map((alert) {
            return GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '📅 ${alert['action']}',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                    backgroundColor: alert['color'] as Color,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    action: SnackBarAction(
                      label: 'Create Camp',
                      textColor: Colors.white,
                      onPressed: () => Navigator.pushNamed(context, '/events'),
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: (alert['color'] as Color).withValues(alpha: 0.3),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: alert['bg'] as Color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              alert['blood'] as String,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: alert['color'] as Color,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '${alert['blood']} shortage — ${alert['city']}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.dark,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: alert['color'] as Color,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      alert['level'] as String,
                                      style: GoogleFonts.poppins(
                                        fontSize: 7,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '⚡ ${alert['action']}',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: alert['color'] as Color,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'by ${alert['deadline']}',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: alert['color'] as Color,
                              ),
                            ),
                            Text(
                              'Tap for action',
                              style: GoogleFonts.poppins(
                                fontSize: 8,
                                color: AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Current Stock Level',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                color: AppColors.gray,
                              ),
                            ),
                            Text(
                              '${((alert['stock'] as double) * 100).toInt()}%',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: alert['color'] as Color,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: alert['stock'] as double,
                            backgroundColor: AppColors.border,
                            color: alert['color'] as Color,
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),

          const SizedBox(height: 16),
          _buildSectionTitle('📊 Donation Trend + Forecast'),

          // Trend + Forecast Chart
          Container(
            padding: const EdgeInsets.all(16),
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
              children: [
                // Legend
                Row(
                  children: [
                    Container(width: 20, height: 3, color: AppColors.red),
                    const SizedBox(width: 6),
                    Text(
                      'Actual',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.gray,
                      ),
                    ),
                    const SizedBox(width: 16),
                    ...List.generate(
                      4,
                      (i) => Container(
                        width: 4,
                        height: 3,
                        margin: const EdgeInsets.only(right: 2),
                        color: AppColors.blue,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Forecast (AI)',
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
                        color: AppColors.blueLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'Sep — May',
                        style: GoogleFonts.poppins(
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 120,
                  child: CustomPaint(
                    painter: _ForecastChartPainter(
                      historicalData: historicalData,
                      forecastData: forecastData,
                    ),
                    child: Container(),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: allLabels.asMap().entries.map((entry) {
                    final isForecast = entry.key >= historicalData.length;
                    return Text(
                      entry.value,
                      style: GoogleFonts.poppins(
                        fontSize: 8,
                        color: isForecast ? AppColors.blue : AppColors.gray,
                        fontWeight: isForecast
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.blueLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.blue,
                        size: 14,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'AI predicts a 12% dip in donations during Mar–Apr. '
                          'Recommend scheduling 3 proactive camps.',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            color: AppColors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          _buildSectionTitle('🩸 Blood Group Forecast'),

          // Blood group grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.7,
            ),
            itemCount: bloodGroupForecast.length,
            itemBuilder: (context, index) {
              final item = bloodGroupForecast[index];
              final stock = item['stock'] as double;
              final color = item['color'] as Color;
              return Container(
                padding: const EdgeInsets.all(12),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item['group'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: color,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            item['level'] as String,
                            style: GoogleFonts.poppins(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Stock',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
                                color: AppColors.gray,
                              ),
                            ),
                            Text(
                              '${(stock * 100).toInt()}%',
                              style: GoogleFonts.poppins(
                                fontSize: 9,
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
                            value: stock,
                            backgroundColor: AppColors.border,
                            color: color,
                            minHeight: 5,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 16),

          // Proactive action button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/events'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                '📅 Schedule Proactive Camp Now',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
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
}

class _LineChartPainter extends CustomPainter {
  final List<double> data;
  _LineChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.red
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.red.withValues(alpha: 0.3),
          AppColors.red.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final max = data.reduce((a, b) => a > b ? a : b);
    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < data.length; i++) {
      final x = i * size.width / (data.length - 1);
      final y = size.height - (data[i] / max) * size.height;
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    final dotPaint = Paint()
      ..color = AppColors.red
      ..style = PaintingStyle.fill;
    final dotBorderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    for (int i = 0; i < data.length; i++) {
      final x = i * size.width / (data.length - 1);
      final y = size.height - (data[i] / max) * size.height;
      canvas.drawCircle(Offset(x, y), 5, dotBorderPaint);
      canvas.drawCircle(Offset(x, y), 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ForecastChartPainter extends CustomPainter {
  final List<double> historicalData;
  final List<double> forecastData;

  _ForecastChartPainter({
    required this.historicalData,
    required this.forecastData,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final allData = [...historicalData, ...forecastData];
    final max = allData.reduce((a, b) => a > b ? a : b);
    final total = allData.length;

    // Gradient fill for historical
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.red.withValues(alpha: 0.3),
          AppColors.red.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // Historical line
    final histPaint = Paint()
      ..color = AppColors.red
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Forecast line (dashed blue)
    final forecastPaint = Paint()
      ..color = AppColors.blue
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Divider line
    final dividerPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final histPath = Path();
    final fillPath = Path();
    final forecastPath = Path();

    // Draw historical path
    for (int i = 0; i < historicalData.length; i++) {
      final x = i * size.width / (total - 1);
      final y = size.height - (historicalData[i] / max) * size.height;
      if (i == 0) {
        histPath.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        histPath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    // Connect to forecast
    final lastHistX = (historicalData.length - 1) * size.width / (total - 1);
    final lastHistY = size.height - (historicalData.last / max) * size.height;

    fillPath.lineTo(lastHistX, size.height);
    fillPath.close();
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(histPath, histPaint);

    // Draw vertical divider
    canvas.drawLine(
      Offset(lastHistX, 0),
      Offset(lastHistX, size.height),
      dividerPaint,
    );

    // Draw forecast dashed line
    forecastPath.moveTo(lastHistX, lastHistY);
    for (int i = 0; i < forecastData.length; i++) {
      final x = (historicalData.length + i) * size.width / (total - 1);
      final y = size.height - (forecastData[i] / max) * size.height;
      forecastPath.lineTo(x, y);
    }

    // Draw dashed effect manually
    final forecastMetrics = forecastPath.computeMetrics().first;
    double distance = 0;
    bool draw = true;
    while (distance < forecastMetrics.length) {
      final next = (distance + 8).clamp(0.0, forecastMetrics.length);
      if (draw) {
        final segment = forecastMetrics.extractPath(distance, next);
        canvas.drawPath(segment, forecastPaint);
      }
      distance = next + 4;
      draw = !draw;
    }

    // Draw dots for historical
    final dotPaint = Paint()
      ..color = AppColors.red
      ..style = PaintingStyle.fill;
    final dotBorderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    for (int i = 0; i < historicalData.length; i++) {
      final x = i * size.width / (total - 1);
      final y = size.height - (historicalData[i] / max) * size.height;
      canvas.drawCircle(Offset(x, y), 5, dotBorderPaint);
      canvas.drawCircle(Offset(x, y), 3.5, dotPaint);
    }

    // Draw dots for forecast (blue hollow)
    final forecastDotPaint = Paint()
      ..color = AppColors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (int i = 0; i < forecastData.length; i++) {
      final x = (historicalData.length + i) * size.width / (total - 1);
      final y = size.height - (forecastData[i] / max) * size.height;
      canvas.drawCircle(Offset(x, y), 4, forecastDotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
