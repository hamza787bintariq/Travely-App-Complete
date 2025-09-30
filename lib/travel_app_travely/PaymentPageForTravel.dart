import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travely_complete_app/travel_app_travely/payment_pin_entry_page.dart';



class NagadPaymentEntryPage extends StatefulWidget {
  final int adults;
  final int baseAmount;
  final String transactionNumber;

  final String travelerName;
  final String email;
  final String phone;
  final String tourName;
  final String tourDays;
  final String passportOrNIDNumber;
  final String address;

  final String emergencyContact;
  NagadPaymentEntryPage({
    super.key,
    required this.adults,
    required this.baseAmount,
    required this.transactionNumber,
    required this.travelerName,
    required this.email,
    required this.phone,
    required this.tourName,
    required this.tourDays,
    required this.passportOrNIDNumber,
    required this.address,
    required this.emergencyContact,
  });

  @override
  State<NagadPaymentEntryPage> createState() => _NagadPaymentEntryPageState();
}

class _NagadPaymentEntryPageState extends State<NagadPaymentEntryPage> {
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
    return (widget.baseAmount * widget.adults) +
        calculateCharge1() +
        calculateCharge2();
  }

  final TextEditingController _accountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.red.shade700,
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ Scroll যোগ করা হলো
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                const Icon(Icons.shopping_cart, size: 70, color: Colors.white),

                const SizedBox(height: 10),

                Text(
                  "Sandbox Merchant",
                  style: GoogleFonts.hindSiliguri(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 25),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TransactionPaymentPageRow(
                        title: "Transaction Number",
                        value: widget.transactionNumber,
                      ),
                      TransactionPaymentPageRow(
                        title: "Total Amount",
                        value: "${widget.baseAmount} Tk.",
                      ),
                      TransactionPaymentPageRow(
                        title: "বিদেশনেতার দশপার্সেন্ট ",
                        value: "${calculateCharge1()} Tk.",
                      ),
                      TransactionPaymentPageRow(
                        title: "Charge",
                        value: "${calculateCharge2()} Tk.",
                      ),
                      TransactionPaymentPageRow(
                        title: "Total",
                        value: "${calculateTotal()} Tk.",
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 35),

                Text(
                  "Your Nagad Account Number",
                  style: GoogleFonts.hindSiliguri(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    controller: _accountController,
                    keyboardType: TextInputType.number,
                    maxLength: 11,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      counterText: "",
                      hintText: "01XXXXXXXXX",
                      hintStyle: TextStyle(color: Colors.black),
                    ),
                    style: const TextStyle(color: Colors.black),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _button("Proceed", () {
                      if (_accountController.text.length == 11) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentPinPage(
                              travelerName: widget.travelerName,
                              email: widget.email,
                              phone: widget.phone,
                              adults: widget.adults,
                              baseAmount: widget.baseAmount,
                              transactionNumber: widget.transactionNumber,
                              tourName: widget.tourName,
                              tourDays: widget.tourDays,
                              passportOrNIDNumber: widget.passportOrNIDNumber,
                              address: widget.address,
                              emergencyContact: widget.emergencyContact,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Enter valid 11-digit Nagad number"),
                          ),
                        );
                      }
                    }),
                    const SizedBox(width: 12),
                    _button("Close", () {
                      Navigator.pop(context);

                      Navigator.pop(context);
                    }),
                  ],
                ),
                SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.task_alt_sharp, color: Colors.white),
                    SizedBox(width: 5),
                    Text(
                      "বিশেষদ্রষ্টব্যঃ আমাদের চগদ অ্যাপ থেকে নিয়মিত \nবিদেশ নেতার দশ পার্সেন্ট পরিশোধ করা হয়ে থাকে  \nতাই আপনারা নেতার Zoom Platform  এ পালিত  \nজাতীয়তাবাদী কুকুরের দলে থেকে নিরাপদে থাকবেন।\nধন্যবাদ 💚",style: TextStyle(color: Colors.white.withBlue(hashCode),fontWeight: FontWeight.bold),
                    ),
                  ],
                ),

                const SizedBox(height: 30), // Spacer এর বদলে
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.loupe_rounded, color: Colors.white, size: 25),
                    Text(
                      "চগদ",
                      style: GoogleFonts.hindSiliguri(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Text(
                  "নগদের দিন শেষ চগদের বাংলাদ্যাশ",
                  style: GoogleFonts.hindSiliguri(
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
      ),
      onPressed: onTap,
      child: Text(text),
    );
  }
}

class TransactionPaymentPageRow extends StatelessWidget {
  final dynamic title;
  final dynamic value;

  const TransactionPaymentPageRow({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
