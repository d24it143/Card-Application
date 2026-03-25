import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Security Center', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppConstants.textPrimaryColor)),
              const SizedBox(height: 8),
              const Text('Real-time protection for your digital assets', style: TextStyle(color: AppConstants.textSecondaryColor, fontSize: 14)),
              const SizedBox(height: 32),
              
              // System Status
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: AppConstants.primaryColor, borderRadius: BorderRadius.circular(20)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.verified_user, color: Colors.green.shade400, size: 16),
                        const SizedBox(width: 8),
                        const Text('SYSTEM STATUS', style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text('Fully Encrypted', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Last security scan: 4 minutes ago', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // Settings Controls
              _buildSettingItem(Icons.lock, 'Vault Encryption', 'Your data is secured using military-grade AES-256 standards.', true, 'ACTIVE'),
              const Divider(height: 32),
              _buildSettingItem(Icons.fingerprint, 'Biometric Access', 'FaceID & TouchID enabled for instant, secure unlocking.', true, null),
              const SizedBox(height: 32),
              
              // Active Sessions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   const Text('Active Sessions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppConstants.textPrimaryColor)),
                   Text('Revoke All', style: TextStyle(color: AppConstants.primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.phone_iphone, color: Colors.grey),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('iPhone 15 Pro', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('San Francisco, USA • Active Now', style: TextStyle(color: Colors.grey, fontSize: 11)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                          child: Text('THIS DEVICE', style: TextStyle(color: Colors.green.shade700, fontSize: 8, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                    const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
                    const Row(
                      children: [
                        Icon(Icons.laptop_mac, color: Colors.grey),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('MacBook Pro 16"', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('London, UK • 2 hours ago', style: TextStyle(color: Colors.grey, fontSize: 11)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              // Emergency Recovery Key
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
                child: Column(
                  children: [
                    Row(
                      children: [
                         Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Colors.orange.shade50, shape: BoxShape.circle),
                          child: Icon(Icons.key, color: Colors.orange.shade800),
                         ),
                         const SizedBox(width: 16),
                         const Expanded(
                           child: Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Text('Emergency Recovery Key', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                               SizedBox(height: 4),
                               Text('If you lose access to your biometric data and password, this 24-word key is the ONLY way to recover your vault.', style: TextStyle(color: AppConstants.textSecondaryColor, fontSize: 12)),
                             ],
                           ),
                         )
                      ],
                    ),
                    const SizedBox(height: 24),
                    const Text('Your recovery key is not yet generated.', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {},
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.lock_outline, color: Colors.white, size: 16),
                          SizedBox(width: 8),
                          Text('Generate Recovery Key', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('We never store this key. Keep it offline in a secure place.', style: TextStyle(color: Colors.grey, fontSize: 10, fontStyle: FontStyle.italic)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, String subtitle, bool isToggled, String? badge) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey.shade400, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  if (badge != null) ...[
                    const SizedBox(width: 8),
                    Text(badge, style: TextStyle(color: Colors.green.shade600, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  ]
                ],
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppConstants.textSecondaryColor, fontSize: 13, height: 1.4)),
            ],
          ),
        ),
        Switch(
          value: isToggled,
          onChanged: (val) {},
          activeColor: Colors.white,
          activeTrackColor: AppConstants.primaryColor,
        )
      ],
    );
  }
}
