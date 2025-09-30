import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class NepalTourPage extends StatefulWidget {
  const NepalTourPage({super.key});

  @override
  State<NepalTourPage> createState() => _NepalTourPageState();
}

class _NepalTourPageState extends State<NepalTourPage> {
  String generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(
      7,
          (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }
  alertdialogue() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("⚠️ “বুক করার আগে সতর্কতা”"),
          content: SizedBox(
            height: 320,
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    "✅ প্যাকেজের অন্তর্ভুক্ত: বাজেট হোটেল, সকালের নাস্তা, লোকাল গাইড",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    "✅ নির্ধারিত সময়ে বুকিং কনফার্ম করলে সিট নিশ্চিত",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য ",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "❌ বুকিং কনফার্মের তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    "❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা আপনার নিজ দায়িত্বে",
                    style: TextStyle(fontSize: 18),
                  ),
                  Text(
                    "⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "ℹ️ প্রয়োজনীয় ওষুধ ও বিশেষ চাহিদা আগে থেকে জানাতে হবে",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(
                    height: 40,
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextButton(
                          child: const Text("❌ Not Today "),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),      ElevatedButton(

                          onPressed: () {
                            // একবারই জেনারেট করো
                            String trxNumber = generateTransactionNumber();

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LuxuryBookingFormPage(
                                  baseAmount: 35000,
                                  transactionNumber: trxNumber, tourDays: 7, tourPackageName: 'Nepal Tour Package', Name: 'Nepal', // এখানে সেই ভ্যালু পাঠানো হবে
                                ),
                              ),
                            );
                          },
                          child: const Text("✅ Book Now"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🇳🇵 Nepal Tour Plan"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/nepal (2).jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "🇳🇵 নেপাল ভ্রমণ পরিকল্পনা",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            const Text(
              "নেপাল হলো এমন একটি দেশ যেখানে কম খরচে অসাধারণ ভ্রমণের অভিজ্ঞতা পাওয়া যায়। "
              "হিমালয়ের সৌন্দর্য, কাঠমাণ্ডুর ঐতিহাসিক মন্দির, পোখরার লেকের শান্ত পরিবেশ এবং পাহাড়ি মানুষের সরল আতিথেয়তা আপনার যাত্রাকে করে তুলবে অবিস্মরণীয়। "
              "এই প্যাকেজে রাখা হয়েছে সহজ হোটেল, লোকাল ট্রান্সপোর্ট এবং এমন সব দর্শনীয় স্থান যা আপনাকে কম খরচে দেবে পূর্ণ ভ্রমণ আনন্দ।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            buildDayPlan("দিন ১: কাঠমাণ্ডু আগমন", [
              "ত্রিভুবন আন্তর্জাতিক বিমানবন্দরে পৌঁছানো",
              "বাজেট হোটেলে চেক-ইন",
              "সন্ধ্যায় ঠামেল স্ট্রিটে হাঁটা, লোকাল শপিং এবং সস্তা স্ট্রিট ফুড",
            ]),
            buildDayPlan("দিন ২: কাঠমাণ্ডু দর্শন", [
              "পশুপতিনাথ মন্দির ভ্রমণ",
              "বৌদ্ধনাথ স্তূপা দর্শন",
              "স্বয়ম্ভুনাথ (মাঙ্কি টেম্পল)",
              "দরবার স্কয়ার ঘুরা",
              "লোকাল বাজেট রেস্টুরেন্টে নেপালি খাবার",
            ]),
            buildDayPlan("দিন ৩: নগরকোট সানরাইজ", [
              "ভোরে নগরকোটে গিয়ে হিমালয়ের সূর্যোদয় দেখা",
              "ভক্তপুর দরবার স্কয়ার ভ্রমণ",
              "লোকাল ট্রান্সপোর্ট ব্যবহার করে বাজেট ফ্রেন্ডলি ট্যুর",
            ]),
            buildDayPlan("দিন ৪: পোখরা যাত্রা", [
              "লোকাল বাসে বাজেট ট্রিপ করে পোখরা যাত্রা",
              "ফেওয়া লেকে সস্তা বোট রাইড",
              "লেকসাইড এলাকায় সন্ধ্যার হাঁটা",
            ]),
            buildDayPlan("দিন ৫: পোখরা দর্শন", [
              "সারাংকোট থেকে বাজেট ভিউ পয়েন্টে সূর্যোদয়",
              "দেবীর জলপ্রপাত ভ্রমণ",
              "গুপ্তেশ্বর গুহা দেখা",
              "শান্তি স্তূপ ভ্রমণ",
            ]),
            buildDayPlan("দিন ৬: অ্যাডভেঞ্চার অভিজ্ঞতা", [
              "সাশ্রয়ী দামে প্যারাগ্লাইডিং/জিপ লাইন",
              "হাঁটাহাঁটি করে লোকাল পাহাড়ি গ্রাম দেখা",
              "স্ট্রিট ফুড ট্রাই করা",
            ]),
            buildDayPlan("দিন ৭: কাঠমাণ্ডু ফেরত ও শপিং", [
              "কাঠমাণ্ডুতে ফেরা",
              "ঠামেল মার্কেটে বাজেট শপিং",
              "দেশে ফেরার প্রস্তুতি",
            ]),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "✔ বাজেট হোটেল (৩-স্টার মানের)",
                    style: TextStyle(fontSize: 15),
                  ),
                  Text("✔ সকালের নাস্তা", style: TextStyle(fontSize: 15)),
                  Text("✔ সাইটসিয়িং ট্যুর", style: TextStyle(fontSize: 15)),
                  Text("✔ লোকাল গাইড", style: TextStyle(fontSize: 15)),
                  Text(
                    "🚌 এয়ারপোর্ট পিকআপ ও ড্রপ",
                    style: TextStyle(fontSize: 15),
                  ),
                  Text("🎟 এন্ট্রি টিকেট", style: TextStyle(fontSize: 15)),
                  Text("📷 ফটোস্পট সাজেশন", style: TextStyle(fontSize: 15)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "💰 প্যাকেজ খরচ:",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "প্রতি জন: ৩৫,০০০ টাকা (এয়ারফেয়ার ছাড়া)",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "📞 যোগাযোগ করুন:",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text("ট্রাভেল এজেন্সি:Travely Tour Agency"),
                  Text("হটলাইন: +880 1327402961"),
                  Text("ইমেইল: travely@gmail.com"),
                  Text("অফিস: মিরপুর, ঢাকা, বাংলাদেশ"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  alertdialogue();
                },
                icon: const Icon(Icons.flight_takeoff, color: Colors.black),
                label: const Text(
                  "এখনই বুক করুন",
                  style: TextStyle(color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDayPlan(String title, List<String> activities) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(height: 6, width: double.infinity),
          ...activities.map(
            (e) => Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: Text("• $e", style: const TextStyle(fontSize: 15)),
            ),
          ),
        ],
      ),
    );
  }
}
