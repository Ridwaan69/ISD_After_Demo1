import 'package:supabase_flutter/supabase_flutter.dart';
import 'notifications_service.dart';

class OrderListener {
  static void start() {
    final userId = Supabase.instance.client.auth.currentUser!.id;

    Supabase.instance.client
        .channel('orders')
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'orders',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (payload) {
            final newStatus = payload.newRecord['status'];
            final oldStatus = payload.oldRecord['status'];
            final orderNumber = payload.newRecord['order_number'];

            // Prevent duplicate notifications
            if (newStatus != oldStatus && newStatus == 'completed') {
              NotificationService.showNotification(
                title: "Order Update",
                body: "Order #$orderNumber is ready 🍽️",
              );
            }
          },
        )
        .subscribe();
  }
}
