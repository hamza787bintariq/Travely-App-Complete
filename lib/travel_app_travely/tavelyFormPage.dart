import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'PaymentPageForTravel.dart';
import 'TravelyWidgets/TravelyEndDrawerWidget.dart';

class LuxuryBookingFormPage extends StatefulWidget {
  final int baseAmount;

  final String Name;
  final String transactionNumber;
  final String tourPackageName;
  final int tourDays;

  const LuxuryBookingFormPage({
    super.key,
    required this.baseAmount,
    required this.transactionNumber,
    required this.tourDays,
    required this.tourPackageName, required this.Name,
  });

  @override
  State<LuxuryBookingFormPage> createState() => _LuxuryBookingFormPageState();
}

class _LuxuryBookingFormPageState extends State<LuxuryBookingFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _travelerNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _adultsController = TextEditingController(
    text: "1",
  );

  final TextEditingController _passportController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emergencyContactController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.flight_takeoff, size: 35),
            Text(
              "Travely",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
          ],
        ),
        backgroundColor: Colors.blue.shade900,
      ),
      endDrawer: Travelyenddrawerwidget(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Container(
                height: 250,
                margin: const EdgeInsets.symmetric(horizontal: 0),
                padding: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey),
                ),
                child: Stack(
                  children: [
                    Image(image: AssetImage("assets/Exploring The World.jpg"),height: 270,),

                        Positioned(
                        top: 200,  child: Text(
                            "  Book Your Next Tour",
                            style: GoogleFonts.parisienne(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.white.withBlue(hashCode)                          ),
                          ),
                        ),
                    Align(
                      alignment: AlignmentGeometry.topRight,
                      child: Container(
                        height: 35,width: 120,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text("${widget.Name}",style: GoogleFonts.pattaya(fontSize: 18),),
                            Text("${widget.tourPackageName}",style: TextStyle(fontSize: 0,color: Colors.transparent),),

                            Text("${widget.tourDays}",style: TextStyle(fontSize: 0,color: Colors.transparent),),

                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Divider(color: Colors.grey),
              const SizedBox(height: 10),

              _buildField("Traveler Name", _travelerNameController),
              _buildField(
                "Email",
                _emailController,
                inputType: TextInputType.emailAddress,
              ),
              _buildField(
                "Phone",
                _phoneController,
                inputType: TextInputType.phone,
              ),
              _buildField(
                "Number of Adults",
                _adultsController,
                inputType: TextInputType.number,
              ),

              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 10),

              _buildField("Passport / NID Number", _passportController),
              _buildField("Address", _addressController),
              _buildField(
                "Emergency Contact",
                _emergencyContactController,
                inputType: TextInputType.phone,
              ),

              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade900,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    int adults = int.tryParse(_adultsController.text) ?? 1;
                    int totalAmount = widget.baseAmount * adults;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NagadPaymentEntryPage(
                          travelerName: _travelerNameController.text,
                          email: _emailController.text,
                          phone: _phoneController.text,
                          adults: adults,
                          baseAmount: totalAmount,
                          transactionNumber: widget.transactionNumber,
                          tourName: widget.tourPackageName,
                          tourDays: "${widget.tourDays} Days",
                          passportOrNIDNumber: _passportController.text,
                          address: _addressController.text,
                          emergencyContact: _emergencyContactController.text,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Proceed to Payment",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller, {
    TextInputType inputType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? "Enter $label" : null,
      ),
    );
  }
}

class TourPackageNameandDays extends StatelessWidget {
  final String title;
  final String value;
  const TourPackageNameandDays({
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
            style: const TextStyle(fontSize: 15, color: Colors.white),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
