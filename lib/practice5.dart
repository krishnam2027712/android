import 'package:flutter/material.dart';

class Practice5 extends StatelessWidget {
  final List<Map<String, String>> cart;
  const Practice5({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in cart) {
      total += double.tryParse(item['price'] ?? '0') ?? 0;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: cart.isEmpty
                  ? const Center(child: Text("Your cart is empty"))
                  : ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  final item = cart[index];
                  return ListTile(
                    leading: Image.network(item['image']!, width: 50, height: 50),
                    title: Text(item['name']!),
                    subtitle: Text("₹${item['price']}"),
                  );
                },
              ),
            ),
            const Divider(),
            Text(
              "Total: ₹${total.toStringAsFixed(2)}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Coming Soon"),
                    content: const Text(
                      "Thank you for your interest.\n\nThe 'Buy Now' feature will be available in a future update!",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.shopping_bag),
              label: const Text("Buy Now"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
