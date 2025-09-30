import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
class TravelyReciptPage extends StatefulWidget {
  final FormTransaction transaction;

  TravelyReciptPage({required this.transaction});

  @override
  State<TravelyReciptPage> createState() => _TravelyReciptPageState();
}

class _TravelyReciptPageState extends State<TravelyReciptPage> {
  @override
  Widget build(BuildContext context) {
    DateTime paymentTime = DateTime.now();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Payment Success", style: GoogleFonts.poppins()),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              "Thank you for your booking.",
              style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 20),

            // Transaction Info Card
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TransactionRow(title: "Transaction #", value: widget.transaction.transactionNumber),
                    TransactionRow(title: "Payment Date", value: "${paymentTime.day}-${paymentTime.month}-${paymentTime.year} at ${paymentTime.hour}:${paymentTime.minute.toString().padLeft(2, '0')}"),
                    Divider(height: 20, thickness: 1),
                    TransactionRow(title: "Traveler Name", value: widget.transaction.travelerName),
                    TransactionRow(title: "Email", value: widget.transaction.email),
                    TransactionRow(title: "Phone", value: widget.transaction.phone),
                    TransactionRow(title: "Adults", value: "${widget.transaction.adults}"),
                    TransactionRow(title: "Children", value: "${widget.transaction.children}"),
                    Divider(height: 20, thickness: 1),
                    TransactionRow(title: "Tour Name", value: widget.transaction.tourName),
                    TransactionRow(title: "Tour Days", value: widget.transaction.tourDays),
                    Divider(height: 20, thickness: 1),
                    TransactionRow(title: "Amount", value: "${widget.transaction.totalAmount} Tk."),
                    TransactionRow(title: "দেশনেতার 10%", value: "${widget.transaction.calculateCharge1().toStringAsFixed(2)} Tk."),
                    TransactionRow(title: "Charge(Per 1000 Tk=9 Tk)", value: "${widget.transaction.calculateCharge2().toStringAsFixed(2)} Tk."),
                    Divider(height: 20, thickness: 1),
                    TransactionRow(title: "Total Paid", value: "${widget.transaction.calculateTotal().toStringAsFixed(2)} Tk."),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [ElevatedButton.icon(
                onPressed: () {
                  _generatePdf(widget.transaction);
                },
                icon: Icon(Icons.download),
                label: Text("Download Receipt"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade700,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),

                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Navigate to My Events / Dashboard
                  },
                  icon: Icon(Icons.event),
                  label: Text("My Events"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade700,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Align(
              alignment: Alignment.center,
              child: Text(
                "Powered by Travely",
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Generic Transaction Row Widget
class TransactionRow extends StatelessWidget {
  final String title;
  final String value;

  TransactionRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500)),
          Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Form Transaction Model
class FormTransaction {
  final String transactionNumber;
  final int totalAmount;
  final String travelerName;
  final String email;
  final String phone;
  final int adults;
  final int children;
  final String tourName;
  final String tourDays;

  FormTransaction({
    required this.transactionNumber,
    required this.totalAmount,
    required this.travelerName,
    required this.email,
    required this.phone,
    required this.adults,
    required this.children,
    required this.tourName,
    required this.tourDays,
  });

  double calculateCharge1() => totalAmount * 0.1; // 10%

  double calculateCharge2() {
    double subtotal = totalAmount + calculateCharge1();
    return ((subtotal / 1000).ceil()) * 9; // per 1000 Tk 9 Tk
  }

  double calculateTotal() => totalAmount + calculateCharge1() + calculateCharge2();
}


Future<void> _generatePdf(FormTransaction transaction) async {
  final pdf = pw.Document();

  final paymentTime = DateTime.now();

  pdf.addPage(
    pw.Page(
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Center(
            child: pw.Text("Payment Receipt",
                style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
          ),
          pw.SizedBox(height: 20),
          pw.Text("Transaction #: ${transaction.transactionNumber}"),
          pw.Text("Date: ${paymentTime.day}-${paymentTime.month}-${paymentTime.year} "
              "at ${paymentTime.hour}:${paymentTime.minute.toString().padLeft(2, '0')}"),
          pw.Divider(),

          pw.Text("Traveler Name: ${transaction.travelerName}"),
          pw.Text("Email: ${transaction.email}"),
          pw.Text("Phone: ${transaction.phone}"),
          pw.Text("Adults: ${transaction.adults}"),
          pw.Text("Children: ${transaction.children}"),
          pw.Divider(),

          pw.Text("Tour: ${transaction.tourName}"),
          pw.Text("Duration: ${transaction.tourDays}"),
          pw.Divider(),

          pw.Text("Amount: ${transaction.totalAmount} Tk"),
          pw.Text("দেশনেতার 10%: ${transaction.calculateCharge1().toStringAsFixed(2)} Tk"),
          pw.Text("Charge (Per 1000=9Tk): ${transaction.calculateCharge2().toStringAsFixed(2)} Tk"),
          pw.Divider(),
          pw.Text("Total Paid: ${transaction.calculateTotal().toStringAsFixed(2)} Tk",
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 20),
          pw.Center(
            child: pw.Text("Powered by Travely",
                style: pw.TextStyle(fontSize: 10, color: PdfColors.grey)),
          ),
        ],
      ),
    ),
  );

  // Save or Preview PDF
  await Printing.layoutPdf(
    onLayout: (format) async => pdf.save(),
  );
}

