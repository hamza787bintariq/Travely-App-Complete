import 'dart:math';
import 'package:flutter/material.dart';
import '../tavelyFormPage.dart';

class BangladeshTourPage extends StatefulWidget {
  late var _BangladeshTour = TourFee("৳২২,০০০ টাকা", "৳১২,০০০ টাকা");

  get BangladeshTour => _BangladeshTour;

  set BangladeshTour(value) {
    _BangladeshTour = value;
  }

  BangladeshTourPage({super.key});

  @override
  State<BangladeshTourPage> createState() => _BangladeshTourPageState();
}

class _BangladeshTourPageState extends State<BangladeshTourPage> {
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
          title: const Text("⚠️ বুক করার আগে সতর্কতা"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text("✅ হোটেল + খাবার + লোকাল ট্রান্সপোর্ট অন্তর্ভুক্ত"),
              Text("✅ সিট নিশ্চিতকরণে দ্রুত বুকিং কনফার্ম করুন"),
              Text("❌ বুকিং কনফার্মের ৩ দিন পর টাকা ফেরতযোগ্য নয়"),
              Text("⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা যাত্রীর নিজ দায়িত্বে"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("❌ Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                String trxNumber = generateTransactionNumber();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LuxuryBookingFormPage(
                      baseAmount: 22000,
                      transactionNumber: trxNumber,
                      tourDays: 15,
                      tourPackageName: 'Bangladesh Budget Tour (15 Days)',
                      Name: 'Bangladesh',
                    ),
                  ),
                );
              },
              child: const Text("✅ Book Now"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🇧🇩 Bangladesh Budget Tour (15 Days)"),
        backgroundColor: Colors.green.shade800,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/Bangaladesh (3).jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "🇧🇩 বাংলাদেশ বাজেট ট্যুর (১৫ দিন / ১৪ রাত)",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "বাংলাদেশের প্রাকৃতিক সৌন্দর্য, ঐতিহ্য, নদী, পাহাড়, সমুদ্র, ঐতিহাসিক নিদর্শন সব একসাথে কম খরচে ঘুরে দেখা। "
                  "এই প্যাকেজে ঢাকা – সিলেট – সুনামগঞ্জ – চট্টগ্রাম – কক্সবাজার – সেন্টমার্টিন – সুন্দরবন – বরিশাল – কুয়াকাটা – সোনারগাঁও সব অন্তর্ভুক্ত।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Day by Day Tour Plan (1–15)
            buildDayPlan("দিন ১: ঢাকা", [
              "লালবাগ কেল্লা, আহসান মঞ্জিল, হাতিরঝিল",
              "ঢাকায় রাত্রীযাপন"
            ]),
            buildDayPlan("দিন ২–৩: সিলেট", [
              "শাহজালাল ও শাহপরান মাজার দর্শন",
              "জাফলং, বিছানাকান্দি, চা-বাগান ভ্রমণ"
            ]),
            buildDayPlan("দিন ৪–৫: সুনামগঞ্জ", [
              "টাঙ্গুয়ার হাওর নৌকায় রাত্রীযাপন",
              "বারিক টিলা ও যাদুকাটা নদী ভ্রমণ"
            ]),
            buildDayPlan("দিন ৬–৭: চট্টগ্রাম ও রাঙ্গামাটি", [
              "পতেঙ্গা সৈকত, ফয়’স লেক",
              "কাপ্তাই লেক বোট ট্রিপ, ঝুলন্ত ব্রিজ"
            ]),
            buildDayPlan("দিন ৮–৯: কক্সবাজার ও সেন্টমার্টিন", [
              "ইনানি বিচ, হিমছড়ি",
              "কোরাল আইল্যান্ড, সীফুড BBQ"
            ]),
            buildDayPlan("দিন ১০–১১: সুন্দরবন", [
              "হারবারিয়া, কটকা, কচিখালি অভয়ারণ্য",
              "বন্যপ্রাণী দর্শন (হরিণ, কুমির, পাখি)"
            ]),
            buildDayPlan("দিন ১২: বরিশাল", [
              "গুড়াদিয়া মসজিদ, দুর্গাসাগর",
              "নদীর ধারে হাঁটা"
            ]),
            buildDayPlan("দিন ১৩: কুয়াকাটা", [
              "সানরাইজ + সানসেট",
              "রাঙাবালি দ্বীপ ভ্রমণ"
            ]),
            buildDayPlan("দিন ১৪: সোনারগাঁও", [
              "পানাম নগরী",
              "লোকশিল্প জাদুঘর ও হস্তশিল্প মার্কেট"
            ]),
            buildDayPlan("দিন ১৫: ঢাকা", [
              "নিউমার্কেট/বসুন্ধরা সিটি শপিং",
              "ট্যুর সমাপ্তি"
            ]),

            const SizedBox(height: 20),

            // Price Section
            buildPriceCard(),

            const SizedBox(height: 20),

            // Package Includes
            buildInfoCard("✅ প্যাকেজে যা অন্তর্ভুক্ত", [
              "✔ নন-এসি বাস/ট্রেন টিকেট",
              "✔ বাজেট হোটেল/গেস্টহাউস",
              "✔ প্রতিদিন সকালের নাস্তা + সিম্পল লাঞ্চ",
              "✔ লোকাল ট্রান্সপোর্ট (রিকশা, সিএনজি)",
              "✔ ট্যুর গাইড + বেসিক ট্রাভেল ইন্স্যুরেন্স",
            ]),

            const SizedBox(height: 20),

            // Package Excludes
            buildInfoCard("❌ প্যাকেজে অন্তর্ভুক্ত নয়", [
              "❌ বিমানের টিকিট",
              "❌ শপিং / ব্যক্তিগত খরচ",
              "❌ বিশেষ খাবার (সীফুড, BBQ)",
              "❌ ক্যামেরা/ড্রোন চার্জ",
            ]),

            const SizedBox(height: 20),

            // কেন ট্যুর সেরা
            buildInfoCard("🛎 কেন এই ট্যুর সেরা?", [
              "✔ দেশের প্রায় সব বিখ্যাত স্থান কভার",
              "✔ বাজেট হোটেল ও লোকাল ট্রান্সপোর্ট",
              "✔ পরিবার, ছাত্রছাত্রী ও বন্ধুদের জন্য উপযোগী",
              "✔ গ্রুপ ট্যুর হওয়ায় খরচ ভাগ হয়ে যায়",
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
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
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
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 6),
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
        color: Colors.green.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "💰 ট্যুর প্যাকেজ মূল্য",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text("প্রাপ্তবয়স্ক: ৳২২,০০০ (১৫ দিন / ১৪ রাত)"),
          Text("শিশু (৫–১০ বছর): ৳১২,০০০"),
        ],
      ),
    );
  }

  Widget buildInfoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blueGrey.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 6),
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
}

class TourFee {
  late String AdultTourFee;
  late String ChildrenTourFee;
  TourFee(this.AdultTourFee, this.ChildrenTourFee);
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
        Text("ট্রাভেল এজেন্সি: Travely Tour Agency"),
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
