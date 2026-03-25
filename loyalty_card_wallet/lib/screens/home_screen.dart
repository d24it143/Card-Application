import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/card_provider.dart';
import '../widgets/card_list_item.dart';
import '../utils/constants.dart';
import 'add_card_screen.dart';
import 'card_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: Consumer<CardProvider>(
        builder: (context, provider, child) {
          final cards = provider.cards;

          if (cards.isEmpty) {
            return _buildEmptyState(context);
          }

          return Column(
            children: [
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: cards.length,
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return CardListItem(
                      card: card,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CardDetailScreen(card: card),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    minimumSize: const Size(double.infinity, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddCardScreen()),
                    );
                  },
                  child: const Text('Add Another Card', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
             const SizedBox(height: 48),
             Container(
               width: double.infinity,
               height: 250,
               decoration: BoxDecoration(
                 color: Colors.white,
                 borderRadius: BorderRadius.circular(24),
                 boxShadow: [
                   BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10))
                 ]
               ),
               child: Center(
                 child: Icon(Icons.account_balance_wallet, size: 80, color: Colors.blueGrey.shade800),
               ),
             ),
             const SizedBox(height: 48),
             const Text('Your Vault is Empty', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppConstants.textPrimaryColor)),
             const SizedBox(height: 8),
             const Text('Start your journey by adding your first\nloyalty card.', textAlign: TextAlign.center, style: TextStyle(color: AppConstants.textSecondaryColor, fontSize: 14, height: 1.4)),
             const SizedBox(height: 48),
             ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstants.primaryColor,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddCardScreen()),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text('Add Your First Card', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildIconAction(Icons.qr_code_scanner, 'Scan Physical Card', Colors.teal.shade50, Colors.teal),
                  const SizedBox(width: 48),
                  _buildIconAction(Icons.mark_email_read, 'Import from Email', Colors.teal.shade50, Colors.teal),
                ],
              ),
              const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildIconAction(IconData icon, String label, Color bgColor, Color iconColor) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          child: Icon(icon, color: iconColor),
        ),
        const SizedBox(height: 12),
        Text(label, style: TextStyle(color: AppConstants.primaryColor, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
