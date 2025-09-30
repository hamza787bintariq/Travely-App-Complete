import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class JapanTourPage extends StatefulWidget {
  const JapanTourPage({super.key});

  @override
  State<JapanTourPage> createState() => _JapanTourPageState();
}

class _JapanTourPageState extends State<JapanTourPage> {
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
            height: 300,
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    "✅ প্যাকেজের অন্তর্ভুক্ত: হোটেল, লোকাল ট্রান্সপোর্ট, গাইড",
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
                          child: const Text("❌ Not Today ! "),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                        ElevatedButton(
                          onPressed: () {
                            // একবারই জেনারেট করো
                            String trxNumber = generateTransactionNumber();

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LuxuryBookingFormPage(
                                  baseAmount: 75000,
                                  transactionNumber:
                                      trxNumber, tourDays: 5, tourPackageName: 'Japan Tour Package', Name: 'Japan', // এখানে সেই ভ্যালু পাঠানো হবে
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
        title: const Text("🇯🇵 Japan Tour Plan"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/japan.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "🇯🇵 জাপান ভ্রমণ পরিকল্পনা",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "জাপান একটি এমন দেশ যেখানে একসাথে প্রযুক্তি, সংস্কৃতি আর প্রকৃতির সৌন্দর্য উপভোগ করা যায়। এই বাজেট ট্যুর প্ল্যান তৈরি করা হয়েছে সাধারণ ভ্রমণকারীদের জন্য, যারা কম খরচে জাপানের আসল রূপ দেখতে চান। এখানে আপনি পাবেন টোকিওর ব্যস্ত জীবন, কিয়োটোর ঐতিহ্যবাহী মন্দির, ওসাকার খাবারের জগৎ এবং ফুজির প্রাকৃতিক সৌন্দর্য—all in one প্যাকেজ।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            buildDayPlan("দিন ১: টোকিও আগমন", [
              "নারিতা আন্তর্জাতিক বিমানবন্দর পৌঁছানো",
              "বাজেট হোটেল চেক-ইন",
              "শিবুয়া ক্রসিং এবং রাতের টোকিও হাঁটাহাঁটি",
            ]),
            buildDayPlan("দিন ২: টোকিও বাজেট সিটি ট্যুর", [
              "আসাকুসা সেনসো-জি টেম্পল",
              "ইউয়েনো পার্ক",
              "স্ট্রিট ফুড এক্সপেরিয়েন্স",
            ]),
            buildDayPlan("দিন ৩: মাউন্ট ফুজি ভ্রমণ", [
              "বাসে ফুজি ফাইভ লেক",
              "লোকাল ট্রেইল ও ছোট কেবল কারে ভ্রমণ",
              "লোকাল মার্কেটে সুভেনির শপিং",
            ]),
            buildDayPlan("দিন ৪: কিয়োটো যাত্রা", [
              "লোকাল ট্রেনে কিয়োটো যাত্রা",
              "ফুশিমি ইনারি শ্রাইন",
              "কিয়োমিজু-দেরা মন্দির",
            ]),
            buildDayPlan("দিন ৫: ওসাকা বাজেট ট্যুর", [
              "ওসাকা ক্যাসেল ভিজিট",
              "দোতোনবোরি স্ট্রিট ফুড",
              "নাম্বা শপিং স্ট্রিট",
            ]),

            const SizedBox(height: 30),
            buildPriceCard(),
            const SizedBox(height: 20),

            buildInfoCard("প্যাকেজের অন্তর্ভুক্ত", [
              "✔ বাজেট হোটেল (৩-স্টার মানের)",
              "✔ সকালের নাস্তা",
              "✔ লোকাল ট্রেন ও বাস টিকিট",
              "✔ নির্দিষ্ট স্থানে গাইড সাপোর্ট",
              "✔ সাইটসিয়িং টিকিট",
            ]),
            const SizedBox(height: 20),

            buildInfoCard("প্যাকেজে অন্তর্ভুক্ত নয়", [
              "❌ ভিসা প্রসেসিং",
              "❌ আন্তর্জাতিক বিমান ভাড়া",
              "❌ লাঞ্চ ও ডিনার",
              "❌ ব্যক্তিগত কেনাকাটা",
            ]),
            const SizedBox(height: 20),

            buildContactSection(),
            const SizedBox(height: 20),

            buildFAQ(),
            const SizedBox(height: 40),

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
                  backgroundColor: Colors.teal,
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildDayPlan(String title, List<String> activities) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.indigo.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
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

  Widget buildPriceCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "💰 বাজেট ট্যুর প্যাকেজ মূল্য",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text("প্রতি ব্যক্তি: ৭৫,০০০ টাকা (৫ দিন, ৪ রাত)"),
        ],
      ),
    );
  }

  Widget buildInfoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          ...items.map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(e, style: const TextStyle(fontSize: 15,color: Colors.black)),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildContactSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "📞 যোগাযোগ করুন",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text("ট্রাভেল এজেন্সি:Travely Tour Agency"),
          Text("হটলাইন: +880 1327402961"),
          Text("ইমেইল: travely@gmail.com"),
          Text("অফিস: মিরপুর, ঢাকা, বাংলাদেশ"),
        ],
      ),
    );
  }

  Widget buildFAQ() {
    return ExpansionTile(
      title: const Text(
        "❓ প্রায় জিজ্ঞাসিত প্রশ্ন",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      children: const [
        ListTile(
          title: Text("ভিসা কি অন্তর্ভুক্ত আছে?"),
          subtitle: Text("না, ভিসা আলাদা প্রসেস করতে হবে।"),
        ),
        ListTile(
          title: Text("টাকা কিভাবে পেমেন্ট করব?"),
          subtitle: Text("বিকাশ, নগদ, ব্যাংক ট্রান্সফার অথবা ক্রেডিট কার্ডে।"),
        ),
        ListTile(
          title: Text("এই প্যাকেজ কি কাস্টমাইজ করা যাবে?"),
          subtitle: Text("হ্যাঁ, চাইলে নির্দিষ্ট শহর বাদ/যোগ করা যাবে।"),
        ),
      ],
    );
  }
}
