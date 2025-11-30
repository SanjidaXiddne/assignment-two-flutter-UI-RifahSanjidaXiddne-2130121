import 'package:flutter/material.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            const Text('Monthly Spending Report', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Summary Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Expenses (Last 30 days)', style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  const Text('-\$1270.00', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 8),
                  const Text('↑ Up 12% from last month', style: TextStyle(color: Colors.redAccent, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Breakdown
            const Text('Spending Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildProgressItem('Food & Drink', '\$450.00 (35%)', 0.35, Colors.redAccent),
                  _buildProgressItem('Shopping', '\$320.00 (25%)', 0.25, const Color(0xFF5B4DFF)),
                  _buildProgressItem('Housing', '\$280.00 (22%)', 0.22, Colors.amber),
                  _buildProgressItem('Transport', '\$150.00 (12%)', 0.12, Colors.green),
                  _buildProgressItem('Other', '\$70.00 (6%)', 0.06, Colors.grey),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(String label, String amount, double pct, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: Colors.grey[200],
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back,', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            const Text('Rifah Sanjida', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        CircleAvatar(
          backgroundColor: Colors.white,
          child: const Icon(Icons.notifications_outlined, color: Colors.black87),
        )
      ],
    );
  }
}