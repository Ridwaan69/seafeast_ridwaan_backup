import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app_bottom_bar.dart';
import 'package:seafeast_demo/all_orders.dart'; // OrdersScreen
import 'package:seafeast_demo/admin_orders.dart';

const kAqua = Color(0xFFBDEDF0);
const kDeepBlue = Color(0xFF146C72);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SupabaseClient _supabase = Supabase.instance.client;
  Map<String, dynamic>? profile;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) {
        // No logged-in user, navigate to login
        if (mounted) Navigator.pushReplacementNamed(context, '/');
        return;
      }

      final res = await _supabase
          .from('user_profiles')
          .select()
          .eq('id', user.id)
          .single();

      setState(() {
        profile = res;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load profile'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final userName = profile != null
        ? '${profile!['first_name']} ${profile!['last_name']}'
        : 'Guest';

    return Scaffold(
      backgroundColor: kAqua,

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: kDeepBlue),
              child: loading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : Column(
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
                          'Welcome $userName!',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
            ),
            const Divider(height: 1),
            if (!loading && profile != null) ...[
              ListTile(
                leading: Icon(
                  profile!['role'] == 'admin'
                      ? Icons.admin_panel_settings
                      : Icons.receipt_long,
                ),
                title: Text(
                  profile!['role'] == 'admin' ? 'Manage Orders' : 'My Orders',
                ),
                onTap: () {
                  Navigator.pop(context); // close drawer

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => profile!['role'] == 'admin'
                          ? const AdminOrdersScreen()
                          : const OrdersScreen(),
                    ),
                  );
                },
              ),
            ],

            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log out'),
              onTap: () async {
                await _supabase.auth.signOut();
                if (mounted) Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: kAqua,
        elevation: 0,
        centerTitle: true,
        title: const Text('Home'),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      _PillActionButton(
                        icon: Icons.restaurant_menu,
                        label: 'Browse menu',
                        routeName: '/menu',
                      ),
                      SizedBox(height: 22),
                      _PillActionButton(
                        icon: Icons.event_seat,
                        label: 'Reserve Table',
                        routeName: '/reserve',
                      ),
                      SizedBox(height: 22),
                      _PillActionButton(
                        icon: Icons.person_outline,
                        label: 'View Profile',
                        routeName: '/profile',
                      ),
                    ],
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
  final String routeName;
  const _PillActionButton({
    required this.icon,
    required this.label,
    required this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: FilledButton.icon(
        onPressed: () => Navigator.pushNamed(context, routeName),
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
