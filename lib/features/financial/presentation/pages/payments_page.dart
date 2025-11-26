import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/stat_card.dart';

class PaymentsPage extends StatefulWidget {
  const PaymentsPage({super.key});

  @override
  State<PaymentsPage> createState() => _PaymentsPageState();
}

class _PaymentsPageState extends State<PaymentsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String selectedFilter = 'All';
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkBackground : AppTheme.lightBackground,
      appBar: AppBar(
        title: const Text('Payments'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () => _showQRScanner(),
          ),
          IconButton(
            icon: const Icon(Icons.filter_alt_outlined),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All Payments'),
            Tab(text: 'Pending'),
            Tab(text: 'Packages'),
          ],
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          
          // Stats Overview
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Today\'s Collection',
                    value: '₹45,000',
                    icon: Icons.currency_rupee,
                    iconColor: AppTheme.accentGreen,
                    showTrend: true,
                    trendValue: 15.5,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: 'Pending Amount',
                    value: '₹12,000',
                    icon: Icons.pending,
                    iconColor: AppTheme.warningColor,
                    subtitle: '8 members',
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildPaymentsList(),
                _buildPendingPayments(),
                _buildMembershipPackages(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPaymentSheet(),
        icon: const Icon(Icons.add),
        label: const Text('Record Payment'),
      ),
    );
  }
  
  Widget _buildPaymentsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 15,
      itemBuilder: (context, index) {
        return _buildPaymentTile(
          memberName: 'Rahul Sharma',
          amount: '₹2,500',
          date: '15 Dec 2024',
          paymentMode: index % 3 == 0 ? 'UPI' : (index % 3 == 1 ? 'Cash' : 'Card'),
          transactionId: 'TXN${1000 + index}',
          onTap: () => _showPaymentDetails(),
        );
      },
    );
  }
  
  Widget _buildPaymentTile({
    required String memberName,
    required String amount,
    required String date,
    required String paymentMode,
    required String transactionId,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Color modeColor;
    IconData modeIcon;
    
    switch (paymentMode) {
      case 'UPI':
        modeColor = AppTheme.accentPurple;
        modeIcon = Icons.qr_code;
        break;
      case 'Cash':
        modeColor = AppTheme.accentGreen;
        modeIcon = Icons.payments;
        break;
      default:
        modeColor = AppTheme.accentBlue;
        modeIcon = Icons.credit_card;
    }
    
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
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: modeColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(modeIcon, color: modeColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    memberName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        transactionId,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isDark 
                                  ? AppTheme.textSecondaryDark 
                                  : AppTheme.textSecondaryLight,
                            ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: modeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          paymentMode,
                          style: TextStyle(
                            color: modeColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amount,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.accentGreen,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isDark 
                            ? AppTheme.textTertiaryDark 
                            : AppTheme.textTertiaryLight,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildPendingPayments() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 8,
      itemBuilder: (context, index) {
        return _buildPendingPaymentTile(
          memberName: 'Priya Patel',
          amount: '₹2,500',
          dueDate: '20 Dec 2024',
          daysOverdue: index % 2 == 0 ? 3 : null,
          onPayNow: () => _showPaymentSheet(),
          onRemind: () {},
        );
      },
    );
  }
  
  Widget _buildPendingPaymentTile({
    required String memberName,
    required String amount,
    required String dueDate,
    int? daysOverdue,
    required VoidCallback onPayNow,
    required VoidCallback onRemind,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isOverdue = daysOverdue != null && daysOverdue > 0;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkCard : AppTheme.lightCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isOverdue 
              ? AppTheme.errorColor.withOpacity(0.3)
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
                  color: (isOverdue 
                      ? AppTheme.errorColor 
                      : AppTheme.warningColor).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isOverdue ? Icons.warning : Icons.schedule,
                  color: isOverdue ? AppTheme.errorColor : AppTheme.warningColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      memberName,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isOverdue 
                          ? 'Overdue by $daysOverdue days' 
                          : 'Due on $dueDate',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: isOverdue 
                                ? AppTheme.errorColor 
                                : (isDark 
                                    ? AppTheme.textSecondaryDark 
                                    : AppTheme.textSecondaryLight),
                          ),
                    ),
                  ],
                ),
              ),
              Text(
                amount,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isOverdue 
                          ? AppTheme.errorColor 
                          : AppTheme.warningColor,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onRemind,
                  icon: const Icon(Icons.notifications, size: 16),
                  label: const Text('Remind'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onPayNow,
                  icon: const Icon(Icons.payment, size: 16),
                  label: const Text('Pay Now'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildMembershipPackages() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildPackageCard(
          title: 'Monthly Package',
          price: '₹2,500',
          duration: '30 Days',
          features: [
            'Gym Access',
            'Basic Equipment',
            'Locker Facility',
          ],
          isPopular: false,
        ),
        _buildPackageCard(
          title: '3 Month Package',
          price: '₹6,500',
          duration: '90 Days',
          features: [
            'Gym Access',
            'All Equipment',
            'Locker Facility',
            '1 Free PT Session',
          ],
          isPopular: true,
          discount: '13% OFF',
        ),
        _buildPackageCard(
          title: 'Annual Package',
          price: '₹20,000',
          duration: '365 Days',
          features: [
            'Gym Access',
            'All Equipment',
            'Locker Facility',
            '12 Free PT Sessions',
            'Diet Consultation',
            'Free Protein Shake',
          ],
          isPopular: false,
          discount: '33% OFF',
        ),
      ],
    );
  }
  
  Widget _buildPackageCard({
    required String title,
    required String price,
    required String duration,
    required List<String> features,
    bool isPopular = false,
    String? discount,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: isPopular ? AppTheme.primaryGradient : null,
        color: !isPopular 
            ? (isDark ? AppTheme.darkCard : AppTheme.lightCard) 
            : null,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPopular 
              ? Colors.transparent 
              : (isDark 
                  ? AppTheme.darkBorder.withOpacity(0.3) 
                  : AppTheme.lightBorder.withOpacity(0.5)),
          width: 1,
        ),
        boxShadow: isPopular 
            ? [
                BoxShadow(
                  color: AppTheme.primaryLightColor.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]
            : AppTheme.cardShadow,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isPopular ? Colors.white : null,
                          ),
                    ),
                    if (discount != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentGreen,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          discount,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isPopular ? Colors.white : AppTheme.accentGreen,
                          ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '/ $duration',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: isPopular 
                                  ? Colors.white70 
                                  : (isDark 
                                      ? AppTheme.textSecondaryDark 
                                      : AppTheme.textSecondaryLight),
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ...features.map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 18,
                        color: isPopular 
                            ? Colors.white 
                            : AppTheme.accentGreen,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        feature,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: isPopular ? Colors.white : null,
                            ),
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPopular 
                          ? Colors.white 
                          : AppTheme.primaryLightColor,
                      foregroundColor: isPopular 
                          ? AppTheme.primaryLightColor 
                          : Colors.white,
                    ),
                    child: const Text('Select Plan'),
                  ),
                ),
              ],
            ),
          ),
          if (isPopular)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      size: 14,
                      color: AppTheme.warningColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'POPULAR',
                      style: TextStyle(
                        color: AppTheme.primaryLightColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
  
  void _showQRScanner() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildQRSheet(),
    );
  }
  
  Widget _buildQRSheet() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            'Scan QR Code',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Center(
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppTheme.primaryLightColor,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(
                    Icons.qr_code_scanner,
                    size: 100,
                    color: AppTheme.primaryLightColor,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text('Align QR code within the frame'),
        ],
      ),
    );
  }
  
  void _showPaymentSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _buildPaymentSheet(),
    );
  }
  
  Widget _buildPaymentSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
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
                    'Receive Payment',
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
                        labelText: 'Member Name',
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Payment Method',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    _buildPaymentMethodOption(
                      'UPI / QR Code',
                      Icons.qr_code,
                      AppTheme.accentPurple,
                    ),
                    _buildPaymentMethodOption(
                      'Cash',
                      Icons.payments,
                      AppTheme.accentGreen,
                    ),
                    _buildPaymentMethodOption(
                      'Card',
                      Icons.credit_card,
                      AppTheme.accentBlue,
                    ),
                    _buildPaymentMethodOption(
                      'Bank Transfer',
                      Icons.account_balance,
                      AppTheme.accentOrange,
                    ),
                    const SizedBox(height: 24),
                    _buildQRCodeSection(),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showInvoice();
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Confirm Payment'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  
  Widget _buildPaymentMethodOption(String label, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildQRCodeSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.lightBorder,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            'Scan to Pay',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimaryLight,
                ),
          ),
          const SizedBox(height: 16),
          QrImageView(
            data: 'upi://pay?pa=gym@upi&pn=GymName&am=2500',
            version: QrVersions.auto,
            size: 200,
          ),
          const SizedBox(height: 12),
          Text(
            'gym@upi',
            style: TextStyle(
              color: AppTheme.textSecondaryLight,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
  
  void _showAddPaymentSheet() {
    _showPaymentSheet();
  }
  
  void _showPaymentDetails() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Payment Details'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Member: Rahul Sharma'),
            SizedBox(height: 8),
            Text('Amount: ₹2,500'),
            SizedBox(height: 8),
            Text('Transaction ID: TXN1001'),
            SizedBox(height: 8),
            Text('Date: 15 Dec 2024'),
            SizedBox(height: 8),
            Text('Mode: UPI'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showInvoice();
            },
            child: const Text('View Invoice'),
          ),
        ],
      ),
    );
  }
  
  void _showInvoice() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'INVOICE',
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
              const Divider(height: 24),
              const Text('Gym Orbit Fitness'),
              const SizedBox(height: 4),
              const Text(
                'Invoice #INV-2024-001',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 24),
              _buildInvoiceRow('Member', 'Rahul Sharma'),
              _buildInvoiceRow('Date', '15 Dec 2024'),
              _buildInvoiceRow('Plan', 'Monthly Package'),
              _buildInvoiceRow('Duration', '30 Days'),
              const Divider(height: 24),
              _buildInvoiceRow('Subtotal', '₹2,500', bold: true),
              _buildInvoiceRow('Tax (18%)', '₹450'),
              const Divider(height: 24),
              _buildInvoiceRow('Total', '₹2,950', bold: true, large: true),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share, size: 16),
                      label: const Text('Share'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.download, size: 16),
                      label: const Text('Download'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildInvoiceRow(
    String label,
    String value, {
    bool bold = false,
    bool large = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: large ? 18 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: large ? 18 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

