import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/chart_card.dart';
import '../../../../shared/widgets/stat_card.dart';
import '../../../../shared/widgets/filter_chip_widget.dart';

class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  String selectedPeriod = 'This Month';
  
  final List<String> periods = [
    'This Week',
    'This Month',
    'This Year',
    'Custom',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Analytics & Reports'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => _showExportOptions(),
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _showDateRangePicker(),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Period Selector
          SliverToBoxAdapter(
            child: SizedBox(
              height: 60,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: periods.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final period = periods[index];
                  return FilterChipWidget(
                    label: period,
                    isSelected: selectedPeriod == period,
                    icon: period == 'Custom' ? Icons.date_range : null,
                    onTap: () {
                      setState(() {
                        selectedPeriod = period;
                      });
                      if (period == 'Custom') {
                        _showDateRangePicker();
                      }
                    },
                  );
                },
              ),
            ),
          ),
          
          // Key Metrics
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Key Metrics',
                  subtitle: 'Performance overview',
                ),
                _buildKeyMetrics(),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Revenue Chart
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Revenue Trends',
                  subtitle: 'Monthly performance',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ChartCard(
                    title: '₹2,45,000',
                    subtitle: '+12.5% from last month',
                    chart: SimpleLineChart(
                      values: [180000, 195000, 210000, 225000, 235000, 245000],
                      labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
                      lineColor: AppTheme.accentGreen,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Member Plan Distribution
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Member Distribution',
                  subtitle: 'By membership plan',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildPieChartCard(),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Attendance Trends
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Attendance Trends',
                  subtitle: 'Daily check-ins',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ChartCard(
                    title: 'Average: 42 per day',
                    subtitle: 'Peak: Monday (58)',
                    chart: SimpleBarChart(
                      values: [45, 58, 48, 52, 50, 38, 32],
                      labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                      barColor: AppTheme.accentBlue,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Member Retention
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Member Retention',
                  subtitle: 'Last 6 months',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildRetentionChart(),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Trainer Performance
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Trainer Performance',
                  subtitle: 'Sessions conducted',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildTrainerStats(),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          
          // Peak Hours
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SectionHeader(
                  title: 'Peak Hours',
                  subtitle: 'Hourly attendance',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: _buildPeakHoursChart(),
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _generateReport(),
        icon: const Icon(Icons.file_download),
        label: const Text('Generate Report'),
      ),
    );
  }
  
  Widget _buildKeyMetrics() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Total Revenue',
                  value: '₹2.4L',
                  icon: Icons.currency_rupee,
                  iconColor: AppTheme.accentGreen,
                  showTrend: true,
                  trendValue: 12.5,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'New Members',
                  value: '28',
                  icon: Icons.person_add,
                  iconColor: AppTheme.accentBlue,
                  showTrend: true,
                  trendValue: 8.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatCard(
                  title: 'Renewals',
                  value: '45',
                  icon: Icons.refresh,
                  iconColor: AppTheme.accentOrange,
                  showTrend: true,
                  trendValue: -3.2,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: StatCard(
                  title: 'Retention Rate',
                  value: '87%',
                  icon: Icons.trending_up,
                  iconColor: AppTheme.accentPurple,
                  showTrend: true,
                  trendValue: 5.1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildPieChartCard() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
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
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                    value: 44,
                    title: '44%',
                    color: AppTheme.accentGreen,
                    radius: 80,
                    titleStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  PieChartSectionData(
                    value: 35,
                    title: '35%',
                    color: AppTheme.accentBlue,
                    radius: 80,
                    titleStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  PieChartSectionData(
                    value: 21,
                    title: '21%',
                    color: AppTheme.accentOrange,
                    radius: 80,
                    titleStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
                sectionsSpace: 2,
                centerSpaceRadius: 0,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildLegendItem('Monthly', '150 members', AppTheme.accentGreen),
          const SizedBox(height: 8),
          _buildLegendItem('3 Month', '120 members', AppTheme.accentBlue),
          const SizedBox(height: 8),
          _buildLegendItem('Annual', '72 members', AppTheme.accentOrange),
        ],
      ),
    );
  }
  
  Widget _buildLegendItem(String label, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
  
  Widget _buildRetentionChart() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '87%',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accentGreen,
                    ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.accentGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.trending_up,
                      size: 14,
                      color: AppTheme.accentGreen,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+5.1%',
                      style: TextStyle(
                        color: AppTheme.accentGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Average retention rate',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isDark 
                      ? AppTheme.textSecondaryDark 
                      : AppTheme.textSecondaryLight,
                ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: SimpleLineChart(
              values: [82, 84, 85, 86, 87, 87],
              labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
              lineColor: AppTheme.accentGreen,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTrainerStats() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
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
          _buildTrainerRow('John Doe', 156, AppTheme.accentGreen),
          const SizedBox(height: 12),
          _buildTrainerRow('Jane Smith', 142, AppTheme.accentBlue),
          const SizedBox(height: 12),
          _buildTrainerRow('Mike Wilson', 128, AppTheme.accentOrange),
          const SizedBox(height: 12),
          _buildTrainerRow('Sarah Johnson', 115, AppTheme.accentPurple),
        ],
      ),
    );
  }
  
  Widget _buildTrainerRow(String name, int sessions, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxSessions = 156;
    final percentage = (sessions / maxSessions * 100).round();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Text(
              '$sessions sessions',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isDark 
                        ? AppTheme.textSecondaryDark 
                        : AppTheme.textSecondaryLight,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: sessions / maxSessions,
            backgroundColor: isDark 
                ? AppTheme.darkBorder.withOpacity(0.3) 
                : AppTheme.lightBorder,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }
  
  Widget _buildPeakHoursChart() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Peak Time',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '6:00 PM - 8:00 PM',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark 
                              ? AppTheme.textSecondaryDark 
                              : AppTheme.textSecondaryLight,
                        ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.accentOrange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.access_time,
                  color: AppTheme.accentOrange,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: SimpleBarChart(
              values: [5, 8, 12, 18, 25, 45, 58, 42, 28, 15, 10, 6],
              labels: ['6AM', '8AM', '10AM', '12PM', '2PM', '4PM', '6PM', '8PM', '10PM', '12AM', '2AM', '4AM'],
              barColor: AppTheme.accentOrange,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showDateRangePicker() {
    showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
  }
  
  void _showExportOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Export Report',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            _buildExportOption('Export as PDF', Icons.picture_as_pdf),
            _buildExportOption('Export as Excel', Icons.table_chart),
            _buildExportOption('Export as CSV', Icons.text_snippet),
            _buildExportOption('Share via Email', Icons.email),
            _buildExportOption('Share via WhatsApp', Icons.chat),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
  
  Widget _buildExportOption(String label, IconData icon) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.pop(context);
        _generateReport();
      },
    );
  }
  
  void _generateReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Text('Report generated successfully!'),
          ],
        ),
        backgroundColor: AppTheme.accentGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

