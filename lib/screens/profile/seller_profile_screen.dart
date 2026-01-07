import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';
import '../auth/seller_auth_screen.dart';
import 'edit_profile_screen.dart';
import 'bank_details_screen.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// PROFILE HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: lightBeige,
                  child: Image.asset(
                    'assets/images/Furnature.png',
                    height: 40,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Furnature Store',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Seller ID: SEL-10231',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EditProfileScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: primaryGreen),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Edit Profile',
                    style: TextStyle(color: primaryGreen),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          /// BUSINESS INFORMATION
          const _SectionTitle('Business Information'),
          const SizedBox(height: 12),
          const _InfoTile(label: 'Owner Name', value: 'Shripad Vichare'),
          const _InfoTile(label: 'GSTIN', value: '27ABCDE1234F1Z5'),
          const _InfoTile(label: 'Email', value: 'seller@furnature.com'),
          const _InfoTile(label: 'Phone', value: '+91 98765 43210'),

          const SizedBox(height: 28),

          /// PAYOUT & BANK DETAILS
          const _SectionTitle('Payout & Bank Details'),
          const SizedBox(height: 12),
          _ActionTile(
            title: 'Bank Name',
            trailingText: 'HDFC Bank',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BankDetailsScreen(),
                ),
              );
            },
          ),
          const _InfoTile(label: 'Account Number', value: '**** **** 2341'),
          const _InfoTile(label: 'IFSC Code', value: 'HDFC0001234'),
          const _InfoTile(label: 'Settlement Cycle', value: 'Weekly'),

          const SizedBox(height: 28),

          /// ACCOUNT & SECURITY
          const _SectionTitle('Account & Security'),
          const SizedBox(height: 12),
          const _ActionTile(title: 'Change Password'),
          const _ActionTile(title: 'Two-Factor Authentication'),
          _ActionTile(
            title: 'Logout',
            danger: true,
            onTap: () => _showLogoutSheet(context),
          ),
        ],
      ),
    );
  }

  /// -------------------------------
  /// LOGOUT CONFIRMATION (UNCHANGED UI)
  /// -------------------------------
  void _showLogoutSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.logout, size: 36, color: Colors.red),
            const SizedBox(height: 12),
            const Text(
              'Logout',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Are you sure you want to logout?',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // close bottom sheet

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SellerAuthScreen(),
                        ),
                            (route) => false, // clear navigation stack
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    child: const Text(
                      'Logout',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// SECTION TITLE
class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// INFO TILE
class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// ACTION TILE
class _ActionTile extends StatelessWidget {
  final String title;
  final String? trailingText;
  final bool danger;
  final VoidCallback? onTap;

  const _ActionTile({
    required this.title,
    this.trailingText,
    this.danger = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: danger ? Colors.red : darkText,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText != null)
              Text(
                trailingText!,
                style: TextStyle(color: Colors.grey.shade600),
              ),
            const SizedBox(width: 6),
            Icon(
              Icons.chevron_right,
              color: danger ? Colors.red : Colors.grey,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
