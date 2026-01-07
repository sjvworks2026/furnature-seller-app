import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';

class SellerAnalyticsScreen extends StatelessWidget {
  const SellerAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// PAGE TITLE
          const Text(
            'Analytics',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),

          /// FILTER ROW (WIREFRAME)
          _AnalyticsFilter(),

          const SizedBox(height: 20),

          /// KPI SUMMARY
          Row(
            children: const [
              _KpiCard(title: 'Revenue', value: '₹2,45,000'),
              SizedBox(width: 12),
              _KpiCard(title: 'Orders', value: '128'),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              _KpiCard(title: 'Products Sold', value: '86'),
              SizedBox(width: 12),
              _KpiCard(title: 'Returns', value: '4.2%'),
            ],
          ),

          const SizedBox(height: 28),

          /// REVENUE TREND
          const _AnalyticsSectionTitle('Revenue Trend'),
          const SizedBox(height: 12),
          const _ChartPlaceholder(height: 220),

          const SizedBox(height: 28),

          /// ORDERS VS REVENUE
          const _AnalyticsSectionTitle('Orders vs Revenue'),
          const SizedBox(height: 12),
          const _ChartPlaceholder(height: 220),

          const SizedBox(height: 28),

          /// CATEGORY PERFORMANCE
          const _AnalyticsSectionTitle('Category Performance'),
          const SizedBox(height: 12),
          const _ChartPlaceholder(height: 200),

          const SizedBox(height: 28),

          /// TOP PRODUCTS
          const _AnalyticsSectionTitle('Top Products'),
          const SizedBox(height: 12),
          const _TopProductTile(
            name: 'Modern Sofa Set',
            orders: '32 Orders',
            revenue: '₹1,20,000',
            trendUp: true,
          ),
          const _TopProductTile(
            name: 'Dining Table',
            orders: '21 Orders',
            revenue: '₹85,000',
            trendUp: false,
          ),
          const _TopProductTile(
            name: 'Office Chair',
            orders: '18 Orders',
            revenue: '₹54,000',
            trendUp: true,
          ),
        ],
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// FILTER (WIREFRAME ONLY)
/// ------------------------------------------------------------------

class _AnalyticsFilter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: const [
          _FilterChip(label: 'Weekly', active: true),
          _FilterChip(label: 'Monthly'),
          _FilterChip(label: 'Quarterly'),
          _FilterChip(label: 'Yearly'),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;

  const _FilterChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active ? primaryGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : Colors.grey,
          ),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// KPI CARD
/// ------------------------------------------------------------------

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;

  const _KpiCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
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
            Text(value,
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(title, style: TextStyle(color: Colors.grey.shade600)),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// SECTION TITLE
/// ------------------------------------------------------------------

class _AnalyticsSectionTitle extends StatelessWidget {
  final String text;
  const _AnalyticsSectionTitle(this.text);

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

/// ------------------------------------------------------------------
/// CHART PLACEHOLDER (WIREFRAME)
/// ------------------------------------------------------------------

class _ChartPlaceholder extends StatelessWidget {
  final double height;
  const _ChartPlaceholder({required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: const Center(
        child: Text(
          'Chart Placeholder',
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// TOP PRODUCT TILE
/// ------------------------------------------------------------------

class _TopProductTile extends StatelessWidget {
  final String name;
  final String orders;
  final String revenue;
  final bool trendUp;

  const _TopProductTile({
    required this.name,
    required this.orders,
    required this.revenue,
    required this.trendUp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(orders,
                    style:
                    TextStyle(fontSize: 13, color: Colors.grey.shade600)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(revenue,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Icon(
                trendUp ? Icons.trending_up : Icons.trending_down,
                color: trendUp ? Colors.green : Colors.red,
                size: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
