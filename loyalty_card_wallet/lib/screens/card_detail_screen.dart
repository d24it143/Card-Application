import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../models/loyalty_card.dart';
import '../providers/card_provider.dart';
import '../services/encryption_service.dart';
import '../utils/constants.dart';

class CardDetailScreen extends StatefulWidget {
  final LoyaltyCard card;

  const CardDetailScreen({super.key, required this.card});

  @override
  State<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends State<CardDetailScreen> {
  String _decryptedNumber = '';

  @override
  void initState() {
    super.initState();
    _decryptedNumber = EncryptionService.decrypt(widget.card.encryptedNumber);
  }

  void _deleteCard() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Card'),
        content: const Text('Are you sure you want to delete this card?'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          TextButton(
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
            onPressed: () {
              Provider.of<CardProvider>(context, listen: false)
                  .deleteCard(widget.card.id);
              Navigator.of(ctx).pop(); // pop dialog
              Navigator.of(context).pop(); // pop screen
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      appBar: AppBar(
        title: Text('${widget.card.name} Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _deleteCard,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      widget.card.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 30),
                    if (_decryptedNumber.isNotEmpty)
                      BarcodeWidget(
                        barcode: Barcode.code128(), // Assuming Code 128 is suitable for mostly alphanumeric
                        data: _decryptedNumber,
                        width: 250,
                        height: 100,
                        drawText: true,
                        errorBuilder: (context, error) => Center(
                          child: Text('Could not generate barcode ($error)'),
                        ),
                      )
                    else
                      const Text(
                        'Could not decrypt card number.',
                        style: TextStyle(color: Colors.red),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
