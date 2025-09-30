import 'dart:math';

import 'package:flutter/material.dart';
import 'package:travely_complete_app/travel_app_travely/travely_home_APP_&Assignment.dart';

import 'PaymentPageForTravel.dart';
import 'TravelyRecipt.dart';

class PaymentSuccessPage extends StatefulWidget {
  final int adults;
  final int baseAmount;
  final String transactionNumber;

  final DateTime transactionDate;

  final String travelerName;
  final String email;
  final String phone;
  final String tourName;
  final String tourDays;
  final String passportOrNIDNumber;
  final String address;

  final String emergencyContact;
  PaymentSuccessPage({
    super.key,
    required this.transactionNumber,
    required this.baseAmount,
    required this.adults,
    required this.travelerName,
    required this.email,
    required this.phone,
    required this.tourName,
    required this.tourDays,
    required this.passportOrNIDNumber,
    required this.address,
    required this.emergencyContact,

    required this.transactionDate,
  });

  @override
  State<PaymentSuccessPage> createState() => _PaymentSuccessPageState();
}

class _PaymentSuccessPageState extends State<PaymentSuccessPage> {
  String generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(
      7,
      (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }

  int calculateCharge1() {
    // 10% charge
    return (widget.baseAmount * 0.10).round();
  }

  int calculateCharge2() {
    int subtotal = widget.baseAmount + calculateCharge1();
    // প্রতি 1000 টাকার জন্য 9 টাকা
    return ((subtotal / 1000).ceil() * 9);
  }

  int calculateTotal() {
    return widget.baseAmount + calculateCharge1() + calculateCharge2();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.red,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 150),
            const SizedBox(height: 16),
            const Text(
              "Bill Pay Successful",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Travely.com",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Transaction Info Box
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.black),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TransactionRow(
                    title: "Transaction Number",
                    value: widget.transactionNumber,
                  ),
                  TransactionRow(
                    title: "Total Amount",
                    value: "${widget.baseAmount} Tk.",
                  ),
                  TransactionRow(
                    title: "বিদেশনেতার দশপার্সেন্ট ",
                    value: "${calculateCharge1()} Tk.",
                  ),
                  TransactionRow(
                    title: "Charge",
                    value: "${calculateCharge2()} Tk.",
                  ),
                  TransactionRow(
                    title: "Total",
                    value: "${calculateTotal()} Tk.",
                  ),
                  TransactionRow(
                    title: "Transaction Date",
                    value:
                        "${widget.transactionDate.day}/${widget.transactionDate.month}/${widget.transactionDate.year} "
                        "${widget.transactionDate.hour}:${widget.transactionDate.minute.toString().padLeft(2, '0')}",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      minimumSize: const Size(300, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TravelAppHomePageTravely(),
                        ),
                        (route) => false,
                      );
                    },
                    onLongPress: () {},
                    child: const Text(
                      "BACK TO HOME",
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      minimumSize: const Size(300, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TravelyReciptPage(
                            transaction: FormTransaction(
                              transactionNumber: widget.transactionNumber,
                              totalAmount: widget.baseAmount, // total amount including charges
                              travelerName: widget.travelerName,
                              email: widget.email,
                              phone: widget.phone,
                              adults: widget.adults,
                              children: 0, // যদি children info না থাকে, default 0
                              tourName: widget.tourName,
                              tourDays: widget.tourDays,
                            ),
                          ),
                        ),
                      );
                    },
                    onLongPress: () {},
                    child: const Text(
                      "View Risit",
                      style: TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: const [
                  Icon(
                    Icons.account_balance_wallet,
                    color: Colors.red,
                    size: 40,
                  ),
                  SizedBox(height: 5),
                  Text(
                    "নগদ\nতরঙ্গের শক্তিতে ডিজিটাল লেনদেন",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red, fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionRow extends StatelessWidget {
  final String title;
  final String value;

  const TransactionRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, color: Colors.black),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
