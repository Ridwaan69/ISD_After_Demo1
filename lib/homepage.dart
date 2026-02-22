// lib/homepage_updated.dart
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';

import 'app_localizations.dart';
import 'app_bottom_bar.dart';
import 'package:seafeast_demo/table_session_provider.dart';

//for push notif
import 'notifications_service.dart';
import 'package:permission_handler/permission_handler.dart';
import 'orders_listener.dart';

const kAqua = Color(0xFFBDEDF0);
const kDeepBlue = Color(0xFF146C72);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final int _tab = 0;

  // ===================== USER INFO =====================
  String firstName = '';
  String lastName = '';
  String role = '';
  final _supabase = Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    _fetchUserName();
    requestNotificationPermission(); // ask user
    OrderListener.start();
    // Initialize local notifications first
    NotificationService.init();

    // Start listening for real-time notifications
    _startNotificationListener();
  }

  late RealtimeChannel _notificationChannel;

  void _startNotificationListener() {
    final userId = Supabase.instance.client.auth.currentUser!.id;

    _notificationChannel = Supabase.instance.client
        .channel('notifications-$userId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'notifications',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'user_id',
            value: userId,
          ),
          callback: (payload) {
            debugPrint('🔥 CALLBACK FIRED');
            debugPrint('Payload: ${payload.newRecord}');

            final message = payload.newRecord['message'];

            NotificationService.showNotification(
              title: 'Order Update',
              body: message,
            );
          },
        )
        .subscribe((status, error) {
      debugPrint('📡 Realtime status: $status');
      if (error != null) {
        debugPrint('❌ Realtime error: $error');
      }
    });
  }

  Future<void> requestNotificationPermission() async {
    final status = await Permission.notification.request();

    if (status.isGranted) {
      print("Notification permission granted");
    } else {
      print("Notification permission denied");
    }
  }

  Future<void> _fetchUserName() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      final profile = await _supabase
          .from('user_profiles')
          .select('first_name, last_name, role')
          .eq('id', user.id)
          .single();

      if (!mounted) return;

      setState(() {
        firstName = profile['first_name'] ?? '';
        lastName = profile['last_name'] ?? '';
        role = profile['role'] ?? '';
      });
    } catch (e) {
      debugPrint('Error fetching user profile: $e');
    }
  }

  Future<void> _scanTableAndGoToMenu(BuildContext context) async {
    final scanned = await Navigator.pushNamed(context, '/scan_qr');

    if (!mounted) return;

    if (scanned is String && scanned.isNotEmpty) {
      context.read<TableSessionProvider>().setTable(scanned);
      Navigator.pushNamed(context, '/menu');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Scan cancelled')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: kAqua,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: kDeepBlue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'SeaFeast',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${loc.welcome} $firstName $lastName!',
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // ===================== MANAGE ORDERS =====================
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: Text(loc.manageOrders),
              onTap: () {
                if (role.toLowerCase() == 'admin') {
                  Navigator.pushNamed(context, '/admin_orders');
                } else {
                  Navigator.pushNamed(context, '/orders');
                }
              },
            ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(loc.logout),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: kAqua,
        elevation: 0,
        centerTitle: true,
        title: Text(loc.home),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _PillActionButton(
                    icon: Icons.restaurant_menu,
                    label: loc.browseMenu,
                    routeName: '/menu',
                  ),
                  const SizedBox(height: 22),
                  _PillActionButton(
                    icon: Icons.event_seat,
                    label: loc.reserveTable,
                    routeName: '/reserve',
                  ),

                  // ✅ SCAN TABLE QR (same pill style)
                  const SizedBox(height: 22),
                  _PillActionButton(
                    icon: Icons.qr_code_scanner,
                    label: 'Scan Table QR',
                    onPressed: () => _scanTableAndGoToMenu(context),
                  ),

                  // Optional: show selected table on home (small text)
                  const SizedBox(height: 8),
                  Builder(
                    builder: (context) {
                      final table =
                          context.watch<TableSessionProvider>().tableCode;
                      if (table == null) return const SizedBox.shrink();
                      return Text('Selected table: $table');
                    },
                  ),

                  const SizedBox(height: 22),
                  _PillActionButton(
                    icon: Icons.person_outline,
                    label: loc.viewProfileBtn,
                    routeName: '/profile',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: AppBottomBar(activeIndex: 0),
    );
  }
}

class _PillActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  // Either provide routeName OR onPressed
  final String? routeName;
  final VoidCallback? onPressed;

  const _PillActionButton({
    required this.icon,
    required this.label,
    this.routeName,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: FilledButton.icon(
        onPressed: onPressed ?? () => Navigator.pushNamed(context, routeName!),
        icon: Icon(icon),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: kDeepBlue,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          elevation: 0,
        ),
      ),
    );
  }
}
