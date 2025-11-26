import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  bool darkModeEnabled = false;
  bool biometricEnabled = false;
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          _buildProfileSection(),
          
          const SizedBox(height: 24),
          
          // General Settings
          _buildSectionTitle('General'),
          _buildSettingsCard([
            _buildSwitchTile(
              'Notifications',
              'Receive push notifications',
              Icons.notifications,
              notificationsEnabled,
              (value) => setState(() => notificationsEnabled = value),
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              'Dark Mode',
              'Enable dark theme',
              Icons.dark_mode,
              darkModeEnabled,
              (value) => setState(() => darkModeEnabled = value),
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              'Biometric Login',
              'Use fingerprint/face ID',
              Icons.fingerprint,
              biometricEnabled,
              (value) => setState(() => biometricEnabled = value),
            ),
          ]),
          
          const SizedBox(height: 24),
          
          // Gym Settings
          _buildSectionTitle('Gym Management'),
          _buildSettingsCard([
            _buildNavigationTile(
              'Gym Profile',
              'Edit gym information',
              Icons.business,
              () => _navigateToGymProfile(),
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Membership Plans',
              'Manage subscription plans',
              Icons.card_membership,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Staff & Roles',
              'Manage staff permissions',
              Icons.people,
              () => _navigateToStaffRoles(),
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Working Hours',
              'Set gym operating hours',
              Icons.access_time,
              () {},
            ),
          ]),
          
          const SizedBox(height: 24),
          
          // Payment Settings
          _buildSectionTitle('Payment & Billing'),
          _buildSettingsCard([
            _buildNavigationTile(
              'Payment Methods',
              'UPI, Cards, Cash',
              Icons.payment,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Tax Settings',
              'Configure GST and taxes',
              Icons.receipt,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Invoice Templates',
              'Customize invoice design',
              Icons.description,
              () {},
            ),
          ]),
          
          const SizedBox(height: 24),
          
          // Security & Privacy
          _buildSectionTitle('Security & Privacy'),
          _buildSettingsCard([
            _buildNavigationTile(
              'Change Password',
              'Update your password',
              Icons.lock,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Privacy Policy',
              'View privacy policy',
              Icons.privacy_tip,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Terms & Conditions',
              'View terms of service',
              Icons.description,
              () {},
            ),
          ]),
          
          const SizedBox(height: 24),
          
          // Support
          _buildSectionTitle('Support'),
          _buildSettingsCard([
            _buildNavigationTile(
              'Help Center',
              'FAQs and guides',
              Icons.help,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'Contact Support',
              'Get help from our team',
              Icons.support_agent,
              () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              'WhatsApp Support',
              'Chat with us on WhatsApp',
              Icons.chat,
              () {},
            ),
          ]),
          
          const SizedBox(height: 24),
          
          // App Info
          _buildSectionTitle('About'),
          _buildSettingsCard([
            _buildInfoTile('Version', '1.0.0'),
            const Divider(height: 1),
            _buildInfoTile('Build', '2024.12.001'),
          ]),
          
          const SizedBox(height: 32),
          
          // Logout Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showLogoutDialog(),
              icon: const Icon(Icons.logout, color: AppTheme.errorColor),
              label: const Text(
                'Logout',
                style: TextStyle(color: AppTheme.errorColor),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                side: const BorderSide(color: AppTheme.errorColor),
              ),
            ),
          ),
          
          const SizedBox(height: 100),
        ],
      ),
    );
  }
  
  Widget _buildProfileSection() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppTheme.primaryGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white,
            child: Text(
              'GM',
              style: TextStyle(
                color: AppTheme.primaryLightColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gym Owner',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'admin@gymorbit.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
  
  Widget _buildSettingsCard(List<Widget> children) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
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
      child: Column(children: children),
    );
  }
  
  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SwitchListTile(
      secondary: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.primaryLightColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppTheme.primaryLightColor, size: 20),
      ),
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: isDark 
              ? AppTheme.textSecondaryDark 
              : AppTheme.textSecondaryLight,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppTheme.accentGreen,
    );
  }
  
  Widget _buildNavigationTile(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.primaryLightColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppTheme.primaryLightColor, size: 20),
      ),
      title: Text(title),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: isDark 
              ? AppTheme.textSecondaryDark 
              : AppTheme.textSecondaryLight,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
  
  Widget _buildInfoTile(String label, String value) {
    return ListTile(
      title: Text(label),
      trailing: Text(value),
    );
  }
  
  void _navigateToGymProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const GymProfilePage(),
      ),
    );
  }
  
  void _navigateToStaffRoles() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StaffRolesPage(),
      ),
    );
  }
  
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle logout
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

// Gym Profile Page
class GymProfilePage extends StatelessWidget {
  const GymProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gym Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(
            decoration: InputDecoration(
              labelText: 'Gym Name',
              prefixIcon: Icon(Icons.business),
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Phone Number',
              prefixIcon: Icon(Icons.phone),
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email),
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Address',
              prefixIcon: Icon(Icons.location_on),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'City',
              prefixIcon: Icon(Icons.location_city),
            ),
          ),
          const SizedBox(height: 16),
          const TextField(
            decoration: InputDecoration(
              labelText: 'GST Number',
              prefixIcon: Icon(Icons.receipt),
            ),
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Save Changes'),
            ),
          ),
        ],
      ),
    );
  }
}

// Staff & Roles Page
class StaffRolesPage extends StatelessWidget {
  const StaffRolesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Staff & Roles'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildRoleCard(
            context,
            'Owner',
            'Full access to all features',
            Icons.admin_panel_settings,
            AppTheme.accentPurple,
            ['All permissions'],
          ),
          _buildRoleCard(
            context,
            'Manager',
            'Manage daily operations',
            Icons.manage_accounts,
            AppTheme.accentBlue,
            ['Members', 'Payments', 'Reports', 'Trainers'],
          ),
          _buildRoleCard(
            context,
            'Trainer',
            'Manage assigned members',
            Icons.fitness_center,
            AppTheme.accentGreen,
            ['View Members', 'Sessions', 'Attendance'],
          ),
          _buildRoleCard(
            context,
            'Receptionist',
            'Front desk operations',
            Icons.person,
            AppTheme.accentOrange,
            ['Check-in', 'Payments', 'View Members'],
          ),
        ],
      ),
    );
  }
  
  static Widget _buildRoleCard(
    BuildContext context,
    String role,
    String description,
    IconData icon,
    Color color,
    List<String> permissions,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isDark 
                                ? AppTheme.textSecondaryDark 
                                : AppTheme.textSecondaryLight,
                          ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, size: 20),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Text(
            'Permissions:',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: permissions.map((permission) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: color.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  permission,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

