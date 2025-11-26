// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:gym_orbit_admin/core/theme/app_theme.dart';
// import 'package:gym_orbit_admin/features/auth/presentation/bloc/auth_bloc.dart';
// import 'package:gym_orbit_admin/features/auth/presentation/bloc/auth_event.dart';
// import 'package:gym_orbit_admin/features/auth/presentation/bloc/auth_state.dart';

// class DashboardPage extends StatelessWidget {
//   const DashboardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Gym Orbit Admin'),
//         actions: [
//           BlocBuilder<AuthBloc, AuthState>(
//             builder: (context, state) {
//               if (state is Authenticated) {
//                 return PopupMenuButton<String>(
//                   onSelected: (value) {
//                     if (value == 'logout') {
//                       context.read<AuthBloc>().add(LogoutEvent());
//                     }
//                   },
//                   itemBuilder: (context) => [
//                     PopupMenuItem(
//                       value: 'profile',
//                       child: Row(
//                         children: [
//                           const Icon(Icons.person),
//                           const SizedBox(width: 8),
//                           Text(state.user.fullName),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'settings',
//                       child: Row(
//                         children: [
//                           Icon(Icons.settings),
//                           SizedBox(width: 8),
//                           Text('Settings'),
//                         ],
//                       ),
//                     ),
//                     const PopupMenuItem(
//                       value: 'logout',
//                       child: Row(
//                         children: [
//                           Icon(Icons.logout),
//                           SizedBox(width: 8),
//                           Text('Logout'),
//                         ],
//                       ),
//                     ),
//                   ],
//                 );
//               }
//               return const SizedBox.shrink();
//             },
//           ),
//         ],
//       ),
//       body: BlocBuilder<AuthBloc, AuthState>(
//         builder: (context, state) {
//           if (state is Authenticated) {
//             return _DashboardContent(user: state.user);
//           }
//           return const Center(
//             child: CircularProgressIndicator(),
//           );
//         },
//       ),
//     );
//   }
// }

// class _DashboardContent extends StatelessWidget {
//   final dynamic user;

//   const _DashboardContent({required this.user});

//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Welcome Section
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Welcome back, ${user.fullName}!',
//                     style: Theme.of(context).textTheme.headlineSmall,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Role: ${user.role.toUpperCase()}',
//                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                       color: AppTheme.textSecondaryLight,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Last login: ${DateTime.now().toString().split(' ')[0]}',
//                     style: Theme.of(context).textTheme.bodySmall,
//                   ),
//                 ],
//               ),
//             ),
//           ),
          
//           const SizedBox(height: 24),
          
//           // Quick Stats
//           Text(
//             'Quick Stats',
//             style: Theme.of(context).textTheme.headlineSmall,
//           ),
//           const SizedBox(height: 16),
          
//           GridView.count(
//             // shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             crossAxisCount: 2,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 1.9,
//             children: [
//               _StatCard(
//                 title: 'Total Members',
//                 value: '0',
//                 icon: Icons.people,
//                 color: AppTheme.primaryColor,
//               ),
//               _StatCard(
//                 title: 'Active Today',
//                 value: '0',
//                 icon: Icons.today,
//                 color: AppTheme.successColor,
//               ),
//               _StatCard(
//                 title: 'Monthly Revenue',
//                 value: '\$0',
//                 icon: Icons.attach_money,
//                 color: AppTheme.warningColor,
//               ),
//               _StatCard(
//                 title: 'Trainers',
//                 value: '0',
//                 icon: Icons.fitness_center,
//                 color: AppTheme.infoColor,
//               ),
//             ],
//           ),
          
//           const SizedBox(height: 24),
          
//           // Quick Actions
//           Text(
//             'Quick Actions',
//             style: Theme.of(context).textTheme.headlineSmall,
//           ),
//           const SizedBox(height: 16),
          
//           GridView.count(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             crossAxisCount: 2,
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 2.5,
//             children: [
//               _ActionCard(
//                 title: 'Add Member',
//                 icon: Icons.person_add,
//                 color: AppTheme.primaryColor,
//                 onTap: () {
//                   // TODO: Navigate to add member page
//                 },
//               ),
//               _ActionCard(
//                 title: 'Check Attendance',
//                 icon: Icons.check_circle,
//                 color: AppTheme.successColor,
//                 onTap: () {
//                   // TODO: Navigate to attendance page
//                 },
//               ),
//               _ActionCard(
//                 title: 'View Reports',
//                 icon: Icons.analytics,
//                 color: AppTheme.infoColor,
//                 onTap: () {
//                   // TODO: Navigate to reports page
//                 },
//               ),
//               _ActionCard(
//                 title: 'Manage Trainers',
//                 icon: Icons.fitness_center,
//                 color: AppTheme.warningColor,
//                 onTap: () {
//                   // TODO: Navigate to trainers page
//                 },
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _StatCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final IconData icon;
//   final Color color;

//   const _StatCard({
//     required this.title,
//     required this.value,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               icon,
//               size: 32,
//               color: color,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                 color: color,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: Theme.of(context).textTheme.bodySmall,
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ActionCard extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   const _ActionCard({
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(12),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Row(
//             children: [
//               Icon(
//                 icon,
//                 color: color,
//                 size: 24,
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: Theme.of(context).textTheme.titleMedium,
//                 ),
//               ),
//               Icon(
//                 Icons.arrow_forward_ios,
//                 size: 16,
//                 color: AppTheme.textSecondaryLight,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
