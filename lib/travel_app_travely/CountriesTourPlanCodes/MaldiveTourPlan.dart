import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class MaldivesTourPage extends StatefulWidget {
  const MaldivesTourPage({super.key});

  @override
  State<MaldivesTourPage> createState() => _MaldivesTourPageState();
}

class _MaldivesTourPageState extends State<MaldivesTourPage> {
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
                    Text("✅ প্যাকেজের অন্তর্ভুক্ত: বাজেট হোটেল, লোকাল খাবার, সাধারণ গাইড সার্ভিস",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
                    Text("✅ নির্ধারিত সময়ে বুকিং কনফার্ম করলে সিট নিশ্চিত",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
                    Text("✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
                    Text("❌ বুকিং কনফার্মের তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়",
                        style: TextStyle(fontSize: 18)),
                    Text("❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
                    Text("⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা আপনার নিজ দায়িত্বে",
                        style: TextStyle(fontSize: 18)),
                    Text("⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়",
                        style: TextStyle(fontSize: 18)),
                    SizedBox(height: 6),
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
                                    baseAmount: 15000,
                                    transactionNumber: trxNumber, tourDays: 6, tourPackageName: 'Maldives Tour Package', Name: 'Maldives', // এখানে সেই ভ্যালু পাঠানো হবে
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
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🇲🇻 Maldives  Tour Plan"),
        backgroundColor: Colors.tealAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/maldives.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "🇲🇻 মালদ্বীপ ভ্রমণ পরিকল্পনা",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "মালদ্বীপকে অনেকে শুধু বিলাসবহুল রিসোর্ট আর ওভারওয়াটার ভিলার দেশ ভেবে থাকেন, "
                  "কিন্তু আসলে মালদ্বীপে খুবই সাশ্রয়ী মূল্যে ভ্রমণ সম্ভব। এখানে অনেকগুলো লোকাল আইল্যান্ড আছে যেখানে "
                  "হোটেল, খাবার আর লোকাল গাইড খুবই বাজেট ফ্রেন্ডলি দামে পাওয়া যায়। সাদা বালির সৈকত, নীল পানির সমুদ্র, "
                  "ডলফিন দেখা, স্নরকেলিং, লোকাল মার্কেট ঘোরা—সবই কম খরচে করা যায়। এই প্যাকেজটি তাদের জন্য যারা বিলাসিতা বাদ দিয়ে "
                  "বাস্তবিক অভিজ্ঞতা, সংস্কৃতি আর প্রকৃতির সৌন্দর্য উপভোগ করতে চান।",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            buildDayPlan("দিন ১: মালে আগমন", [
              "Velana International Airport এ পৌঁছে লোকাল ফেরি ব্যবহার করে Hulhumale / Maafushi আইল্যান্ডে যাত্রা",
              "লোকাল বাজেট গেস্টহাউসে চেক-ইন",
              "সন্ধ্যায় সমুদ্রতটে রিল্যাক্সেশন ও সাশ্রয়ী সী-ফুড ডিনার"
            ]),
            buildDayPlan("দিন ২: লোকাল আইল্যান্ড এক্সপ্লোরেশন", [
              "সকালে সৈকতে হাঁটা",
              "লোকাল দোকান ও বাজার ঘোরা",
              "সাধারণ বাজেট কফিশপে লাঞ্চ",
              "সন্ধ্যায় সৈকতে সূর্যাস্ত দেখা"
            ]),
            buildDayPlan("দিন ৩: সাশ্রয়ী আইল্যান্ড হপিং", [
              "লোকাল ফেরিতে কাছের দ্বীপে যাত্রা",
              "স্যান্ড ব্যাংক ভিজিট",
              "ডলফিন দেখা (লোকাল ট্যুর অপারেটর দিয়ে কম খরচে)"
            ]),
            buildDayPlan("দিন ৪: বাজেট ওয়াটার স্পোর্টস", [
              "স্নরকেলিং / কায়াকিং (লোকাল এজেন্সির সাশ্রয়ী প্যাকেজ)",
              "সৈকতে স্থানীয় খাবারের লাঞ্চ",
              "রাতে লাইভ মিউজিক সহ বিচ রেস্টুরেন্টে ডিনার"
            ]),
            buildDayPlan("দিন ৫: ফ্রি ডে", [
              "লোকাল আইল্যান্ডের ছোট দোকান থেকে সুভেনির কেনা",
              "লোকাল মানুষের সাথে সংস্কৃতি বিনিময়",
              "বিচে ফ্রি টাইম কাটানো"
            ]),
            buildDayPlan("দিন ৬: শপিং ও প্রস্তুতি", [
              "মালে শহরে যাত্রা",
              "লোকাল মার্কেট থেকে হস্তশিল্প, শুকনো মাছ ও ফল কেনা",
              "ফাইনাল নাইট স্টে মালে তে"
            ]),
            buildDayPlan("দিন ৭: দেশে ফেরা", [
              "এয়ারপোর্টে যাত্রা",
              "ফ্লাইটে করে নিজ দেশে ফেরা"
            ]),

            const SizedBox(height: 30),

            const Text(
              "✔ ৬ রাতের বাজেট গেস্টহাউস / লোকাল হোটেলে থাকা\n"
                  "✔ সকালের নাস্তা অন্তর্ভুক্ত\n"
                  "✔ ফেরি ও লোকাল ট্রান্সপোর্ট\n"
                  "✔ লোকাল গাইড সাপোর্ট\n\n"
                  "🚌 এয়ারপোর্ট পিকআপ ও ড্রপ\n🎟 বাজেট ট্যুর এন্ট্রি ফি\n📷 ফ্রি ফটোস্পট সাজেশন",
              style: TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "💰 বাজেট প্যাকেজ খরচ:",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal),
                  ),
                  SizedBox(height: 8),
                  Text("প্রতি জন: 45,000 টাকা (এয়ারফেয়ার ছাড়া)",
                      style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey.withOpacity(0.1),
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
                        color: Colors.blueGrey),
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
                icon: const Icon(
                  Icons.flight_takeoff,
                  color: Colors.black,
                ),
                label: const Text(
                  "এখনই বাজেট বুক করুন",
                  style: TextStyle(color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.tealAccent,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildDayPlan(String title, List<String> activities) {
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.teal.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal)),
              const SizedBox(height: 6),
              ...activities.map((e) => Padding(
                padding: const EdgeInsets.only(left: 8, top: 4),
                child:
                Text("• $e", style: const TextStyle(fontSize: 15)),
              )),
            ]),
      ),
    );
  }
}
