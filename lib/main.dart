import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/BalanceCard/BalanceCard.dart';
import 'package:flutter_application_1/QuickActions/QuickActions.dart';
import 'package:flutter_application_1/Statisatique/Statisatique.dart';
import 'package:flutter_application_1/header/Header.dart';

void main() {
  runApp(const TadbirekApp());
}

class TadbirekApp extends StatelessWidget {
  const TadbirekApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tadbirek',
      theme: ThemeData(
        primaryColor: Color(0xFF1FAF73), // green
        scaffoldBackgroundColor: Color(0xFFF5F6FA),
        fontFamily: 'Poppins',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<double> expenses = [];
  TextEditingController controller = TextEditingController();

  void addExpense() {
    if (controller.text.isNotEmpty) {
      setState(() {
        expenses.add(double.parse(controller.text));
        controller.clear();
      });
    }
  }

  double get total {
    return expenses.fold(0, (sum, item) => sum + item);
  }

  void deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Header(),
            BalanceCard(
              totalBalance: 12450.00,
              monthlyIncome: 18750.00,
              monthlyExpenses: 6300.00,
              spendingPercentage: 0.66,
            ),
            QuickActions(),
            // Statisatique(),
            // TransactionsList(),
            // CategoriesSection(),
          ],
        ),
      ),
      // bottomNavigationBar: CustomNavBar(),
    );
  }
}
