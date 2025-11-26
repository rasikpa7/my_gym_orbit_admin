import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/search_bar_widget.dart';
import '../../../../shared/widgets/filter_chip_widget.dart';
import '../../../../shared/widgets/member_list_tile.dart';
import '../../../../shared/widgets/status_badge.dart';

class MembersListPage extends StatefulWidget {
  const MembersListPage({super.key});

  @override
  State<MembersListPage> createState() => _MembersListPageState();
}

class _MembersListPageState extends State<MembersListPage> {
  String selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> filters = [
    'All',
    'Active',
    'Expired',
    'Trial',
    'Monthly',
    '3 Month',
    'Annual',
  ];
  
  final Map<String, int> filterCounts = {
    'All': 342,
    'Active': 298,
    'Expired': 24,
    'Trial': 20,
    'Monthly': 150,
    '3 Month': 120,
    'Annual': 72,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Members'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: () => _showSortOptions(),
          ),
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () => _showFilterSheet(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBarWidget(
              hintText: 'Search members...',
              controller: _searchController,
              onChanged: (value) {
                // Handle search
              },
              showFilter: true,
              onFilterTap: () => _showFilterSheet(),
            ),
          ),
          
          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filters.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final filter = filters[index];
                return FilterChipWidget(
                  label: filter,
                  isSelected: selectedFilter == filter,
                  onTap: () {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                  count: filterCounts[filter],
                );
              },
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Members List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: 15,
              itemBuilder: (context, index) {
                return RepaintBoundary(
                  key: ValueKey('member_$index'),
                  child: MemberListTile(
                    name: _getMemberName(index),
                    membershipType: _getMembershipType(index),
                    expiryDate: _getExpiryDate(index),
                    status: _getStatus(index),
                    showPaymentDue: index % 5 == 0,
                    onTap: () => _navigateToMemberProfile(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToAddMember(),
        icon: const Icon(Icons.person_add),
        label: const Text('Add Member'),
      ),
    );
  }
  
  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildSortSheet(),
    );
  }
  
  Widget _buildSortSheet() {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sort By',
            style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildSortOption('Name (A-Z)', Icons.sort_by_alpha),
          _buildSortOption('Newest First', Icons.access_time),
          _buildSortOption('Expiry Date', Icons.calendar_today),
          _buildSortOption('Amount Paid', Icons.currency_rupee),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
  
  Widget _buildSortOption(String label, IconData icon) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
  
  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildFilterSheet(),
    );
  }
  
  Widget _buildFilterSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Filters',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Reset'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    _buildFilterSection('Status', [
                      'Active',
                      'Expired',
                      'Trial',
                      'Inactive',
                    ]),
                    const SizedBox(height: 24),
                    _buildFilterSection('Plan Type', [
                      'Monthly',
                      '3 Month',
                      '6 Month',
                      'Annual',
                    ]),
                    const SizedBox(height: 24),
                    _buildFilterSection('Payment Status', [
                      'Paid',
                      'Pending',
                      'Overdue',
                    ]),
                    const SizedBox(height: 24),
                    _buildFilterSection('Gender', [
                      'Male',
                      'Female',
                      'Other',
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Apply Filters'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildFilterSection(String title, List<String> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            return FilterChipWidget(
              label: option,
              isSelected: false,
              onTap: () {},
            );
          }).toList(),
        ),
      ],
    );
  }
  
  void _navigateToMemberProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MemberProfilePage(),
      ),
    );
  }
  
  void _navigateToAddMember() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddMemberPage(),
      ),
    );
  }
  
  String _getMemberName(int index) {
    final names = [
      'Rahul Sharma',
      'Priya Patel',
      'Amit Kumar',
      'Sneha Reddy',
      'Vikram Singh',
      'Anjali Gupta',
      'Raj Malhotra',
      'Pooja Desai',
      'Arjun Kapoor',
      'Divya Shah',
      'Karan Mehta',
      'Riya Nair',
      'Sanjay Verma',
      'Meera Iyer',
      'Nikhil Joshi',
    ];
    return names[index % names.length];
  }
  
  String _getMembershipType(int index) {
    final types = ['Monthly Plan', '3 Month Plan', 'Annual Plan'];
    return types[index % types.length];
  }
  
  String _getExpiryDate(int index) {
    final dates = [
      'Expires in 2 days',
      'Expires on 25 Dec',
      'Expires on 30 Dec',
      'Expired 3 days ago',
    ];
    return dates[index % dates.length];
  }
  
  BadgeStatus _getStatus(int index) {
    final statuses = [
      BadgeStatus.active,
      BadgeStatus.active,
      BadgeStatus.active,
      BadgeStatus.expired,
      BadgeStatus.trial,
    ];
    return statuses[index % statuses.length];
  }
}

// Member Profile Page
class MemberProfilePage extends StatelessWidget {
  const MemberProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      body: CustomScrollView(
        slivers: [
          // Profile Header
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Text(
                          'RS',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryLightColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Rahul Sharma',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const StatusBadge(
                        status: BadgeStatus.active,
                        customLabel: 'PREMIUM MEMBER',
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onPressed: () {},
              ),
            ],
          ),
          
          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                
                // Quick Stats
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildQuickStat(
                          context,
                          'Check-ins',
                          '156',
                          Icons.check_circle,
                          AppTheme.accentGreen,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat(
                          context,
                          'Sessions Left',
                          '8',
                          Icons.fitness_center,
                          AppTheme.accentBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat(
                          context,
                          'Days Active',
                          '245',
                          Icons.calendar_today,
                          AppTheme.accentOrange,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Personal Information
                _buildInfoSection(
                  context,
                  'Personal Information',
                  [
                    _InfoItem('Phone', '+91 98765 43210', Icons.phone),
                    _InfoItem('Email', 'rahul.sharma@email.com', Icons.email),
                    _InfoItem('DOB', '15 Jan 1995', Icons.cake),
                    _InfoItem('Gender', 'Male', Icons.person),
                    _InfoItem('Address', '123 MG Road, Bangalore', Icons.location_on),
                  ],
                ),
                
                // Membership Details
                _buildInfoSection(
                  context,
                  'Membership Details',
                  [
                    _InfoItem('Plan', 'Monthly Premium', Icons.card_membership),
                    _InfoItem('Start Date', '01 Dec 2024', Icons.calendar_today),
                    _InfoItem('Expiry Date', '31 Dec 2024', Icons.event),
                    _InfoItem('Amount', '₹2,500', Icons.currency_rupee),
                    _InfoItem('Trainer', 'John Doe', Icons.person),
                  ],
                ),
                
                // Quick Actions
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.refresh),
                          label: const Text('Renew Membership'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.payment),
                              label: const Text('Payment'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.history),
                              label: const Text('History'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildQuickStat(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark 
              ? AppTheme.darkBorder.withOpacity(0.3) 
              : AppTheme.lightBorder.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
  
  Widget _buildInfoSection(
    BuildContext context,
    String title,
    List<_InfoItem> items,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark 
                ? AppTheme.darkBorder.withOpacity(0.3) 
                : AppTheme.lightBorder.withOpacity(0.5),
            width: 1,
          ),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const Divider(height: 1),
            ...items.map((item) => _buildInfoRow(context, item)),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoRow(BuildContext context, _InfoItem item) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            item.icon,
            size: 20,
            color: isDark 
                ? AppTheme.textSecondaryDark 
                : AppTheme.textSecondaryLight,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isDark 
                        ? AppTheme.textSecondaryDark 
                        : AppTheme.textSecondaryLight,
                  ),
            ),
          ),
          Text(
            item.value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem {
  final String label;
  final String value;
  final IconData icon;
  
  _InfoItem(this.label, this.value, this.icon);
}

// Add Member Page (Basic form)
class AddMemberPage extends StatelessWidget {
  const AddMemberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Member'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Photo
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppTheme.primaryLightColor.withOpacity(0.1),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: AppTheme.primaryLightColor,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppTheme.accentGreen,
                      child: const Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Form Fields
            const TextField(
              decoration: InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Date of Birth',
                prefixIcon: Icon(Icons.cake),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Address',
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLines: 2,
            ),
            
            const SizedBox(height: 24),
            
            Text(
              'Membership Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            
            const TextField(
              decoration: InputDecoration(
                labelText: 'Membership Plan',
                prefixIcon: Icon(Icons.card_membership),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Amount',
                prefixIcon: Icon(Icons.currency_rupee),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Start Date',
                prefixIcon: Icon(Icons.calendar_today),
              ),
            ),
            
            const SizedBox(height: 32),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Add Member'),
                ),
              ),
            ),
            
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

