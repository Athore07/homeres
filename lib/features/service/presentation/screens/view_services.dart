import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/service_provider.dart';

class ViewServicesScreen extends ConsumerWidget {
  const ViewServicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final services = ref.watch(serviceProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('View Services')),
      body: ListView.builder(
        itemCount: services.services.length,
        itemBuilder: (context, index) {
          final service = services.services[index];
          return ListTile(
            title: Text(service.name),
            subtitle: Text(service.description),
            trailing: Text('\$${service.price.toString()}'),
          );
        },
      ),
    );
  }
}
