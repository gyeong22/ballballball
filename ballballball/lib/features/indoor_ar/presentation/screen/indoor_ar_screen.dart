import 'package:flutter/material.dart';
import '../widgets/indoor_ar_view.dart';

class IndoorArScreen extends StatelessWidget {
  const IndoorArScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: IndoorArView(),
      ),
    );
  }
}
