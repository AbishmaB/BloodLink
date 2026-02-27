import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<Map<String, dynamic>> _emergencies = [
    {
      'id': 'EMR001',
      'blood': 'O-',
      'name': 'Kavitha Rajan',
      'hospital': 'St. Thomas Hospital',
      'city': 'Chennai',
      'units': 3,
      'urgency': 'Critical',
      'status': 'Active',
      'timeLeft': 720,
      'addedAt': '11:47 PM',
      'phone': '+91 98765 43210',
      'escalated': false,
    },
    {
      'id': 'EMR002',
      'blood': 'AB-',
      'name': 'Rajan Pillai',
      'hospital': 'Apollo Hospital',
      'city': 'Chennai',
      'units': 2,
      'urgency': 'Critical',
      'status': 'Active',
      'timeLeft': 480,
      'addedAt': '11:52 PM',
      'phone': '+91 91234 56789',
      'escalated': false,
    },
    {
      'id': 'EMR003',
      'blood': 'B+',
      'name': 'Suresh Kumar',
      'hospital': 'Fortis Hospital',
      'city': 'Mumbai',
      'units': 1,
      'urgency': 'Urgent',
      'status': 'In Progress',
      'timeLeft': 960,
      'addedAt': '11:38 PM',
      'phone': '+91 99887 76655',
      'escalated': false,
    },
    {
      'id': 'EMR004',
      'blood': 'A+',
      'name': 'Meera Devi',
      'hospital': 'MIOT Hospital',
      'city': 'Chennai',
      'units': 2,
      'urgency': 'Urgent',
      'status': 'Active',
      'timeLeft': 1140,
      'addedAt': '11:28 PM',
      'phone': '+91 97654 32109',
      'escalated': false,
    },
  ];

  final List<Map<String, dynamic>> _resolvedToday = [
    {
      'blood': 'O+',
      'name': 'Anita S.',
      'hospital': 'Apollo',
      'resolvedIn': '8 min',
      'time': '10:22 PM',
    },
    {
      'blood': 'B-',
      'name': 'Karthik M.',
      'hospital': 'Fortis',
      'resolvedIn': '14 min',
      'time': '9:45 PM',
    },
    {
      'blood': 'A-',
      'name': 'Priya R.',
      'hospital': 'St. Thomas',
      'resolvedIn': '6 min',
      'time': '8:30 PM',
    },
  ];

  late List<AnimationController> _timerControllers;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _timerControllers = List.generate(_emergencies.length, (index) {
      return AnimationController(
        vsync: this,
        duration: Duration(seconds: _emergencies[index]['timeLeft']),
      )..forward();
    });

    _startCountdowns();
  }

  void _startCountdowns() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        for (int i = 0; i < _emergencies.length; i++) {
          if (_emergencies[i]['status'] == 'Active' ||
              _emergencies[i]['status'] == 'In Progress') {
            if (_emergencies[i]['timeLeft'] > 0) {
              _emergencies[i]['timeLeft']--;
            } else {
              _emergencies[i]['escalated'] = true;
              _emergencies[i]['status'] = 'Escalated';
            }
          }
        }
      });
      return mounted;
    });
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Color _urgencyColor(String urgency) {
    switch (urgency) {
      case 'Critical':
        return AppColors.red;
      case 'Urgent':
        return AppColors.orange;
      default:
        return AppColors.gray;
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Active':
        return AppColors.red;
      case 'In Progress':
        return AppColors.blue;
      case 'Escalated':
        return AppColors.redDark;
      case 'Resolved':
        return AppColors.green;
      default:
        return AppColors.gray;
    }
  }

  int get _activeCount => _emergencies
      .where((e) => e['status'] == 'Active' || e['status'] == 'In Progress')
      .length;

  int get _escalatedCount =>
      _emergencies.where((e) => e['status'] == 'Escalated').length;

  @override
  void dispose() {
    _pulseController.dispose();
    for (final c in _timerControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStatsStrip(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionLabel(
                      '🚨 CRITICAL — Immediate Action Required',
                      AppColors.red,
                    ),
                    ..._emergencies
                        .where((e) => e['urgency'] == 'Critical')
                        .map((e) => _buildEmergencyCard(e))
                        .toList(),
                    const SizedBox(height: 8),
                    _buildSectionLabel(
                      '⚠️ URGENT — Response Needed',
                      AppColors.orange,
                    ),
                    ..._emergencies
                        .where((e) => e['urgency'] == 'Urgent')
                        .map((e) => _buildEmergencyCard(e))
                        .toList(),
                    const SizedBox(height: 8),
                    _buildSectionLabel('✅ Resolved Today', AppColors.green),
                    _buildResolvedSection(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.red,
        boxShadow: [
          BoxShadow(
            color: AppColors.red.withValues(alpha: 0.6),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🚨 Emergency Response Center',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '$_activeCount active • $_escalatedCount escalated',
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          // Pulsing live indicator
          ScaleTransition(
            scale: _pulseAnimation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white38),
              ),
              child: Row(
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'LIVE',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsStrip() {
    final active = _emergencies.where((e) => e['status'] == 'Active').length;
    final inProgress = _emergencies
        .where((e) => e['status'] == 'In Progress')
        .length;
    final escalated = _emergencies
        .where((e) => e['status'] == 'Escalated')
        .length;

    return Container(
      color: const Color(0xFF1A1A1A),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatChip('$active', 'Active', AppColors.red),
          _buildStatDivider(),
          _buildStatChip('$inProgress', 'In Progress', AppColors.blue),
          _buildStatDivider(),
          _buildStatChip('$escalated', 'Escalated', const Color(0xFF8B0000)),
          _buildStatDivider(),
          _buildStatChip(
            '${_resolvedToday.length}',
            'Resolved',
            AppColors.green,
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 9, color: Colors.white54),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(width: 1, height: 32, color: Colors.white12);
  }

  Widget _buildSectionLabel(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: Colors.white70,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyCard(Map<String, dynamic> e) {
    final isCritical = e['urgency'] == 'Critical';
    final isEscalated = e['status'] == 'Escalated';
    final timeLeft = e['timeLeft'] as int;
    final isLow = timeLeft < 180;

    return ScaleTransition(
      scale: isCritical && !isEscalated
          ? _pulseAnimation
          : const AlwaysStoppedAnimation(1.0),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: isEscalated
              ? const Color(0xFF3D0000)
              : const Color(0xFF1C1C1C),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isEscalated
                ? const Color(0xFF8B0000)
                : isCritical
                ? AppColors.red.withValues(alpha: 0.7)
                : AppColors.orange.withValues(alpha: 0.5),
            width: isCritical ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isCritical
                  ? AppColors.red.withValues(alpha: 0.2)
                  : Colors.transparent,
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            // Top section
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Blood group
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: isCritical
                          ? AppColors.red.withValues(alpha: 0.2)
                          : AppColors.orange.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isCritical
                            ? AppColors.red.withValues(alpha: 0.5)
                            : AppColors.orange.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        e['blood'],
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: isCritical ? AppColors.red : AppColors.orange,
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
                              e['name'],
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (isCritical)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.red,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  '🚨 CRITICAL',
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
                          '${e['hospital']} • ${e['city']}',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: Colors.white54,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${e['units']} unit(s) required • Added ${e['addedAt']}',
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            color: Colors.white38,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Countdown timer
            if (e['status'] != 'Resolved')
              Container(
                margin: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isEscalated
                      ? const Color(0xFF5C0000)
                      : isLow
                      ? AppColors.red.withValues(alpha: 0.15)
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isEscalated
                        ? const Color(0xFF8B0000)
                        : isLow
                        ? AppColors.red.withValues(alpha: 0.4)
                        : Colors.white12,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isEscalated
                          ? Icons.warning_rounded
                          : Icons.timer_outlined,
                      color: isEscalated
                          ? const Color(0xFFFF4444)
                          : isLow
                          ? AppColors.red
                          : Colors.white54,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isEscalated
                            ? '🔴 ESCALATED — Manager notified'
                            : 'Response needed in',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: isEscalated
                              ? const Color(0xFFFF4444)
                              : Colors.white54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (!isEscalated)
                      Text(
                        _formatTime(timeLeft),
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: isLow ? AppColors.red : Colors.white,
                        ),
                      ),
                  ],
                ),
              ),

            // Action buttons
            Container(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Row(
                children: [
                  if (e['status'] != 'Resolved' && !isEscalated) ...[
                    Expanded(
                      child: _buildActionButton(
                        '🎯 Find Donor',
                        AppColors.blue,
                        () => _showDonorMatch(e),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildActionButton(
                        '📞 Call Hospital',
                        AppColors.green,
                        () => _showSnackbar(
                          '📞 Calling ${e['hospital']}...',
                          AppColors.green,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildIconButton(
                      Icons.warning_amber_rounded,
                      AppColors.orange,
                      () => setState(() {
                        e['status'] = 'Escalated';
                        e['escalated'] = true;
                      }),
                    ),
                  ] else if (isEscalated) ...[
                    Expanded(
                      child: _buildActionButton(
                        '📞 Call Manager',
                        const Color(0xFFFF4444),
                        () => _showSnackbar(
                          '📞 Calling City Manager...',
                          AppColors.red,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildActionButton(
                        '✅ Mark Resolved',
                        AppColors.green,
                        () => setState(() {
                          e['status'] = 'Resolved';
                          _resolvedToday.insert(0, {
                            'blood': e['blood'],
                            'name': e['name'],
                            'hospital': e['hospital'],
                            'resolvedIn': 'Just now',
                            'time': 'Now',
                          });
                        }),
                      ),
                    ),
                  ] else ...[
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColors.green.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.green.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          '✅ Resolved',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: color,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
    );
  }

  Widget _buildResolvedSection() {
    return Column(
      children: _resolvedToday.map((r) {
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.green.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.green.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.green.withValues(alpha: 0.3),
                  ),
                ),
                child: Center(
                  child: Text(
                    r['blood'],
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r['name'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      r['hospital'],
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: Colors.white38,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.green.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '✅ ${r['resolvedIn']}',
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: AppColors.green,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    r['time'],
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: Colors.white38,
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

  void _showDonorMatch(Map<String, dynamic> req) {
    final donors = [
      {
        'name': 'Arjun Sharma',
        'distance': '1.2 km',
        'phone': '+91 98765 43210',
        'last': '4 months ago',
      },
      {
        'name': 'Karthik Raja',
        'distance': '2.8 km',
        'phone': '+91 97654 32109',
        'last': '5 months ago',
      },
      {
        'name': 'Meera Pillai',
        'distance': '4.1 km',
        'phone': '+91 92109 87654',
        'last': '4 months ago',
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1C1C1C),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.blue.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('🎯', style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Matched Donors — ${req['blood']}',
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        '${donors.length} eligible donors nearby',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...List.generate(donors.length, (index) {
              final donor = donors[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF252525),
                  borderRadius: BorderRadius.circular(14),
                  border: index == 0
                      ? Border.all(
                          color: AppColors.green.withValues(alpha: 0.5),
                        )
                      : Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.red.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          donor['name']!.substring(0, 1),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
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
                          Row(
                            children: [
                              Text(
                                donor['name']!,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              if (index == 0) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.green,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    'Best',
                                    style: GoogleFonts.poppins(
                                      fontSize: 7,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Text(
                            '${donor['distance']} • Last donated ${donor['last']}',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white38,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                        setState(() => req['status'] = 'In Progress');
                        _showSnackbar(
                          '📞 Contacting ${donor['name']}...',
                          AppColors.green,
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.green,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Contact',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showSnackbar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
