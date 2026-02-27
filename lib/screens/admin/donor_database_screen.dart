import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/app_colors.dart';

class DonorDatabaseScreen extends StatefulWidget {
  const DonorDatabaseScreen({super.key});

  @override
  State<DonorDatabaseScreen> createState() => _DonorDatabaseScreenState();
}

class _DonorDatabaseScreenState extends State<DonorDatabaseScreen> {
  final _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _selectedStatus = 'All';

  final List<String> _bloodGroups = [
    'All',
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-',
  ];
  final List<String> _statuses = ['All', 'Active', 'Unavailable', 'Inactive'];

  final List<Map<String, dynamic>> _allDonors = [
    {
      'name': 'Arjun Sharma',
      'blood': 'B+',
      'city': 'Chennai',
      'last': '4 months ago',
      'status': 'Active',
      'phone': '+91 98765 43210',
      'donations': 6,
    },
    {
      'name': 'Priya Menon',
      'blood': 'O+',
      'city': 'Mumbai',
      'last': '5 months ago',
      'status': 'Active',
      'phone': '+91 91234 56789',
      'donations': 4,
    },
    {
      'name': 'Ravi Kumar',
      'blood': 'A+',
      'city': 'Delhi',
      'last': '6 weeks ago',
      'status': 'Inactive',
      'phone': '+91 99887 76655',
      'donations': 2,
    },
    {
      'name': 'Sneha Iyer',
      'blood': 'AB+',
      'city': 'Bangalore',
      'last': '3 months ago',
      'status': 'Active',
      'phone': '+91 98001 23456',
      'donations': 8,
    },
    {
      'name': 'Karthik Raja',
      'blood': 'O-',
      'city': 'Chennai',
      'last': '4 months ago',
      'status': 'Active',
      'phone': '+91 97654 32109',
      'donations': 5,
    },
    {
      'name': 'Divya Nair',
      'blood': 'A-',
      'city': 'Hyderabad',
      'last': '2 months ago',
      'status': 'Unavailable',
      'phone': '+91 96543 21098',
      'donations': 3,
    },
    {
      'name': 'Rohit Verma',
      'blood': 'B-',
      'city': 'Mumbai',
      'last': '5 months ago',
      'status': 'Active',
      'phone': '+91 95432 10987',
      'donations': 7,
    },
    {
      'name': 'Ananya Das',
      'blood': 'AB-',
      'city': 'Kolkata',
      'last': '3 months ago',
      'status': 'Active',
      'phone': '+91 94321 09876',
      'donations': 1,
    },
    {
      'name': 'Vijay Krishnan',
      'blood': 'O+',
      'city': 'Chennai',
      'last': '6 months ago',
      'status': 'Inactive',
      'phone': '+91 93210 98765',
      'donations': 9,
    },
    {
      'name': 'Meera Pillai',
      'blood': 'B+',
      'city': 'Kochi',
      'last': '4 months ago',
      'status': 'Active',
      'phone': '+91 92109 87654',
      'donations': 4,
    },
  ];

  List<Map<String, dynamic>> get _filteredDonors {
    return _allDonors.where((donor) {
      final matchesSearch =
          _searchController.text.isEmpty ||
          donor['name'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          donor['city'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );
      final matchesBlood =
          _selectedFilter == 'All' || donor['blood'] == _selectedFilter;
      final matchesStatus =
          _selectedStatus == 'All' || donor['status'] == _selectedStatus;
      return matchesSearch && matchesBlood && matchesStatus;
    }).toList();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Active':
        return AppColors.green;
      case 'Unavailable':
        return AppColors.orange;
      case 'Inactive':
        return AppColors.gray;
      default:
        return AppColors.gray;
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'Active':
        return AppColors.greenLight;
      case 'Unavailable':
        return AppColors.orangeLight;
      case 'Inactive':
        return AppColors.light;
      default:
        return AppColors.light;
    }
  }

  void _showDonorDetail(Map<String, dynamic> donor) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _buildDonorDetailSheet(donor),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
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
            _buildSearchAndFilters(),
            _buildStatusChips(),
            _buildSummaryRow(),
            Expanded(child: _buildDonorList()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.red,
        onPressed: () => _showAddDonorDialog(),
        child: const Icon(Icons.person_add, color: Colors.white),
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
              'Donor Database',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Icon(Icons.download_outlined, color: Colors.white, size: 22),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      color: AppColors.red,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.gray, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                style: GoogleFonts.poppins(fontSize: 12, color: AppColors.dark),
                decoration: InputDecoration(
                  hintText: 'Search by name or city...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.gray,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (_searchController.text.isNotEmpty)
              GestureDetector(
                onTap: () => setState(() => _searchController.clear()),
                child: const Icon(Icons.close, color: AppColors.gray, size: 18),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChips() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          // Blood group chips
          SizedBox(
            height: 32,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _bloodGroups.length,
              itemBuilder: (context, index) {
                final selected = _selectedFilter == _bloodGroups[index];
                return GestureDetector(
                  onTap: () =>
                      setState(() => _selectedFilter = _bloodGroups[index]),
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
                      _bloodGroups[index],
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: selected ? Colors.white : AppColors.dark,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Status chips
          SizedBox(
            height: 30,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _statuses.length,
              itemBuilder: (context, index) {
                final selected = _selectedStatus == _statuses[index];
                return GestureDetector(
                  onTap: () =>
                      setState(() => _selectedStatus = _statuses[index]),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.dark : AppColors.light,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _statuses[index],
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : AppColors.gray,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow() {
    final filtered = _filteredDonors;
    final active = filtered.where((d) => d['status'] == 'Active').length;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Text(
            '${filtered.length} donors found',
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$active Active',
              style: GoogleFonts.poppins(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: AppColors.green,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonorList() {
    final donors = _filteredDonors;
    if (donors.isEmpty) {
      return Center(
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
              'Try a different filter or search term',
              style: GoogleFonts.poppins(fontSize: 11, color: AppColors.gray),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
      itemCount: donors.length,
      itemBuilder: (context, index) {
        final donor = donors[index];
        return GestureDetector(
          onTap: () => _showDonorDetail(donor),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Blood group circle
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
                // Name + city
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                        '${donor['city']} • ${donor['last']}',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: AppColors.gray,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.favorite,
                            color: AppColors.red,
                            size: 10,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${donor['donations']} donations',
                            style: GoogleFonts.poppins(
                              fontSize: 9,
                              color: AppColors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBg(donor['status']),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    donor['status'],
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: _statusColor(donor['status']),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDonorDetailSheet(Map<String, dynamic> donor) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          // Header
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: AppColors.redLight,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    donor['blood'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.red,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      donor['name'],
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.dark,
                      ),
                    ),
                    Text(
                      donor['city'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _statusBg(donor['status']),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  donor['status'],
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _statusColor(donor['status']),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Info grid
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildDetailStat('${donor['donations']}', 'Donations', '❤️'),
                _buildDetailStat(donor['blood'], 'Blood Group', '🩸'),
                _buildDetailStat(donor['city'], 'City', '📍'),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Phone
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.phone_outlined,
                  color: AppColors.red,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Text(
                  donor['phone'],
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.dark,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Call',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Last donation
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.history, color: AppColors.blue, size: 18),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Last Donation',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: AppColors.gray,
                      ),
                    ),
                    Text(
                      donor['last'],
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.dark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Action buttons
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
                    'Edit Profile',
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
                    '🩸 Request Donation',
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
    );
  }

  Widget _buildDetailStat(String value, String label, String icon) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 18)),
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

  void _showAddDonorDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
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
              const SizedBox(height: 16),
              Text(
                'Add New Donor',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.dark,
                ),
              ),
              const SizedBox(height: 16),
              _buildAddField('Full Name', '👤'),
              _buildAddField('Phone Number', '📞'),
              _buildAddField('City', '📍'),
              _buildAddField('Blood Group', '🩸'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Add Donor',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddField(String label, String icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.light,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.poppins(fontSize: 12, color: AppColors.gray),
            ),
          ],
        ),
      ),
    );
  }
}
