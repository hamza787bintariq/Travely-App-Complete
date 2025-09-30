import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'PaymentPageForTravel.dart';
import 'PaymentSucsessAPP.dart';

class PaymentPinPage extends StatefulWidget {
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

  PaymentPinPage({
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
  });

  @override
  State<PaymentPinPage> createState() => _PaymentPinPageState();
}

class _PaymentPinPageState extends State<PaymentPinPage> {
  int calculateCharge1() => (widget.baseAmount * 0.10).round();

  int calculateCharge2() {
    int subtotal = widget.baseAmount + calculateCharge1();
    return ((subtotal / 1000).ceil() * 9);
  }

  int calculateTotal() {
    return (widget.baseAmount * widget.adults) +
        calculateCharge1() +
        calculateCharge2();
  }

  final TextEditingController _pinController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFD32F2F), Color(0xFFB71C1C)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 100,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Sandbox Merchant",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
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
                          title: "বিদেশনেতার দশপার্সেন্ট",
                          value: "${calculateCharge1()} Tk.",
                        ),
                        TransactionPaymentPageRow(
                          title: "Extra Charge",
                          value: "${calculateCharge2()} Tk.",
                        ),
                        TransactionPaymentPageRow(
                          title: "Total",
                          value: "${calculateTotal()} Tk.",
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Enter PIN",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 95),
                    child: PinCodeTextField(
                      appContext: context,
                      length: 4,
                      keyboardType: TextInputType.number,
                      controller: _pinController,
                      textStyle: TextStyle(color: Colors.black),
                      obscureText: true,
                      obscuringCharacter: "*",
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 50,
                        inactiveFillColor: Colors.white,
                        inactiveColor: Colors.white,
                        activeFillColor: Colors.white,
                        selectedFillColor: Colors.white,
                      ),
                      cursorColor: Colors.red,
                      animationDuration: const Duration(milliseconds: 200),
                      enableActiveFill: true,
                      onChanged: (value) {},
                      onCompleted: (value) {
                        debugPrint("Entered PIN: $value");
                      },
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          if (_pinController.text == "3607") {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: const [
                                    Text("Payment Successful "),
                                    Icon(
                                      Icons.check,
                                      color: Colors.green,
                                      size: 25,
                                    ),
                                  ],
                                ),
                              ),
                            );
                            DateTime transactionDate = DateTime.now();
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentSuccessPage(
                                  transactionNumber: widget.transactionNumber,
                                  baseAmount: widget.baseAmount,
                                  adults: widget.adults,
                                  travelerName: widget.travelerName,
                                  email: widget.email,
                                  phone: widget.phone,
                                  tourName: widget.tourName,
                                  tourDays: widget.tourDays,
                                  passportOrNIDNumber:
                                      widget.passportOrNIDNumber,
                                  address: widget.address,
                                  emergencyContact: widget.emergencyContact,
                                  transactionDate: transactionDate,
                                ),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Row(
                                  children: const [
                                    Text("Payment Failed "),
                                    Icon(
                                      Icons.close,
                                      color: Colors.red,
                                      size: 25,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        },
                        child: const Text("Proceed"),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 12,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text("Close"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                  const Icon(
                    Icons.account_balance_wallet,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "চগদ \nচগদের বাংলাদ্যাশে ডিজিটাল লেনদেন",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 17),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TransactionPaymentPageRow extends StatelessWidget {
  final String title;
  final String value;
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
