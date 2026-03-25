import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ActivityItemData {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String amount;
  final Color amountColor;
  final String? badge;
  final bool isTwoLines;
  final String category;
  final String dateHeader;

  ActivityItemData({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.amountColor,
    this.badge,
    this.isTwoLines = false,
    required this.category,
    required this.dateHeader,
  });
}

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  String _selectedFilter = 'All';

  final List<String> _filters = ['All', 'Rewards', 'Security', 'Cards'];

  late final List<ActivityItemData> _allActivities;

  @override
  void initState() {
    super.initState();
    _allActivities = [
      ActivityItemData(
        icon: Icons.coffee,
        iconBgColor: Colors.blue.shade50,
        iconColor: Colors.blue,
        title: 'Blue Bottle Coffee',
        subtitle: 'San Francisco, CA • 10:24 AM',
        amount: '-\$12.45',
        amountColor: Colors.grey.shade900,
        badge: 'VERIFIED',
        category: 'Rewards',
        dateHeader: 'TODAY',
      ),
      ActivityItemData(
        icon: Icons.sync,
        iconBgColor: Colors.orange.shade50,
        iconColor: Colors.orange,
        title: 'Security Protocol Sync',
        subtitle: 'Biometric keys rotated • 08:12 AM',
        amount: '',
        amountColor: Colors.black,
        category: 'Security',
        dateHeader: 'TODAY',
      ),
      ActivityItemData(
        icon: Icons.flight_takeoff,
        iconBgColor: Colors.green.shade50,
        iconColor: Colors.green,
        title: 'Delta SkyMiles\nRedemption',
        subtitle: 'Concierge Booking • 04:30 PM',
        amount: '-45,000\npts',
        amountColor: Colors.green.shade700,
        isTwoLines: true,
        category: 'Rewards',
        dateHeader: 'YESTERDAY',
      ),
      ActivityItemData(
        icon: Icons.add_card,
        iconBgColor: Colors.blue.shade50,
        iconColor: Colors.blue,
        title: 'New Vault Asset Added',
        subtitle: 'Amex Platinum • **** 4293 • 11:15 AM',
        amount: '',
        amountColor: Colors.black,
        category: 'Cards',
        dateHeader: 'YESTERDAY',
      ),
      ActivityItemData(
        icon: Icons.restaurant,
        iconBgColor: Colors.grey.shade100,
        iconColor: Colors.grey.shade600,
        title: 'The Modern NYC',
        subtitle: 'Dining • 08:45 PM',
        amount: '-\$312.00',
        amountColor: Colors.black,
        category: 'Rewards',
        dateHeader: 'OCT 24',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    // Filter activities
    final filteredActivities = _allActivities.where((item) {
      if (_selectedFilter == 'All') return true;
      return item.category == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('The Fluid Vault'),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Activity History', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppConstants.textPrimaryColor)),
              const SizedBox(height: 8),
              const Text('Your chronological vault ledger and security logs.', style: TextStyle(color: AppConstants.textSecondaryColor, fontSize: 14)),
              const SizedBox(height: 24),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _filters.map((filter) {
                  return _buildChip(filter, _selectedFilter == filter);
                }).toList(),
              ),
              const SizedBox(height: 32),
              
              if (filteredActivities.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Text('No activity found for this category.', style: TextStyle(color: Colors.grey)),
                  ),
                )
              else
                ..._buildActivityListRows(filteredActivities),
              
              const SizedBox(height: 24),
              // Weekly Insight Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: AppConstants.primaryColor, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('WEEKLY INSIGHT', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    const SizedBox(height: 12),
                    const Text('You saved \$42.00 this week in automated concierge cashbacks.', style: TextStyle(color: Colors.white, fontSize: 16, height: 1.4, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 16),
                    Row(
                       children: const [
                          Text('View Savings Report ', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 12),
                       ],
                    ),
                  ],
                ),
              ),
              // ADD PADDING TO AVOID BOTTOM NAVIGATION BAR OVERLAP
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildActivityListRows(List<ActivityItemData> items) {
    List<Widget> widgets = [];
    String? currentHeader;

    for (var item in items) {
      if (currentHeader != item.dateHeader) {
        currentHeader = item.dateHeader;
        if (widgets.isNotEmpty) widgets.add(const SizedBox(height: 32));
        widgets.add(Text(currentHeader, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)));
        widgets.add(const SizedBox(height: 16));
      } else {
        widgets.add(const SizedBox(height: 16));
      }
      
      widgets.add(_buildActivityItem(
        icon: item.icon,
        iconBgColor: item.iconBgColor,
        iconColor: item.iconColor,
        title: item.title,
        subtitle: item.subtitle,
        amount: item.amount,
        amountColor: item.amountColor,
        badge: item.badge,
        isTwoLines: item.isTwoLines,
      ));
    }
    return widgets;
  }

  Widget _buildChip(String label, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey.shade700,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String amount,
    required Color amountColor,
    String? badge,
    bool isTwoLines = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100)
      ),
      child: Row(
        crossAxisAlignment: isTwoLines ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
              ],
            ),
          ),
          if (amount.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(amount, textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: amountColor)),
                if (badge != null) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(4)),
                    child: Text(badge, style: TextStyle(color: Colors.green.shade700, fontSize: 8, fontWeight: FontWeight.bold)),
                  )
                ]
              ],
            )
          else 
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400)
        ],
      ),
    );
  }
}
