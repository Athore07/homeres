import 'package:flutter/material.dart';

class ServiceForm extends StatelessWidget {
  const ServiceForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Service')),
      body: const Center(child: Form(child: Text('Service Form goes here'))),
    );
  }
}
