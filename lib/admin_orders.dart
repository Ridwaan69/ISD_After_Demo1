import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const kAqua = Color(0xFFBDEDF0);
const kDeepBlue = Color(0xFF146C72);

Widget statusBadge(String status) {
  final isCompleted = status == 'completed';

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: isCompleted ? Colors.green[100] : Colors.orange[100],
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: isCompleted ? Colors.green[800] : Colors.orange[800],
      ),
    ),
  );
}

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() => _AdminOrdersScreenState();
}

class _AdminOrdersScreenState extends State<AdminOrdersScreen> {
  final SupabaseClient supabase = Supabase.instance.client;
  late Future<List<Map<String, dynamic>>> _ordersFuture;

  final List<String> _statuses = ['pending', 'completed'];

  @override
  void initState() {
    super.initState();
    _ordersFuture = _fetchAllOrders();
  }

  Future<List<Map<String, dynamic>>> _fetchAllOrders() async {
    final response = await supabase
        .from('orders')
        .select('*, order_items(*)')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<bool> _confirmStatusChange(
    String orderNumber,
    String newStatus,
  ) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 10,
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.info_outline, color: kDeepBlue, size: 40),
                  const SizedBox(height: 12),
                  Text(
                    'Confirm Status Change',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: kDeepBlue,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Are you sure you want to change Order #$orderNumber status to ${newStatus.toUpperCase()}?',
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Cancel Button
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: kDeepBlue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(false),
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: kDeepBlue),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Confirm Button
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kDeepBlue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text(
                            'Confirm',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ) ??
        false;
  }

  Future<void> _updateStatus(String orderId, String status) async {
    if (orderId.isEmpty) return;

    try {
      // 1️⃣ Show loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );

      // 2️⃣ Update order status and return updated row
      final updateResponse = await supabase
          .from('orders')
          .update({'status': status.toLowerCase()})
          .eq('id', orderId)
          .select()
          .single();

      // 3️⃣ Insert notification for the customer
      final customerId = updateResponse['user_id'];
      final orderNumber = updateResponse['order_number'];

      if (customerId != null) {
        await supabase.from('notifications').insert({
          'user_id': customerId,
          'order_id': orderId,
          'message': 'Your order #$orderNumber has been completed!',
          'read': false,
        });
      }

      // 4️⃣ Close loading dialog
      Navigator.of(context).pop();

      // 5️⃣ Refresh order list
      setState(() {
        _ordersFuture = _fetchAllOrders();
      });
    } catch (e) {
      Navigator.of(context).pop(); // remove loading
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to update status: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAqua,
      appBar: AppBar(
        backgroundColor: kAqua,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'All Orders (Admin)',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _ordersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final orders = snapshot.data ?? [];

          if (orders.isEmpty) {
            return const Center(child: Text('No orders found.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = orders[index];
              final items = (order['order_items'] as List<dynamic>?) ?? [];

              final String currentStatus =
                  _statuses.contains(order['status']?.toString())
                      ? order['status'].toString()
                      : 'pending';
              final double total = (order['total'] ?? 0).toDouble();

              final Color cardColor = currentStatus == 'completed'
                  ? Colors.green[50]!
                  : Colors.white;

              return Card(
                color: cardColor,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Order #${order['order_number'] ?? 'N/A'}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kDeepBlue,
                        ),
                      ),
                      statusBadge(currentStatus),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total: Rs ${total.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Items: ${items.length}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Update Status',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: kDeepBlue,
                            ),
                          ),
                          DropdownButton<String>(
                            value: currentStatus,
                            underline: Container(),
                            items: _statuses.map((status) {
                              return DropdownMenuItem<String>(
                                value: status,
                                child: Text(status.toUpperCase()),
                              );
                            }).toList(),
                            onChanged: (value) async {
                              if (value != null) {
                                final confirmed = await _confirmStatusChange(
                                  order['order_number'].toString(),
                                  value,
                                );
                                if (confirmed) {
                                  _updateStatus(order['id'].toString(), value);
                                }
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    const Divider(),
                    ...items.map((item) {
                      final double price = (item['price'] ?? 0).toDouble();
                      final String options =
                          item['selected_options']?.toString() ?? '';

                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          item['name'] ?? 'Unnamed Item',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Qty: ${item['quantity'] ?? 0}'
                          '${options.isNotEmpty ? ' • $options' : ''}',
                        ),
                        trailing: Text(
                          'Rs ${price.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
