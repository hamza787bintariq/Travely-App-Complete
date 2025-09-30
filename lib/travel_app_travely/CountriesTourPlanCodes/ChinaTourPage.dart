import 'dart:math';

import 'package:flutter/material.dart';
import '../tavelyFormPage.dart';
import 'BangladeshTourPage.dart';

class ChinaTourPage extends StatefulWidget {
  const ChinaTourPage({super.key});

  @override
  State<ChinaTourPage> createState() => _ChinaTourPageState();
}

class _ChinaTourPageState extends State<ChinaTourPage> {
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
            title: const Text("⚠️ “বুক করার আগে সতর্কতা”"),
            content: SizedBox(
              height: 300,
              width: 500,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text("✅ প্যাকেজের অন্তর্ভুক্ত: হোটেল, খাবার, গাইড",
                        style: TextStyle(fontSize: 18)),
                    Text("✅ নির্ধারিত সময়ে বুকিং কনফার্ম করলে সিট নিশ্চিত",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 8),
                    Text("✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য ",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 8),
                    Text("❌ বুকিং কনফার্মের তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়",
                        style: TextStyle(fontSize: 18)),
                    Text("❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 8),
                    Text("⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা আপনার নিজ দায়িত্বে",
                        style: TextStyle(fontSize: 18)),
                    Text("⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 8),
                    Text("ℹ️ প্রয়োজনীয় ওষুধ ও বিশেষ চাহিদা আগে থেকে জানাতে হবে",
                        style: TextStyle(fontSize: 18)),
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
                          ),      ElevatedButton(

                            onPressed: () {
                              // একবারই জেনারেট করো
                              String trxNumber = generateTransactionNumber();

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LuxuryBookingFormPage(
                                    transactionNumber: trxNumber, baseAmount: 15000, tourDays: 7, tourPackageName: 'China Tour Package', Name: 'China', // এখানে সেই ভ্যালু পাঠানো হবে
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
        title: const Text("🇨🇳 China Tour Plan"),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/china.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              "🇨🇳 চায়না ভ্রমণ পরিকল্পনা",

              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Intro
            const Text(
              "চীন একটি দেশ যেখানে প্রাচীন সভ্যতা আর আধুনিকতার অসাধারণ মিশ্রণ রয়েছে। "
                  "এখানে ভ্রমণে আপনি দেখতে পাবেন হাজার বছরের পুরনো ইতিহাসের ছোঁয়া, "
                  "বিশ্ববিখ্যাত গ্রেট ওয়াল অফ চায়না, ফরবিডেন সিটির রাজকীয় স্থাপত্য, "
                  "এবং সাংহাইয়ের মত আধুনিক শহরের উজ্জ্বল আলো। "
                  "প্রতিটি দিনই আপনাকে দেবে নতুন অভিজ্ঞতা—কখনো পাহাড় চূড়ায় দাঁড়িয়ে "
                  "সূর্যোদয় দেখা, আবার কখনো রঙিন মার্কেটে স্থানীয় খাবারের স্বাদ নেওয়া। "
                  "এই ট্যুরের মাধ্যমে আপনি একসাথে উপভোগ করবেন ইতিহাস, সংস্কৃতি, খাবার, "
                  "শপিং এবং রোমাঞ্চকর বিনোদন।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Day by Day Tour Plan
            buildDayPlan("দিন ১: বেইজিং আগমন", [
              "বেইজিং ক্যাপিটাল এয়ারপোর্টে পৌঁছে আমাদের প্রতিনিধি আপনাকে স্বাগত জানাবে।",
              "হোটেল চেক-ইন করার পর বিশ্রাম।",
              "সন্ধ্যায় ওয়াংফুজিং নাইট মার্কেট ঘুরে স্থানীয় স্ট্রিট ফুড উপভোগ।"
            ]),
            buildDayPlan("দিন ২: গ্রেট ওয়াল অফ চায়না", [
              "মুতিয়ানইউ সেকশনে গ্রেট ওয়াল ভ্রমণ।",
              "গ্রেট ওয়ালের কেবল কারে ওঠা-নামার বিশেষ অভিজ্ঞতা।",
              "চাইনিজ ডাম্পলিং ও ঐতিহ্যবাহী লাঞ্চ।"
            ]),
            buildDayPlan("দিন ৩: ফরবিডেন সিটি ও তিয়েনআনমেন স্কয়ার", [
              "ফরবিডেন সিটির প্রতিটি কোণে প্রাচীন চীনের রাজকীয় ইতিহাস।",
              "বিশ্বের বৃহত্তম পাবলিক স্কয়ার তিয়েনআনমেন ভ্রমণ।",
              "চাইনিজ চা অনুষ্ঠানে অংশগ্রহণ।"
            ]),
            buildDayPlan("দিন ৪: শি’আন যাত্রা", [
              "হাই স্পিড ট্রেনে শি’আন যাত্রা।",
              "টেরাকোটা আর্মির অসাধারণ ভাস্কর্য দেখা।",
              "রাতের খাবারের জন্য মুসলিম স্ট্রিট ফুড মার্কেট ঘোরা।"
            ]),
            buildDayPlan("দিন ৫: সাংহাই আগমন", [
              "সাংহাইয়ের বুন্দ ওয়াটারফ্রন্টে মনোরম নদীর ধারে হাঁটা।",
              "ওরিয়েন্টাল পার্ল টাওয়ার থেকে পুরো শহরের দৃশ্য দেখা।",
              "নানজিং রোডে শপিং।"
            ]),
            buildDayPlan("দিন ৬: সাংহাই ডিজনি রিসোর্ট", [
              "পুরো দিন সাংহাই ডিজনিল্যান্ডে কাটানো।",
              "রাতে ফায়ারওয়ার্ক শো ও নাইট প্যারেড উপভোগ।"
            ]),
            buildDayPlan("দিন ৭: দেশে ফেরা", [
              "শেষ মুহূর্তের শপিং।",
              "এয়ারপোর্ট ট্রান্সফার এবং দেশে ফেরার প্রস্তুতি।"
            ]),

            const SizedBox(height: 30),

            // Budget Friendly Package
            buildInfoCard("💰 বাজেট-ফ্রেন্ডলি প্যাকেজ (প্রতি জন)", [
              "✔ 3-স্টার হোটেল",
              "✔ সকালের নাস্তা অন্তর্ভুক্ত",
              "✔ স্থানীয় গাইড",
              "✔ সীমিত সাইটসিয়িং টিকিট",
              "✔ অভ্যন্তরীণ ট্রেন ভাড়া",
              "👉 মোট খরচ: আনুমানিক 28,000 টাকা"
            ]),


            const SizedBox(height: 20),

            // Package Excludes
            buildInfoCard("❌ প্যাকেজে অন্তর্ভুক্ত নয়", [
              "ভিসা প্রসেসিং",
              "আন্তর্জাতিক বিমান ভাড়া",
              "ব্যক্তিগত খরচ",
              "রাতের খাবার"
            ]),

            const SizedBox(height: 20),

            // Contact Info
            buildContactSection(),

            const SizedBox(height: 20),

            // FAQ Section
            buildFAQ(),

            const SizedBox(height: 40),

            // Booking Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  alertdialogue();
                },
                icon: const Icon(Icons.flight_takeoff),
                label: const Text("এখনই বুক করুন"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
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

  /// Reusable Day Plan Widget
  Widget buildDayPlan(String title, List<String> activities) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.redAccent.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent)),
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

  /// Reusable Info Card
  Widget buildInfoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green)),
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

  /// Contact Section
  Widget buildContactSection() {
    return SizedBox(
      width: double.infinity,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.orange.shade200.withOpacity(0.08),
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
      ),
    );
  }

  /// FAQ Section
  Widget buildFAQ() {
    return ExpansionTile(
      title: const Text("❓ প্রায় জিজ্ঞাসিত প্রশ্ন",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      children: const [
        ListTile(
          title: Text("ভিসা কি অন্তর্ভুক্ত আছে?"),
          subtitle: Text("না, ভিসা প্রসেসিং খরচ আলাদা।"),
        ),
        ListTile(
          title: Text("শিশুদের জন্য আলাদা ডিসকাউন্ট আছে কি?"),
          subtitle: Text("হ্যাঁ, ৫ বছরের নিচে শিশুদের জন্য ফ্রি।"),
        ),
        ListTile(
          title: Text("পেমেন্ট কিভাবে করব?"),
          subtitle: Text("বিকাশ, নগদ, ব্যাংক ট্রান্সফার অথবা ক্রেডিট কার্ডে।"),
        ),
      ],
    );
  }
}
