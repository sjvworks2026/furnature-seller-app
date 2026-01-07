import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';

class SellerOrdersScreen extends StatefulWidget {
  const SellerOrdersScreen({super.key});

  @override
  State<SellerOrdersScreen> createState() => _SellerOrdersScreenState();
}

class _SellerOrdersScreenState extends State<SellerOrdersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 🔝 TOP TABS (IMPROVED DESIGN)
        Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
              ),
            ],
          ),
          child: TabBar(
            controller: _tabController,
            indicatorColor: primaryGreen,
            indicatorWeight: 3,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: darkText,
            unselectedLabelColor: Colors.grey,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
            tabs: const [
              Tab(text: 'Completed'),
              Tab(text: 'In Progress'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),

        /// 🔽 TAB CONTENT
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
              _OrdersList(status: 'Completed'),
              _OrdersList(status: 'In Progress'),
              _OrdersList(status: 'Cancelled'),
            ],
          ),
        ),
      ],
    );
  }
}

/// ------------------------------------------------------------------
/// ORDERS LIST
/// ------------------------------------------------------------------

class _OrdersList extends StatelessWidget {
  final String status;
  const _OrdersList({required this.status});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        _OrderCard(
          status: status,
          productName: 'Modern Sofa Set',
          orderId: '#ORD12345',
          price: '₹18,000',
          date: '12 Jan 2026',
          image: 'assets/images/Furnature.png',
          rating: status == 'Completed' ? 4.5 : null,
          review: status == 'Completed'
              ? 'Very comfortable and premium quality.'
              : null,
        ),
        _OrderCard(
          status: status,
          productName: 'Dining Table',
          orderId: '#ORD12346',
          price: '₹22,000',
          date: '10 Jan 2026',
          image: 'assets/images/Furnature.png',
        ),
      ],
    );
  }
}

/// ------------------------------------------------------------------
/// ORDER CARD
/// ------------------------------------------------------------------

class _OrderCard extends StatelessWidget {
  final String productName;
  final String orderId;
  final String price;
  final String date;
  final String status;
  final String image;
  final double? rating;
  final String? review;

  const _OrderCard({
    required this.productName,
    required this.orderId,
    required this.price,
    required this.date,
    required this.status,
    required this.image,
    this.rating,
    this.review,
  });

  Color get statusColor {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'In Progress':
        return Colors.orange;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// PRODUCT ROW
          Row(
            children: [
              /// IMAGE
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: lightBeige,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(image, fit: BoxFit.contain),
              ),
              const SizedBox(width: 12),

              /// DETAILS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      orderId,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              /// STATUS
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text(
            date,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 12,
            ),
          ),

          /// REVIEW (ONLY IF AVAILABLE)
          if (rating != null && review != null) ...[
            const Divider(height: 24),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber.shade600, size: 18),
                const SizedBox(width: 4),
                Text(
                  rating!.toString(),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              review!,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ],
      ),
    );
  }
}
