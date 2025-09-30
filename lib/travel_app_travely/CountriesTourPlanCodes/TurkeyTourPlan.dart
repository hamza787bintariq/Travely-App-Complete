import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class TurkeyTourPage extends StatefulWidget {
  const TurkeyTourPage({super.key});

  @override
  State<TurkeyTourPage> createState() => _TurkeyTourPageState();
}

class _TurkeyTourPageState extends State<TurkeyTourPage> {
  String generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(
      7,
          (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }
  alertdialogue(String packageType, int amountBDT, int amountUSD){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("⚠️ “বুক করার আগে সতর্কতা”"),
        content:  SizedBox(
          height: 350,width:500,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text("✅ প্যাকেজের অন্তর্ভুক্ত: হোটেল, খাবার, গাইড",style: TextStyle(fontSize: 18),),
                Text("✅ নির্ধারিত সময়ে বুকিং কনফার্ম করলে সিট নিশ্চিত",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য ",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("❌ বুকিং কনফার্মের তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়",style: TextStyle(fontSize: 18),),
                Text("❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা আপনার নিজ দায়িত্বে",style: TextStyle(fontSize: 18),),
                Text("⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("ℹ️ প্রয়োজনীয় ওষুধ ও বিশেষ চাহিদা আগে থেকে জানাতে হবে",style: TextStyle(fontSize: 18),),
                SizedBox(
                  height :50,width: double.infinity,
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
                                baseAmount: 28000,
                                transactionNumber: trxNumber, tourDays: 7, tourPackageName: 'Turkey Tour Package', Name: 'Turkey', // এখানে সেই ভ্যালু পাঠানো হবে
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
        title: const Text("🇹🇷 Turkey Tour Plan"),
        backgroundColor: Colors.orange,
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
                "assets/tyrkey.jpg",
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              "🇹🇷 ইস্তানবুল / তুরস্ক ভ্রমণ পরিকল্পনা",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Intro
            const Text(
              "তুরস্ক হলো ইউরোপ ও এশিয়ার মিলনবিন্দু যেখানে আছে সমৃদ্ধ ইতিহাস, "
                  "বিজনেসিক বাজার এবং স্বপ্নের নৈসর্গিক দৃশ্য। ইস্তানবুলে আছে ব্লু মসজিদ, হাগিয়া সোফিয়া, গ্র্যান্ড বাজার—আর একেবারে ভিন্ন প্রাকৃতিক দৃশ্য পাবেন কাপাডোকিয়ায়।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Day by Day Tour Plan
            buildDayPlan("দিন ১: ইস্তানবুল আগমন", [
              "আটাতুর্ক/নতুন এয়ারপোর্টে পৌঁছানো",
              "হোটেল চেক-ইন",
              "এস্কেগি/সুলতানাহমেট এলাকায় সন্ধ্যা ঘুরা"
            ]),
            buildDayPlan("দিন ২: ইস্তানবুল সিটি ট্যুর", [
              "হাগিয়া সোফিয়া পরিদর্শন",
              "ব্লু মসজিদ (সুলতানাহমেত) দেখুন",
              "তোপকাপি প্যালেস ভ্রমণ"
            ]),
            buildDayPlan("দিন ৩: গ্রান্ড বাজার ও বোসফরাস ক্রুজ", [
              "গ্র্যান্ড বাজারে শপিং (লেডি-বাগ, কাঁচা মসলি)",
              "বোসফরাস নৌকা ক্রুজ (ইউরোপ-এশিয়া লাইনের সৌন্দর্য)",
              "রাতে স্থানীয় রেস্টুরেন্টে কাবাব ও মেজে"
            ]),
            buildDayPlan("দিন ৪: কাপাডোকিয়া যাত্রা (ফ্লাইট/বাস)", [
              "কাপাডোকিয়ায় পৌঁছে হটেল চেক-ইন",
              "বালুন ভ্রমণের জন্য রিসার্ভেশন (সম্ভব হলে ভোর বেলাতেও)",
              "ক্যাভ হাউস ভ্রমণ"
            ]),
            buildDayPlan("দিন ৫: কাপাডোকিয়া এক্সপ্লোর", [
              "গোরেমে ওপেন-এয়ার মিউজিয়াম",
              "আন্ডারগ্রাউন্ড সিটি (ডেরিঙ্কুয়ু বা কাজিকল্যে)",
              "লোকাল কফি ও হস্তশিল্প মার্কেট"
            ]),
            buildDayPlan("দিন ৬: পামুককালে বা এফেসাস (ঐচ্ছিক)", [
              "পামুককালে তাপীয় প্রাকৃতিক সোনা (হোয়াইট বাসিন্স) — বা",
              "এফেসাসে প্রাচীন ধ্বংসাবশেষ ঘুরে দেখার বিকল্প",
              "শর্ট হাইকিং ও ছবি তোলা"
            ]),
            buildDayPlan("দিন ৭: ইস্তানবুল ফিরে ও দেশে রওয়া", [
              "শেষ মুহূর্তের শপিং",
              "এয়ারপোর্ট ট্রান্সফার",
              "দেশে ফেরার প্রস্তুতি"
            ]),

            const SizedBox(height: 30),

            // Price Section
            buildPriceCard(),

            const SizedBox(height: 20),

            // Package Includes
            buildInfoCard("প্যাকেজের অন্তর্ভুক্ত", [
              "✔ 4-স্টার হোটেল (6 রাত) থাকার ব্যবস্থা",
              "✔ সকালের নাস্তা (প্রতিদিন)",
              "✔ এয়ারপোর্ট পিকআপ ও ড্রপ (ইস্তানবুল)",
              "✔ আভ্যন্তরীণ ফ্লাইট/বাস টিকিট (ইস্তানবুল-কাপাডোকিয়া/ফিরে)",
              "✔ লোকাল গাইড (ইংরেজি/উর্দু/বাংলা অনুরোধে)",
              "✔ বোসফরাস ক্রুজ টিকিট ও সাইটসিয়িং টিকিট"
            ]),

            const SizedBox(height: 20),

            // Package Excludes
            buildInfoCard("প্যাকেজে অন্তর্ভুক্ত নয়", [
              "❌ আন্তর্জাতিক বিমানভাড়া (ঢাকা ↔ ইস্তানবুল)",
              "❌ ভিসা / ই-ভিসা চার্জ (প্রয়োজনে)",
              "❌ ব্যক্তিগত খরচ, টিপস, ইনসুরেন্স",
              "❌ কিছু ঐচ্ছিক অডিশনাল অ্যাট্রাকশন (যেমন হট এয়ার বেলুন—ফি আলাদা)"
            ]),

            const SizedBox(height: 20),

            // Extras / Add-ons
            buildInfoCard("অতিরিক্ত এড-অন (চাহিদা অনুযায়ী)", [
              "🔸 হট এয়ার বেলুন (কাপাডোকিয়া) — অতিরিক্ত ফি",
              "🔸 প্রাইভেট সিটি ট্যুর",
              "🔸 লঞ্চ/ডিনার ক্রুজ (বোসফরাস)",
              "🔸 ট্রাভেল ইনসুরেন্স (প্রস্তাবযোগ্য)"
            ]),

            const SizedBox(height: 20),

            // Contact Info
            buildContactSection(),

            const SizedBox(height: 20),

            // FAQ Section
            buildFAQ(),

            const SizedBox(height: 40),

            // Booking Buttons for Budget & Premium
            Center(
              child: Column(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {alertdialogue("Budget", 28000, 200);},
                    icon: const Icon(Icons.attach_money),
                    label: const Text("💰 বাজেট ফ্রেন্ডলি বুক করুন"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {alertdialogue("Premium", 45000, 450);},
                    icon: const Icon(Icons.flight_takeoff),
                    label: const Text("✈️ প্রিমিয়াম বুক করুন"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      textStyle: const TextStyle(fontSize: 18),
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

  /// Reusable Day Plan Widget
  Widget buildDayPlan(String title, List<String> activities) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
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

  /// Price Card
  Widget buildPriceCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("💰 ট্যুর প্যাকেজ মূল্য",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text("প্রতি ব্যক্তি বাজেট ফ্রেন্ডলি: ২৮,০০০ টাকা (৭ দিন, ৬ রাত)"),
        ],
      ),
    );
  }

  /// Reusable Info Card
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
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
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

  /// Contact Section
  Widget buildContactSection() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.08),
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

  /// FAQ Section
  Widget buildFAQ() {
    return ExpansionTile(
      title: const Text("❓ প্রায় জিজ্ঞাসিত প্রশ্ন",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      children: const [
        ListTile(
          title: Text("ভিসা লাগবে কি?"),
          subtitle: Text("বাংলাদেশি নাগরিকদের জন্য তুরস্কে ই-ভিসা লাগে — আবেদন আগে থেকে করবেন।"),
        ),
        ListTile(
          title: Text("হট এয়ার বেলুন অন্তর্ভুক্ত আছে?"),
          subtitle: Text("না, হট এয়ার বেলুন একটি ঐচ্ছিক অ্যাকটিভিটি; আলাদা ফি প্রয়োজন।"),
        ),
        ListTile(
          title: Text("পেমেন্ট কিভাবে করা যাবে?"),
          subtitle: Text("বিকাশ, ব্যাংক ট্রান্সফার, নগদ বা ক্রেডিট/ডেবিট কার্ড।"),
        ),
      ],
    );
  }
}
