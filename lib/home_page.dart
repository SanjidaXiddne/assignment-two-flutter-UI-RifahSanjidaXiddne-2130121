import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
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
                  backgroundColor: Colors.grey[100],
                  child: const Icon(Icons.notifications_outlined, color: Colors.black87),
                )
              ],
            ),
            const SizedBox(height: 20),

            // Balance Card
            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5B4DFF), Color(0xFF7062FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF5B4DFF).withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 10)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      Icon(Icons.account_balance_wallet_outlined, color: Colors.white.withOpacity(0.8)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('\$12,959.99', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Savings: \$7,600', style: TextStyle(color: Colors.white70)),
                      Row(
                        children: const [
                          Text('Last 30 days: +\$650', style: TextStyle(color: Colors.white70)),
                          SizedBox(width: 5),
                          Icon(Icons.arrow_forward, color: Colors.white70, size: 16),
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Quick Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildActionButton(Icons.swap_vert, 'Transfer'),
                _buildActionButton(Icons.receipt_long, 'Pay Bills'),
                _buildActionButton(Icons.link, 'Invest'),
              ],
            ),
            const SizedBox(height: 30),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text('View All', style: TextStyle(color: Color(0xFF5B4DFF))))
              ],
            ),
            _buildTransactionItem(Icons.movie, 'Netflix Subscription', 'Entertainment • Today', '-\$19.99', Colors.red),
            _buildTransactionItem(Icons.coffee, 'Coffee Shop', 'Food & Drink • Today', '-\$4.50', Colors.red),
            _buildTransactionItem(Icons.attach_money, 'Salary Deposit', 'Income • Yesterday', '+\$5800.00', Colors.green),
            _buildTransactionItem(Icons.shopping_cart, 'Grocery Store', 'Shopping • Yesterday', '-\$55.80', Colors.red),
            _buildTransactionItem(Icons.shopping_bag, 'Amazon Purchase', 'Shopping • 2 days ago', '-\$120.45', Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF5B4DFF).withOpacity(0.1),
            child: Icon(icon, color: const Color(0xFF5B4DFF)),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(IconData icon, String title, String subtitle, String amount, Color amountColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[100],
            child: Icon(icon, color: Colors.black54, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(amount, style: TextStyle(color: amountColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}