import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';
import '../inventory/inventory_screen.dart';
import '../orders/seller_orders_screen.dart';
import '../analytics/seller_analytics_screen.dart';
import '../profile/seller_profile_screen.dart';
import '../profile/edit_profile_screen.dart';



enum TimeFilter { weekly, monthly, quarterly, yearly }

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const _DashboardPage(),
    const _OrdersPage(),
    const _ProductsPage(),
    const _AnalyticsPage(),
    const _ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBeige,
      body: SafeArea(
        child: Column(
          children: [
            _TopHeader(),
            Expanded(child: _pages[_currentIndex]),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// TOP HEADER
/// ------------------------------------------------------------------

class _TopHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: lightBeige,
              child: Image.asset('assets/images/Furnature.png'),
            ),
            const Spacer(),
            const Text(
              'Furnature',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            const Icon(Icons.notifications_none),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// DASHBOARD
/// ------------------------------------------------------------------

class _DashboardPage extends StatefulWidget {
  const _DashboardPage();

  @override
  State<_DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<_DashboardPage> {
  TimeFilter _filter = TimeFilter.weekly;

  List<int> get revenueData {
    switch (_filter) {
      case TimeFilter.weekly:
        return [12, 18, 14, 20, 22, 19, 25];
      case TimeFilter.monthly:
        return [40, 55, 60, 75, 90, 110, 120, 130, 125, 140, 150, 165];
      case TimeFilter.quarterly:
        return [180, 260, 340, 420];
      case TimeFilter.yearly:
        return [900, 1200, 1600, 2000, 2600];
    }
  }

  List<String> get xLabels {
    switch (_filter) {
      case TimeFilter.weekly:
        return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      case TimeFilter.monthly:
        return ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
      case TimeFilter.quarterly:
        return ['1', '4', '8', '12'];
      case TimeFilter.yearly:
        final year = DateTime.now().year;
        return List.generate(5, (i) => (year - (4 - i)).toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Good Afternoon 👋',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text('Here’s how your store is performing today',
            style: TextStyle(color: Colors.grey.shade600)),
        const SizedBox(height: 20),

        /// METRICS (❌ removed const)
        Row(
          children: [
            const _MetricCard(title: 'Products', value: '18'),
            const SizedBox(width: 12),
            const _MetricCard(title: 'Pending', value: '₹12,300'),
          ],
        ),

        const SizedBox(height: 20),

        /// STATUS
        Row(
          children: const [
            _StatusCard(title: 'Delivered', value: '14', color: Colors.green),
            SizedBox(width: 12),
            _StatusCard(title: 'In Progress', value: '3', color: Colors.orange),
            SizedBox(width: 12),
            _StatusCard(title: 'Cancelled', value: '1', color: Colors.red),
          ],
        ),

        const SizedBox(height: 24),

        _FilterRow(
          selected: _filter,
          onChanged: (f) => setState(() => _filter = f),
        ),

        const SizedBox(height: 16),

        _ChartCard(
          title: 'Revenue vs Time',
          child: _SmoothLineChart(
            data: revenueData,
            labels: xLabels,
          ),
        ),

        const SizedBox(height: 24),

        const _ChartCard(
          title: 'Category vs Orders',
          child: _CategoryBarChart(),
        ),
      ]),
    );
  }
}

/// ------------------------------------------------------------------
/// METRIC CARD (✅ FIXED)
/// ------------------------------------------------------------------

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;

  const _MetricCard({required this.title, required this.value});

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
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(color: Colors.grey.shade600)),
        ]),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// REUSABLE WIDGETS (UNCHANGED)
/// ------------------------------------------------------------------

class _ChartCard extends StatelessWidget {
  final String title;
  final Widget child;
  const _ChartCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        child,
      ]),
    );
  }
}

class _FilterRow extends StatelessWidget {
  final TimeFilter selected;
  final ValueChanged<TimeFilter> onChanged;

  const _FilterRow({required this.selected, required this.onChanged});

  Widget _item(String label, TimeFilter filter) {
    final active = selected == filter;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(filter),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? primaryGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: active ? Colors.white : Colors.grey,
                  fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        _item('Weekly', TimeFilter.weekly),
        _item('Monthly', TimeFilter.monthly),
        _item('Quarterly', TimeFilter.quarterly),
        _item('Yearly', TimeFilter.yearly),
      ]),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  const _StatusCard({required this.title, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(children: [
          Text(value,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: TextStyle(color: color)),
        ]),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// CHARTS
/// ------------------------------------------------------------------

class _SmoothLineChart extends StatelessWidget {
  final List<int> data;
  final List<String> labels;

  const _SmoothLineChart({required this.data, required this.labels});

  @override
  Widget build(BuildContext context) {
    final max = data.reduce((a, b) => a > b ? a : b).toDouble();

    return SizedBox(
      height: 260,
      child: Row(
        children: [
          SizedBox(
            width: 42,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                5,
                    (i) => Text(
                  '₹${(max * (1 - i / 4)).round()}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ),
            ),
          ),
          Expanded(
            child: CustomPaint(
              painter: _SmoothLinePainter(data),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmoothLinePainter extends CustomPainter {
  final List<int> data;
  _SmoothLinePainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primaryGreen
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()..color = primaryGreen;

    final max = data.reduce((a, b) => a > b ? a : b).toDouble();
    final stepX = size.width / (data.length - 1);
    final scaleY = size.height / max;

    final path = Path();

    for (int i = 0; i < data.length; i++) {
      final x = stepX * i;
      final y = size.height - data[i] * scaleY;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.quadraticBezierTo(
          x - stepX / 2,
          size.height - data[i - 1] * scaleY,
          x,
          y,
        );
      }
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => true;
}

class _CategoryBarChart extends StatelessWidget {
  const _CategoryBarChart();

  @override
  Widget build(BuildContext context) {
    final data = {
      'Living': 18,
      'Bedroom': 12,
      'Dining': 9,
      'Office': 7,
      'Outdoor': 5,
    };

    final max = data.values.reduce((a, b) => a > b ? a : b).toDouble();

    return SizedBox(
      height: 180,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.entries.map((e) {
          return Expanded(
            child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
              Text('${e.value}'),
              const SizedBox(height: 6),
              Container(
                height: (e.value / max) * 120,
                width: 18,
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 6),
              Text(e.key, style: const TextStyle(fontSize: 12)),
            ]),
          );
        }).toList(),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// NAV & OTHER PAGES
/// ------------------------------------------------------------------

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: primaryGreen,
      unselectedItemColor: Colors.grey,
      onTap: onTap,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Dashboard'),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
        BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Inventory'),
        BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Analytics'),
        BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
    );
  }
}

class _OrdersPage extends StatelessWidget {
  const _OrdersPage();

  @override
  Widget build(BuildContext context) {
    return const SellerOrdersScreen();
  }
}
class _ProductsPage extends StatelessWidget {
  const _ProductsPage();
  @override
  Widget build(BuildContext context) => const InventoryScreen();
}

class _AnalyticsPage extends StatelessWidget {
  const _AnalyticsPage();

  @override
  Widget build(BuildContext context) {
    return const SellerAnalyticsScreen();
  }
}


class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return const SellerProfileScreen();
  }
}
