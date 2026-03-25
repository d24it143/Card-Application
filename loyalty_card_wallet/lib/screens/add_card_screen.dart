import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../models/loyalty_card.dart';
import '../providers/card_provider.dart';
import '../services/encryption_service.dart';
import '../services/notification_service.dart';
import '../utils/constants.dart';
import 'success_screen.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  DateTime? _selectedDate;
  Color _selectedColor = AppConstants.cardColors[0];

  bool _isScanning = false;

  void _presentDatePicker() {
    showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
    ).then((pickedDate) {
      if (pickedDate == null) return;
      setState(() {
        _selectedDate = pickedDate;
      });
    });
  }

  void _saveCard() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final number = _numberController.text;

      // Basic encryption & masking
      final encryptedNumber = EncryptionService.encrypt(number);
      // Masking is simple: only last 4 visible, rest stars or just masked in UI
      // Let's store actual number as masked (to not store plain text at all!)
      String masked = number.length > 4
          ? List.filled(number.length - 4, '*').join('') + number.substring(number.length - 4)
          : number;

      final card = LoyaltyCard(
        name: name,
        encryptedNumber: encryptedNumber,
        maskedNumber: masked,
        expiryDate: _selectedDate,
        colorValue: _selectedColor.toARGB32(),
      );

      await Provider.of<CardProvider>(context, listen: false).addCard(card);

      if (_selectedDate != null) {
        // Mock notification for expiry
        NotificationService.scheduleExpiryNotification(name, _selectedDate!);
      }

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => SuccessScreen(card: card)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isScanning) {
      return Scaffold(
        appBar: AppBar(title: const Text('Scan Card')),
        body: MobileScanner(
          onDetect: (capture) {
            final List<Barcode> barcodes = capture.barcodes;
            for (final barcode in barcodes) {
              if (barcode.rawValue != null) {
                _numberController.text = barcode.rawValue!;
                setState(() {
                  _isScanning = false;
                });
                break;
              }
            }
          },
        ),
      );
    }

    return Scaffold(
        appBar: AppBar(
          title: const Text('Add Loyalty Card'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Store/Card Name'),
                  validator: (value) =>
                      value != null && value.isEmpty ? 'Please enter a name' : null,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _numberController,
                        decoration: const InputDecoration(labelText: 'Card Number'),
                        validator: (value) => value != null && value.isEmpty
                            ? 'Please enter or scan a number'
                            : null,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.qr_code_scanner),
                      onPressed: () {
                        setState(() {
                          _isScanning = true;
                        });
                      },
                      color: AppConstants.primaryColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _selectedDate == null
                            ? 'No Expiry Date Chosen!'
                            : 'Expires: ${_selectedDate!.toLocal().toString().split(' ')[0]}',
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppConstants.primaryColor,
                      ),
                      onPressed: _presentDatePicker,
                      child: const Text('Choose Date'),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                const Text('Card Color:', style: TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppConstants.cardColors.length,
                    itemBuilder: (ctx, index) {
                      final c = AppConstants.cardColors[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedColor = c;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: 40,
                          decoration: BoxDecoration(
                            color: c,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _selectedColor == c
                                  ? Colors.black
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _saveCard,
                  child: const Text('Save Card', style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ],
            ),
          ),
        ));
  }
}
