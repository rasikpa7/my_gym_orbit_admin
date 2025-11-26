import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/search_bar_widget.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../../shared/widgets/status_badge.dart';

class TrainersPage extends StatefulWidget {
  const TrainersPage({super.key});

  @override
  State<TrainersPage> createState() => _TrainersPageState();
}

class _TrainersPageState extends State<TrainersPage> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Trainers'),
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
                
                // Search Bar
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SearchBarWidget(
                    hintText: 'Search trainers...',
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Stats
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Total Trainers',
                          value: '8',
                          icon: Icons.people,
                          iconColor: AppTheme.accentBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: StatCard(
                          title: 'Active Today',
                          value: '6',
                          icon: Icons.check_circle,
                          iconColor: AppTheme.accentGreen,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                const SectionHeader(title: 'All Trainers'),
              ],
            ),
          ),
          
          // Trainers List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return _buildTrainerCard(
                  name: _getTrainerName(index),
                  specialization: _getSpecialization(index),
                  membersAssigned: 25 - index * 2,
                  sessionsToday: 6 - (index % 3),
                  rating: 4.5 - (index * 0.1),
                  isActive: index % 3 != 2,
                  onTap: () => _navigateToTrainerProfile(),
                );
              },
              childCount: 8,
            ),
          ),
          
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.person_add),
        label: const Text('Add Trainer'),
      ),
    );
  }
  
  Widget _buildTrainerCard({
    required String name,
    required String specialization,
    required int membersAssigned,
    required int sessionsToday,
    required double rating,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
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
          children: [
            Row(
              children: [
                // Avatar
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppTheme.primaryLightColor.withOpacity(0.1),
                      child: Text(
                        name[0].toUpperCase(),
                        style: TextStyle(
                          color: AppTheme.primaryLightColor,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    if (isActive)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: BoxDecoration(
                            color: AppTheme.accentGreen,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark 
                                  ? AppTheme.darkCard 
                                  : AppTheme.lightCard,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                
                // Trainer Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        specialization,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark 
                                  ? AppTheme.textSecondaryDark 
                                  : AppTheme.textSecondaryLight,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            size: 16,
                            color: AppTheme.warningColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            rating.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Status Badge
                StatusBadge(
                  status: isActive ? BadgeStatus.active : BadgeStatus.inactive,
                  compact: true,
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            
            // Stats Row
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.people,
                    membersAssigned.toString(),
                    'Members',
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: isDark 
                      ? AppTheme.darkBorder 
                      : AppTheme.lightBorder,
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.fitness_center,
                    sessionsToday.toString(),
                    'Today',
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: isDark 
                      ? AppTheme.darkBorder 
                      : AppTheme.lightBorder,
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    Icons.schedule,
                    '${8 - (sessionsToday % 3)}h',
                    'Hours',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      children: [
        Icon(
          icon,
          size: 20,
          color: isDark 
              ? AppTheme.textSecondaryDark 
              : AppTheme.textSecondaryLight,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isDark 
                    ? AppTheme.textSecondaryDark 
                    : AppTheme.textSecondaryLight,
              ),
        ),
      ],
    );
  }
  
  void _navigateToTrainerProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TrainerProfilePage(),
      ),
    );
  }
  
  String _getTrainerName(int index) {
    final names = [
      'John Doe',
      'Jane Smith',
      'Mike Wilson',
      'Sarah Johnson',
      'David Brown',
      'Emily Davis',
      'Chris Miller',
      'Lisa Anderson',
    ];
    return names[index % names.length];
  }
  
  String _getSpecialization(int index) {
    final specs = [
      'Strength & Conditioning',
      'Yoga & Flexibility',
      'Cardio & Weight Loss',
      'Powerlifting',
      'CrossFit',
      'Bodybuilding',
      'Functional Training',
      'Sports Performance',
    ];
    return specs[index % specs.length];
  }
}

class TrainerProfilePage extends StatelessWidget {
  const TrainerProfilePage({super.key});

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
                          'JD',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryLightColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'John Doe',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Strength & Conditioning Specialist',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.star,
                            color: AppTheme.warningColor,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            '4.8',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            '(128 reviews)',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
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
                          'Members',
                          '25',
                          Icons.people,
                          AppTheme.accentBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat(
                          context,
                          'Sessions',
                          '156',
                          Icons.fitness_center,
                          AppTheme.accentGreen,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickStat(
                          context,
                          'Experience',
                          '8 Yrs',
                          Icons.workspace_premium,
                          AppTheme.accentOrange,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // About Section
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'About',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Certified personal trainer with 8+ years of experience in strength and conditioning. Specialized in powerlifting and functional training. Passionate about helping clients achieve their fitness goals.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isDark 
                              ? AppTheme.textSecondaryDark 
                              : AppTheme.textSecondaryLight,
                        ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Certifications
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Certifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _buildCertificationsList(),
                
                const SizedBox(height: 24),
                
                // Schedule
                const SectionHeader(title: 'Today\'s Schedule'),
                _buildScheduleList(context),
                
                const SizedBox(height: 24),
                
                // Assigned Members
                SectionHeader(
                  title: 'Assigned Members',
                  subtitle: '25 members',
                  onSeeAllTap: () {},
                ),
                _buildMembersList(),
                
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.schedule),
        label: const Text('View Schedule'),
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
  
  Widget _buildCertificationsList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildCertItem('NASM Certified Personal Trainer'),
          _buildCertItem('ISSA Strength & Conditioning'),
          _buildCertItem('CrossFit Level 2 Trainer'),
          _buildCertItem('Nutrition Coach Certified'),
        ],
      ),
    );
  }
  
  Widget _buildCertItem(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            Icons.verified,
            size: 20,
            color: AppTheme.accentGreen,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title),
          ),
        ],
      ),
    );
  }
  
  Widget _buildScheduleList(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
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
        children: [
          _buildScheduleItem(context, '6:00 AM - 7:00 AM', 'Rahul Sharma', true),
          const Divider(height: 24),
          _buildScheduleItem(context, '7:30 AM - 8:30 AM', 'Priya Patel', true),
          const Divider(height: 24),
          _buildScheduleItem(context, '9:00 AM - 10:00 AM', 'Amit Kumar', false),
          const Divider(height: 24),
          _buildScheduleItem(context, '5:00 PM - 6:00 PM', 'Sneha Reddy', false),
        ],
      ),
    );
  }
  
  Widget _buildScheduleItem(BuildContext context, String time, String member, bool isCompleted) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: (isCompleted 
                ? AppTheme.accentGreen 
                : AppTheme.accentBlue).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isCompleted ? Icons.check_circle : Icons.schedule,
            color: isCompleted ? AppTheme.accentGreen : AppTheme.accentBlue,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: isDark 
                          ? AppTheme.textSecondaryDark 
                          : AppTheme.textSecondaryLight,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                member,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      decoration: isCompleted 
                          ? TextDecoration.lineThrough 
                          : null,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildMembersList() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return _buildMemberAvatar('Member ${index + 1}');
        },
      ),
    );
  }
  
  Widget _buildMemberAvatar(String name) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppTheme.primaryLightColor.withOpacity(0.1),
            child: Text(
              name[0],
              style: TextStyle(
                color: AppTheme.primaryLightColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

