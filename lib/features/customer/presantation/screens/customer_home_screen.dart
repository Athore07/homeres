import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/customer_provider.dart';

class CustomerHomeScreen extends ConsumerWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customerState = ref.watch(customerProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Homeres')),
      body: customerState.isLoading
          ? Center(child: CircularProgressIndicator())
          : customerState.error != null
          ? Center(child: Text('Error: ${customerState.error}'))
          : ListView.builder(
              itemCount: customerState.customers.length,
              itemBuilder: (context, index) {
                final customer = customerState.customers[index];
                return ListTile(
                  title: Text(customer.name),
                  subtitle: Text(customer.email ?? 'No email'),
                  trailing: Text(customer.phoneNumber),
                );
              },
            ),
    );
  }
}
