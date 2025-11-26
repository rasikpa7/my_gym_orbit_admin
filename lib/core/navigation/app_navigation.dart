import 'package:flutter/material.dart';
import '../../features/dashboard/presentation/pages/new_dashboard_page.dart';
import '../../features/members/presentation/pages/members_list_page.dart';
import '../../features/financial/presentation/pages/payments_page.dart';
import '../../features/reports/presentation/pages/analytics_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../theme/app_theme.dart';
import '../utils/responsive_utils.dart';

class AppNavigation extends StatefulWidget {
  const AppNavigation({super.key});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  int _selectedIndex = 0;
  bool _isSidebarCollapsed = false;
  
  // Navigation items
  final List<NavigationItem> _navItems = const [
    NavigationItem(icon: Icons.home, label: 'Home', index: 0),
    NavigationItem(icon: Icons.people, label: 'Members', index: 1),
    NavigationItem(icon: Icons.account_balance_wallet, label: 'Payments', index: 2),
    NavigationItem(icon: Icons.bar_chart, label: 'Analytics', index: 3),
    NavigationItem(icon: Icons.settings, label: 'Settings', index: 4),
  ];
  
  // Lazy load pages - only create when needed
  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return const NewDashboardPage();
      case 1:
        return const MembersListPage();
      case 2:
        return const PaymentsPage();
      case 3:
        return const AnalyticsPage();
      case 4:
        return const SettingsPage();
      default:
        return const NewDashboardPage();
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveUtils.isDesktopLayout(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    // Use desktop layout for web/desktop, mobile layout otherwise
    if (isDesktop) {
      return _buildDesktopLayout(isDark);
    } else {
      return _buildMobileLayout(isDark);
    }
  }
  
  // Desktop layout with sidebar navigation
  Widget _buildDesktopLayout(bool isDark) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Navigation
          _buildSidebar(isDark),
          
          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                _buildTopAppBar(isDark),
                
                // Content
                Expanded(
                  child: Container(
                    color: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: ResponsiveUtils.getMaxContentWidth(context),
                        ),
                        child: IndexedStack(
                          index: _selectedIndex,
                          children: [
                            // Wrap pages to remove their AppBar in desktop mode
                            _buildDesktopPage(_getPage(0)),
                            _buildDesktopPage(_getPage(1)),
                            _buildDesktopPage(_getPage(2)),
                            _buildDesktopPage(_getPage(3)),
                            _buildDesktopPage(_getPage(4)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  // Wrapper to remove AppBar from pages in desktop mode
  Widget _buildDesktopPage(Widget page) {
    // If the page is a Scaffold, we'll render it directly
    // The page's content will show but AppBar will be handled by our top bar
    return page;
  }
  
  // Mobile layout with bottom navigation
  Widget _buildMobileLayout(bool isDark) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _getPage(0),
          _getPage(1),
          _getPage(2),
          _getPage(3),
          _getPage(4),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _navItems.map((item) => 
                _buildNavItem(item.index, item.icon, item.label)
              ).toList(),
            ),
          ),
        ),
      ),
    );
  }
  
  // Sidebar Navigation
  Widget _buildSidebar(bool isDark) {
    return Container(
      width: _isSidebarCollapsed ? 80 : 260,
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        border: Border(
          right: BorderSide(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo/Header
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: _isSidebarCollapsed 
                  ? MainAxisAlignment.center 
                  : MainAxisAlignment.spaceBetween,
              children: [
                if (!_isSidebarCollapsed)
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Gym Orbit',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                IconButton(
                  icon: Icon(_isSidebarCollapsed ? Icons.menu : Icons.menu_open),
                  onPressed: () {
                    setState(() {
                      _isSidebarCollapsed = !_isSidebarCollapsed;
                    });
                  },
                  tooltip: _isSidebarCollapsed ? 'Expand' : 'Collapse',
                ),
              ],
            ),
          ),
          
          const Divider(height: 1),
          
          // Navigation Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: _navItems.map((item) => 
                _buildSidebarItem(item, isDark)
              ).toList(),
            ),
          ),
        ],
      ),
    );
  }
  
  // Sidebar Navigation Item
  Widget _buildSidebarItem(NavigationItem item, bool isDark) {
    final isSelected = _selectedIndex == item.index;
    final color = isSelected 
        ? (isDark ? AppTheme.accentBlue : AppTheme.primaryLightColor)
        : (isDark ? AppTheme.textSecondaryDark : AppTheme.textSecondaryLight);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              _selectedIndex = item.index;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: _isSidebarCollapsed ? 12 : 16,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: isSelected 
                  ? color.withOpacity(0.1) 
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(item.icon, color: color, size: 24),
                if (!_isSidebarCollapsed) ...[
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      item.label,
                      style: TextStyle(
                        color: color,
                        fontSize: 15,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // Top App Bar for Desktop
  Widget _buildTopAppBar(bool isDark) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : AppTheme.lightSurface,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Page Title
          Text(
            _navItems[_selectedIndex].label,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          
          // Search Bar (optional)
          Container(
            width: 300,
            height: 40,
            decoration: BoxDecoration(
              color: isDark 
                  ? AppTheme.darkCard 
                  : AppTheme.lightBackground,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isDark ? AppTheme.darkBorder : AppTheme.lightBorder,
              ),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: Icon(
                  Icons.search,
                  color: isDark 
                      ? AppTheme.textSecondaryDark 
                      : AppTheme.textSecondaryLight,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              style: TextStyle(
                color: isDark 
                    ? AppTheme.textPrimaryDark 
                    : AppTheme.textPrimaryLight,
              ),
            ),
          ),
          
          const SizedBox(width: 16),
          
          // Notifications
          IconButton(
            icon: Stack(
              children: [
                Icon(
                  Icons.notifications_outlined,
                  color: isDark 
                      ? AppTheme.textPrimaryDark 
                      : AppTheme.textPrimaryLight,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppTheme.errorColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            onPressed: () {},
          ),
          
          const SizedBox(width: 8),
          
          // Profile Avatar
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppTheme.accentGradient,
            ),
            child: const Icon(
              Icons.person,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
  
  // Mobile Bottom Navigation Item
  Widget _buildNavItem(int index, IconData icon, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSelected = _selectedIndex == index;
    final color = isSelected 
        ? (isDark ? AppTheme.accentBlue : AppTheme.primaryLightColor)
        : (isDark ? AppTheme.textSecondaryDark : AppTheme.textSecondaryLight);
    
    return RepaintBoundary(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected 
                ? color.withOpacity(0.1) 
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Navigation Item Model
class NavigationItem {
  final IconData icon;
  final String label;
  final int index;
  
  const NavigationItem({
    required this.icon,
    required this.label,
    required this.index,
  });
}

