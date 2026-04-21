import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/admin_provider.dart';
import '../../../customer/presantation/providers/customer_provider.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: Column(
        children: [
          const Text(
            'Admins',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final adminState = ref.watch(adminProvider);
                if (adminState.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (adminState.error != null) {
                  return Center(child: Text('Error: ${adminState.error}'));
                } else {
                  return ListView.builder(
                    itemCount: adminState.admins.length,
                    itemBuilder: (context, index) {
                      final admin = adminState.admins[index];
                      return ListTile(
                        title: Text(admin.name),
                        subtitle: Text(admin.email),
                      );
                    },
                  );
                }
              },
            ),
          ),
          const Divider(),
          const Text(
            'Customers',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, _) {
                final customerState = ref.watch(customerProvider);
                if (customerState.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (customerState.error != null) {
                  return Center(child: Text('Error: ${customerState.error}'));
                } else {
                  return ListView.builder(
                    itemCount: customerState.customers.length,
                    itemBuilder: (context, index) {
                      final customer = customerState.customers[index];
                      return ListTile(
                        title: Text(customer.name),
                        subtitle: Text(customer.email ?? 'No email'),
                        trailing: Text(customer.phoneNumber),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
