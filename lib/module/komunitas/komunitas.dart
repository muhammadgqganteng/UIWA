import 'package:flutter/material.dart';

class Komunitas extends StatelessWidget {
  const Komunitas({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Komunitas'),
        backgroundColor: Colors.grey[900],
      ),
      body: const Center(
        child: Text('Halaman Komunitas'),
      ),
    );
  }
}
