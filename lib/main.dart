import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '_ubit_counter_cubit.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => CounterCubit(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const CounterPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  Timer? _timer;

  void _startIncrement(BuildContext context) {
    final cubit = context.read<CounterCubit>();
    cubit.increment(); // сразу +1 при нажатии
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      cubit.increment();
    });
  }

  void _stopIncrement() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Кликер")),
      body: Center(
        child: BlocBuilder<CounterCubit, int>(
          builder: (_, count) => Text(
            "$count",
            style: const TextStyle(fontSize: 50),
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTapDown: (_) => _startIncrement(context),
        onTapUp: (_) => _stopIncrement(),
        onTapCancel: _stopIncrement,
        child: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {},
        ),
      ),
    );
  }
}
