import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/search_bar_widget.dart';
import '../../../../shared/widgets/stat_card.dart';

class EquipmentPage extends StatefulWidget {
  const EquipmentPage({super.key});

  @override
  State<EquipmentPage> createState() => _EquipmentPageState();
}

class _EquipmentPageState extends State<EquipmentPage> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Equipment Maintenance'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 16),
                
                // Stats
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Total Equipment',
                          value: '45',
                          icon: Icons.fitness_center,
                          iconColor: AppTheme.accentBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          title: 'Service Due',
                          value: '6',
                          icon: Icons.warning,
                          iconColor: AppTheme.warningColor,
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
                    hintText: 'Search equipment...',
                  ),
                ),
                
                const SizedBox(height: 16),
              ],
            ),
          ),
          
          // Equipment List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return _buildEquipmentCard(
                  name: _getEquipmentName(index),
                  location: _getLocation(index),
                  lastService: '${15 + index} days ago',
                  nextService: _getNextService(index),
                  condition: _getCondition(index),
                  onTap: () => _showEquipmentDetails(),
                );
              },
              childCount: 15,
            ),
          ),
          
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEquipmentSheet(),
        icon: const Icon(Icons.add),
        label: const Text('Add Equipment'),
      ),
    );
  }
  
  Widget _buildEquipmentCard({
    required String name,
    required String location,
    required String lastService,
    required String nextService,
    required String condition,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isServiceDue = nextService.contains('Due');
    
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isServiceDue 
                ? AppTheme.warningColor.withOpacity(0.3)
                : (isDark 
                    ? AppTheme.darkBorder.withOpacity(0.3) 
                    : AppTheme.lightBorder.withOpacity(0.5)),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.accentBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.fitness_center,
                    color: AppTheme.accentBlue,
                    size: 24,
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
                            Icons.location_on,
                            size: 14,
                            color: isDark 
                                ? AppTheme.textSecondaryDark 
                                : AppTheme.textSecondaryLight,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            location,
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
                _buildConditionBadge(condition),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Last Service',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark 
                                  ? AppTheme.textTertiaryDark 
                                  : AppTheme.textTertiaryLight,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        lastService,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Next Service',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark 
                                  ? AppTheme.textTertiaryDark 
                                  : AppTheme.textTertiaryLight,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          if (isServiceDue)
                            Icon(
                              Icons.warning,
                              size: 16,
                              color: AppTheme.warningColor,
                            ),
                          if (isServiceDue) const SizedBox(width: 4),
                          Text(
                            nextService,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: isServiceDue 
                                      ? AppTheme.warningColor 
                                      : null,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildConditionBadge(String condition) {
    Color color;
    switch (condition.toLowerCase()) {
      case 'excellent':
        color = AppTheme.accentGreen;
        break;
      case 'good':
        color = AppTheme.accentBlue;
        break;
      case 'fair':
        color = AppTheme.warningColor;
        break;
      default:
        color = AppTheme.errorColor;
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        condition,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  String _getEquipmentName(int index) {
    final names = [
      'Treadmill #1',
      'Bench Press',
      'Rowing Machine',
      'Elliptical #2',
      'Leg Press',
      'Cable Machine',
      'Dumbbells Set',
      'Smith Machine',
      'Treadmill #2',
      'Bike #1',
    ];
    return names[index % names.length];
  }
  
  String _getLocation(int index) {
    final locations = ['Floor 1 - Cardio', 'Floor 2 - Strength', 'Floor 1 - Free Weights'];
    return locations[index % locations.length];
  }
  
  String _getNextService(int index) {
    return index % 4 == 0 ? 'Due in 2 days' : '${15 + index} days';
  }
  
  String _getCondition(int index) {
    final conditions = ['Excellent', 'Good', 'Fair', 'Needs Repair'];
    return conditions[index % conditions.length];
  }
  
  void _showEquipmentDetails() {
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
                      'Equipment Details',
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
                      _buildInfoRow('Equipment', 'Treadmill #1'),
                      _buildInfoRow('Brand', 'TechnoGym'),
                      _buildInfoRow('Model', 'MyRun'),
                      _buildInfoRow('Purchase Date', '15 Jan 2022'),
                      _buildInfoRow('Location', 'Floor 1 - Cardio'),
                      _buildInfoRow('Condition', 'Good'),
                      _buildInfoRow('Last Service', '15 days ago'),
                      _buildInfoRow('Next Service', 'Due in 15 days'),
                      const SizedBox(height: 24),
                      Text(
                        'Maintenance History',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      _buildMaintenanceLog(
                        '15 Nov 2024',
                        'Regular maintenance',
                        'All parts checked and lubricated',
                      ),
                      _buildMaintenanceLog(
                        '15 Aug 2024',
                        'Belt replacement',
                        'Running belt replaced',
                      ),
                      _buildMaintenanceLog(
                        '15 May 2024',
                        'Regular maintenance',
                        'Cleaned and inspected',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.history),
                        label: const Text('Log Service'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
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
  
  Widget _buildMaintenanceLog(String date, String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.lightBorder.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.check_circle,
                size: 16,
                color: AppTheme.accentGreen,
              ),
              const SizedBox(width: 8),
              Text(
                date,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondaryLight,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            description,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showAddEquipmentSheet() {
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
                'Add New Equipment',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 24),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Equipment Name',
                  prefixIcon: Icon(Icons.fitness_center),
                ),
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Brand',
                  prefixIcon: Icon(Icons.label),
                ),
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Location',
                  prefixIcon: Icon(Icons.location_on),
                ),
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Purchase Date',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Add Equipment'),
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

