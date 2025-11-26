import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/quick_action_button.dart';
import '../../../../shared/widgets/chart_card.dart';
import '../../../../shared/widgets/member_list_tile.dart';
import '../../../../shared/widgets/status_badge.dart';

class NewDashboardPage extends StatefulWidget {
  const NewDashboardPage({super.key});

  @override
  State<NewDashboardPage> createState() => _NewDashboardPageState();
}

class _NewDashboardPageState extends State<NewDashboardPage> {
  @override
  Widget build(BuildContext context) {
    // Cache theme lookups
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      body: SafeArea(
        child: CustomScrollView(
          // Increase cache extent for smoother scrolling
          cacheExtent: 500,
          // Add physics for better scroll performance
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            // Simplified App Bar - Remove expensive title Column
            SliverAppBar(
              pinned: true,
              floating: false,
              elevation: 0,
              backgroundColor: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
              expandedHeight: 0,
              title: Text(
                'Dashboard',
                style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(20),
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 16, bottom: 8),
                  child: Text(
                    'Welcome back, Admin',
                    style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark 
                              ? AppTheme.textSecondaryDark 
                              : AppTheme.textSecondaryLight,
                        ),
                  ),
                ),
              ),
              actions: [
                // Notifications
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined),
                      onPressed: () {},
                    ),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // Profile
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: IconButton(
                    icon: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppTheme.primaryLightColor.withOpacity(0.2),
                      child: const Icon(
                        Icons.person,
                        size: 20,
                        color: AppTheme.primaryLightColor,
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            
            // Content - Use SliverPadding and SliverList for better performance
            const SliverPadding(padding: EdgeInsets.only(top: 8)),
            
            // Stats Grid
            SliverToBoxAdapter(child: _buildStatsGrid()),
            
            const SliverPadding(padding: EdgeInsets.symmetric(vertical: 24)),
            
            // Quick Actions
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const SectionHeader(title: 'Quick Actions'),
              ),
            ),
            SliverToBoxAdapter(child: _buildQuickActions()),
            
            const SliverPadding(padding: EdgeInsets.symmetric(vertical: 24)),
            
            // Revenue Chart
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const SectionHeader(
                  title: 'Monthly Revenue',
                  subtitle: 'Last 6 months performance',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: RepaintBoundary(
                  child: ChartCard(
                    title: '₹2,45,000',
                    subtitle: '+12.5% from last month',
                    chart: SimpleBarChart(
                      values: const [180000, 195000, 210000, 225000, 235000, 245000],
                      labels: const ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                      barColor: AppTheme.accentGreen,
                    ),
                  ),
                ),
              ),
            ),
            
            const SliverPadding(padding: EdgeInsets.symmetric(vertical: 24)),
            
            // Renewals Due
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SectionHeader(
                  title: 'Renewals Due This Week',
                  subtitle: '8 members',
                  onSeeAllTap: () {},
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildRenewalsList()),
            
            const SliverPadding(padding: EdgeInsets.symmetric(vertical: 24)),
            
            // Recent Activity
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SectionHeader(
                  title: 'Today\'s Check-ins',
                  subtitle: '42 members',
                  onSeeAllTap: () {},
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildRecentActivity()),
            
            const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
          ],
        ),
      ),
      
      // Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Add Member'),
      ),
      
    );
  }
  
  Widget _buildStatsGrid() {
    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Active Members',
                    value: '342',
                    icon: Icons.people,
                    iconColor: AppTheme.accentGreen,
                    showTrend: true,
                    trendValue: 8.5,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: 'Today\'s Check-ins',
                    value: '42',
                    icon: Icons.check_circle,
                    iconColor: AppTheme.accentBlue,
                    subtitle: 'Live tracking',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Monthly Revenue',
                    value: '₹2.4L',
                    icon: Icons.trending_up,
                    iconColor: AppTheme.accentOrange,
                    showTrend: true,
                    trendValue: 12.5,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: 'Renewals Due',
                    value: '8',
                    icon: Icons.notification_important,
                    iconColor: AppTheme.warningColor,
                    subtitle: 'This week',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildQuickActions() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        cacheExtent: 500, // Cache items for better scrolling performance
        itemCount: _quickActions.length,
        itemBuilder: (context, index) {
          final action = _quickActions[index];
          return Padding(
            padding: EdgeInsets.only(right: index < _quickActions.length - 1 ? 12 : 0),
            child: RepaintBoundary(
              child: QuickActionButton(
                label: action['label']!,
                icon: action['icon'] as IconData,
                onTap: () {
                  // Handle action based on label
                  // TODO: Implement actual navigation/actions
                },
                iconColor: action['color'] as Color,
              ),
            ),
          );
        },
      ),
    );
  }
  
  // Cache quick actions to avoid rebuilding - using static const for better performance
  static const List<Map<String, dynamic>> _quickActions = [
    {
      'label': 'Add Member',
      'icon': Icons.person_add,
      'color': AppTheme.accentGreen,
    },
    {
      'label': 'Renew',
      'icon': Icons.refresh,
      'color': AppTheme.accentBlue,
    },
    {
      'label': 'Payment',
      'icon': Icons.payment,
      'color': AppTheme.accentOrange,
    },
    {
      'label': 'Check-in',
      'icon': Icons.qr_code_scanner,
      'color': AppTheme.accentPurple,
    },
    {
      'label': 'Reports',
      'icon': Icons.analytics,
      'color': AppTheme.infoColor,
    },
  ];
  
  Widget _buildRenewalsList() {
    return Column(
      children: [
        RepaintBoundary(
          child: MemberListTile(
            name: 'Rahul Sharma',
            membershipType: 'Monthly Plan',
            expiryDate: 'Expires in 2 days',
            status: BadgeStatus.active,
            showPaymentDue: true,
            onTap: () {},
          ),
        ),
        RepaintBoundary(
          child: MemberListTile(
            name: 'Priya Patel',
            membershipType: '3 Month Plan',
            expiryDate: 'Expires in 4 days',
            status: BadgeStatus.active,
            showPaymentDue: true,
            onTap: () {},
          ),
        ),
        RepaintBoundary(
          child: MemberListTile(
            name: 'Amit Kumar',
            membershipType: 'Monthly Plan',
            expiryDate: 'Expires in 6 days',
            status: BadgeStatus.active,
            showPaymentDue: true,
            onTap: () {},
          ),
        ),
      ],
    );
  }
  
  Widget _buildRecentActivity() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return RepaintBoundary(
      child: Container(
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
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildActivityItem(
              name: 'Raj Malhotra',
              time: '2 mins ago',
              action: 'Checked in',
              icon: Icons.login,
              iconColor: AppTheme.accentGreen,
            ),
            const Divider(height: 24),
            _buildActivityItem(
              name: 'Sneha Reddy',
              time: '15 mins ago',
              action: 'Completed workout',
              icon: Icons.fitness_center,
              iconColor: AppTheme.accentBlue,
            ),
            const Divider(height: 24),
            _buildActivityItem(
              name: 'Vikram Singh',
              time: '32 mins ago',
              action: 'Renewed membership',
              icon: Icons.check_circle,
              iconColor: AppTheme.accentOrange,
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildActivityItem({
    required String name,
    required String time,
    required String action,
    required IconData icon,
    required Color iconColor,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return RepaintBoundary(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  action,
                  style: theme.textTheme.bodySmall?.copyWith(
                        color: isDark 
                            ? AppTheme.textSecondaryDark 
                            : AppTheme.textSecondaryLight,
                      ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: theme.textTheme.bodySmall?.copyWith(
                  color: isDark 
                      ? AppTheme.textTertiaryDark 
                      : AppTheme.textTertiaryLight,
                ),
          ),
        ],
      ),
    );
  }
}

