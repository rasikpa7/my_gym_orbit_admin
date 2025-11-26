import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/search_bar_widget.dart';
import '../../../../shared/widgets/filter_chip_widget.dart';
import '../../../../shared/widgets/status_badge.dart';
import '../../../../shared/widgets/stat_card.dart';

class LeadsPage extends StatefulWidget {
  const LeadsPage({super.key});

  @override
  State<LeadsPage> createState() => _LeadsPageState();
}

class _LeadsPageState extends State<LeadsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedFilter = 'All';
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Leads & CRM'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Hot'),
            Tab(text: 'Warm'),
            Tab(text: 'Cold'),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          
          // Stats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Total Leads',
                    value: '48',
                    icon: Icons.people_outline,
                    iconColor: AppTheme.accentBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: 'Conversion',
                    value: '32%',
                    icon: Icons.trending_up,
                    iconColor: AppTheme.accentGreen,
                    showTrend: true,
                    trendValue: 5.2,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Search
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SearchBarWidget(
              hintText: 'Search leads...',
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Leads List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildLeadsList(null),
                _buildLeadsList(BadgeStatus.hot),
                _buildLeadsList(BadgeStatus.warm),
                _buildLeadsList(BadgeStatus.cold),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddLeadSheet(),
        icon: const Icon(Icons.person_add),
        label: const Text('Add Lead'),
      ),
    );
  }
  
  Widget _buildLeadsList(BadgeStatus? filterStatus) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 12,
      itemBuilder: (context, index) {
        final status = filterStatus ?? _getLeadStatus(index);
        return _buildLeadCard(
          name: 'Lead ${index + 1}',
          phone: '+91 98765 432${10 + index}',
          source: _getSource(index),
          status: status,
          lastContact: '${index + 1} days ago',
          followUpDate: _getFollowUpDate(index),
          onTap: () => _showLeadDetails(),
        );
      },
    );
  }
  
  Widget _buildLeadCard({
    required String name,
    required String phone,
    required String source,
    required BadgeStatus status,
    required String lastContact,
    required String? followUpDate,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isFollowUpDue = followUpDate != null;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: _getStatusColor(status).withOpacity(0.1),
                  child: Text(
                    name[0].toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(status),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.phone,
                            size: 14,
                            color: isDark 
                                ? AppTheme.textSecondaryDark 
                                : AppTheme.textSecondaryLight,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            phone,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: isDark 
                                      ? AppTheme.textSecondaryDark 
                                      : AppTheme.textSecondaryLight,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                StatusBadge(status: status, compact: true),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.accentBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    source,
                    style: TextStyle(
                      color: AppTheme.accentBlue,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.access_time,
                  size: 14,
                  color: isDark 
                      ? AppTheme.textTertiaryDark 
                      : AppTheme.textTertiaryLight,
                ),
                const SizedBox(width: 4),
                Text(
                  lastContact,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark 
                            ? AppTheme.textTertiaryDark 
                            : AppTheme.textTertiaryLight,
                      ),
                ),
                if (isFollowUpDue) ...[
                  const Spacer(),
                  Icon(
                    Icons.notification_important,
                    size: 14,
                    color: AppTheme.warningColor,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    followUpDate,
                    style: TextStyle(
                      color: AppTheme.warningColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _makeCall(phone),
                    icon: const Icon(Icons.phone, size: 16),
                    label: const Text('Call'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _sendWhatsApp(phone),
                    icon: const Icon(Icons.chat, size: 16),
                    label: const Text('WhatsApp'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accentGreen,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getStatusColor(BadgeStatus status) {
    switch (status) {
      case BadgeStatus.hot:
        return AppTheme.errorColor;
      case BadgeStatus.warm:
        return AppTheme.warningColor;
      case BadgeStatus.cold:
        return AppTheme.infoColor;
      default:
        return AppTheme.inactiveColor;
    }
  }
  
  BadgeStatus _getLeadStatus(int index) {
    final statuses = [
      BadgeStatus.hot,
      BadgeStatus.warm,
      BadgeStatus.cold,
      BadgeStatus.hot,
      BadgeStatus.warm,
    ];
    return statuses[index % statuses.length];
  }
  
  String _getSource(int index) {
    final sources = ['Instagram', 'Website', 'Referral', 'Walk-in', 'Facebook'];
    return sources[index % sources.length];
  }
  
  String? _getFollowUpDate(int index) {
    return index % 3 == 0 ? 'Due today' : null;
  }
  
  void _makeCall(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
  
  void _sendWhatsApp(String phone) async {
    final cleanPhone = phone.replaceAll(RegExp(r'[^\d+]'), '');
    final uri = Uri.parse('https://wa.me/$cleanPhone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
  
  void _showLeadDetails() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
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
                      'Lead Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: [
                      _buildDetailRow('Name', 'Rahul Sharma'),
                      _buildDetailRow('Phone', '+91 98765 43210'),
                      _buildDetailRow('Email', 'rahul@email.com'),
                      _buildDetailRow('Source', 'Instagram'),
                      _buildDetailRow('Interested In', 'Monthly Plan'),
                      _buildDetailRow('Follow-up Date', '20 Dec 2024'),
                      const SizedBox(height: 24),
                      Text(
                        'Notes',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      const TextField(
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Add notes about this lead...',
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Change Status',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: [
                          FilterChipWidget(
                            label: 'Hot',
                            isSelected: true,
                            onTap: () {},
                          ),
                          FilterChipWidget(
                            label: 'Warm',
                            isSelected: false,
                            onTap: () {},
                          ),
                          FilterChipWidget(
                            label: 'Cold',
                            isSelected: false,
                            onTap: () {},
                          ),
                          FilterChipWidget(
                            label: 'Converted',
                            isSelected: false,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Save Changes'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: AppTheme.textSecondaryLight,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
  
  void _showAddLeadSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add New Lead',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 24),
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
                  labelText: 'Source',
                  prefixIcon: Icon(Icons.source),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Add Lead'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

