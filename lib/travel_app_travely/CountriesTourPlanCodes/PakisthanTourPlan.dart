import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class PakistanTourPage extends StatefulWidget {
  const PakistanTourPage({super.key});

  @override
  State<PakistanTourPage> createState() => _PakistanTourPageState();
}

class _PakistanTourPageState extends State<PakistanTourPage> {
  String generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(
      7,
          (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }
  alertdialogue({required String packageType, required int amount}) {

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
                      "আপনি '${packageType}' প্যাকেজ বুক করতে যাচ্ছেন। অনুগ্রহ করে নিচের তথ্যগুলো মনোযোগ দিয়ে পড়ুন।",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "✅ প্যাকেজের অন্তর্ভুক্ত: হোটেল, সকালের খাবার, গাইড, লোকাল পরিবহন।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      "✅ নির্ধারিত সময়ে বুকিং কনফার্ম করলে সিট নিশ্চিত।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "❌ তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      "❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "⚠️ ব্যক্তিগত জিনিসপত্রের নিরাপত্তা আপনার নিজ দায়িত্বে।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      "⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "ℹ️ প্রয়োজনীয় ওষুধ ও বিশেষ চাহিদা আগে থেকে জানাতে হবে।",
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 40,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextButton(
                            child: const Text("❌ Not Today"),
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
                                    baseAmount: 40000,
                                    transactionNumber: trxNumber, tourDays: 7, tourPackageName: 'Pakistan Tour Package', Name: 'Pakistan', // এখানে সেই ভ্যালু পাঠানো হবে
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
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🇵🇰 Pakistan Tour Plan"),
        backgroundColor: Colors.grey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/pakisthan.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "🇵🇰 পাকিস্তান ভ্রমণ পরিকল্পনা",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "পাকিস্তান হলো প্রাকৃতিক সৌন্দর্য, ঐতিহাসিক নিদর্শন আর পাহাড়ি সৌন্দর্যের দেশ। "
                  "লাহোরের সংস্কৃতি, ইসলামাবাদের আধুনিকতা এবং হুনজা ভ্যালির অপরূপ দৃশ্য ভ্রমণকারীদের জন্য এক অনন্য অভিজ্ঞতা এনে দেয়। "
                  "আপনি চাইলে সহজ বাজেট ফ্রেন্ডলি প্যাকেজ অথবা প্রিমিয়াম প্যাকেজ বেছে নিতে পারেন।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            buildDayPlan("দিন ১: ইসলামাবাদ আগমন", [
              "ইসলামাবাদ এয়ারপোর্টে পৌঁছানো",
              "হোটেল চেক-ইন এবং রেস্ট",
              "ফয়সাল মসজিদ ও দমন-এ-কোহ ভ্রমণ"
            ]),
            buildDayPlan("দিন ২: ইসলামাবাদ সিটি ট্যুর", [
              "পাকিস্তান মনুমেন্ট পরিদর্শন",
              "লোক বিরসা মিউজিয়াম ভ্রমণ",
              "সেন্টরাস মল-এ শপিং"
            ]),
            buildDayPlan("দিন ৩: লাহোর যাত্রা", [
              "ইসলামাবাদ থেকে লাহোর যাত্রা (ট্রেন/বাস/ফ্লাইট)",
              "লাহোর ফোর্ট এবং বাদশাহী মসজিদ দর্শন",
              "শালিমার গার্ডেন ঘুরে দেখা"
            ]),
            buildDayPlan("দিন ৪: লাহোর সিটি ট্যুর", [
              "লাহোর মিউজিয়াম পরিদর্শন",
              "আনারকলি বাজারে কেনাকাটা",
              "ওয়াগাহ বর্ডার ফ্ল্যাগ অনুষ্ঠান দেখা"
            ]),
            buildDayPlan("দিন ৫: হুনজা ভ্যালি যাত্রা", [
              "গিলগিট-বালতিস্তান পথে যাত্রা",
              "কারাকোরাম হাইওয়ে ভ্রমণ",
              "স্থানীয় হোটেল চেক-ইন"
            ]),
            buildDayPlan("দিন ৬: হুনজা এক্সপ্লোরেশন", [
              "বাল্টিত ফোর্ট দর্শন",
              "আলতিত ফোর্ট দর্শন",
              "পাসু কনস ভ্রমণ"
            ]),
            buildDayPlan("দিন ৭: ইসলামাবাদ ফিরে আসা ও দেশে ফেরা", [
              "শেষ মুহূর্তের শপিং",
              "এয়ারপোর্ট ট্রান্সফার",
              "দেশে ফেরার প্রস্তুতি"
            ]),
            const SizedBox(height: 30),
            buildPriceCard(),
            const SizedBox(height: 20),
            buildInfoCard("প্যাকেজের অন্তর্ভুক্ত", [
              "✔ 4-স্টার হোটেল (6 রাত) থাকার ব্যবস্থা",
              "✔ সকালের নাস্তা (প্রতিদিন)",
              "✔ এয়ারপোর্ট পিকআপ ও ড্রপ",
              "✔ আভ্যন্তরীণ পরিবহন (বাস/কার/ফ্লাইট অনুযায়ী)",
              "✔ লোকাল গাইড (ইংরেজি/উর্দু/বাংলা অনুরোধে)",
              "✔ দর্শনীয় স্থানগুলোর টিকিট"
            ]),
            const SizedBox(height: 20),
            buildInfoCard("প্যাকেজে অন্তর্ভুক্ত নয়", [
              "❌ আন্তর্জাতিক বিমানভাড়া (ঢাকা ↔ ইসলামাবাদ)",
              "❌ ভিসা ফি (প্রয়োজনে)",
              "❌ ব্যক্তিগত খরচ, টিপস, ইনসুরেন্স",
              "❌ ঐচ্ছিক ট্যুর (যেমন হাইকিং বা জিপ সাফারি)"
            ]),
            const SizedBox(height: 20),
            buildInfoCard("অতিরিক্ত এড-অন (চাহিদা অনুযায়ী)", [
              "🔸 জিপ সাফারি — অতিরিক্ত ফি",
              "🔸 হাইকিং ট্যুর",
              "🔸 ট্রাভেল ইনসুরেন্স",
              "🔸 ফটোগ্রাফি প্যাকেজ"
            ]),
            const SizedBox(height: 20),
            buildContactSection(),
            const SizedBox(height: 20),
            buildFAQ(),
            const SizedBox(height: 40),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Budget Friendly Button
                  const SizedBox(width: 20),
                  // Premium Button
                  ElevatedButton.icon(
                    onPressed: () {
                      alertdialogue(packageType: "প্রিমিয়াম", amount: 450000);
                    },
                    icon: const Icon(Icons.flight_takeoff),
                    label: const Text("প্রিমিয়াম বুক করুন"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildDayPlan(String title, List<String> activities) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
            const SizedBox(height: 6),
            ...activities.map(
                  (e) => Padding(
                padding: const EdgeInsets.only(left: 8, top: 4),
                child: Text("• $e", style: const TextStyle(fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPriceCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("💰 ট্যুর প্যাকেজ মূল্য",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text("বাজেট ফ্রেন্ডলি: প্রতি ব্যক্তি ১,৫০,০০০ টাকা (৭ দিন, ৬ রাত)"),
        ],
      ),
    );
  }

  Widget buildInfoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.redAccent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
          const SizedBox(height: 10),
          ...items.map(
                (e) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(e, style: const TextStyle(fontSize: 15)),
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
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("📞 যোগাযোগ করুন",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
      title: const Text("❓ প্রায় জিজ্ঞাসিত প্রশ্ন",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      children: const [
        ListTile(
          title: Text("ভিসা লাগবে কি?"),
          subtitle: Text("হ্যাঁ, বাংলাদেশি নাগরিকদের জন্য পাকিস্তান ভিসা প্রয়োজন।"),
        ),
        ListTile(
          title: Text("হুনজা ভ্যালিতে যাওয়া নিরাপদ কি?"),
          subtitle: Text("হ্যাঁ, পর্যটকদের জন্য নিরাপদ — লোকাল গাইড সাথে দেওয়া হয়।"),
        ),
        ListTile(
          title: Text("পেমেন্ট কিভাবে করা যাবে?"),
          subtitle: Text("বিকাশ, ব্যাংক ট্রান্সফার, নগদ বা ক্রেডিট/ডেবিট কার্ড।"),
        ),
      ],
    );
  }
}
