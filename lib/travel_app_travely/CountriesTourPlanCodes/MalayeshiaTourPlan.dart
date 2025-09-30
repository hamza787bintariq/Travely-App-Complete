import 'dart:math';

import 'package:flutter/material.dart';

import '../tavelyFormPage.dart';

class MalaysiaTourPage extends StatefulWidget {
  const MalaysiaTourPage({super.key});

  @override
  State<MalaysiaTourPage> createState() => _MalaysiaTourPageState();
}

class _MalaysiaTourPageState extends State<MalaysiaTourPage> {
  String generateTransactionNumber() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rand = Random();
    return List.generate(
      7,
          (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }
  alertdialogue(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("⚠️ “বুক করার আগে সতর্কতা”"),
        content:  SizedBox(
          height: 320,width:500,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text("✅ প্যাকেজে অন্তর্ভুক্ত: বাজেট হোটেল, সকালের নাস্তা, লোকাল ট্রান্সপোর্ট, গাইড",style: TextStyle(fontSize: 18),),
                Text("✅ নির্ধারিত সময়ে বুকিং করলে সিট নিশ্চিত",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("✅ বুকিং কনফার্মের তিন কার্যদিবসের মধ্যে টাকা ফেরতযোগ্য",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("❌ বুকিং কনফার্মের তিন কার্যদিবসের পর টাকা ফেরতযোগ্য নয়",style: TextStyle(fontSize: 18),),
                Text("❌ ভিসা ও পাসপোর্টের বৈধতা যাত্রীর নিজ দায়িত্বে",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("⚠️ ব্যক্তিগত জিনিসের নিরাপত্তা আপনার নিজ দায়িত্বে",style: TextStyle(fontSize: 18),),
                Text("⚠️ প্রাকৃতিক দুর্যোগ বা সরকারি কারণে ট্যুর বাতিল হলে কোম্পানি দায়ী নয়",style: TextStyle(fontSize: 18),),
                SizedBox(height: 8),
                Text("ℹ️ ওষুধ ও বিশেষ প্রয়োজন আগে থেকে জানাতে হবে",style: TextStyle(fontSize: 18),),
                SizedBox(
                  height :40,width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextButton(
                        child: const Text("❌ Not today "),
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
                                transactionNumber: trxNumber, tourDays: 5, tourPackageName: 'Malaysia Tour Package', Name: 'Malaysia', // এখানে সেই ভ্যালু পাঠানো হবে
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
        title: const Text("🇲🇾 Malaysia Tour Plan"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/malayeshia.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "🇲🇾 মালয়েশিয়া ট্যুর প্ল্যান",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            const Text(
              "মালয়েশিয়া ভ্রমণের স্বপ্ন এখন আরও সাশ্রয়ী ও সহজ! এই বাজেট প্যাকেজে আপনি খুব কম খরচে মালয়েশিয়ার সবচেয়ে জনপ্রিয় ও সুন্দর স্থানগুলো ঘুরে দেখতে পারবেন। "
                  "এখানে আধুনিক শহর, ঐতিহাসিক স্থান, প্রাকৃতিক সৌন্দর্য, দ্বীপ, সমুদ্র সৈকত ও অসাধারণ খাবারের সমন্বয় পাবেন। কম খরচ হলেও অভিজ্ঞতা হবে একেবারেই পূর্ণ। ",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            buildDayPlan("দিন ১: কুয়ালালামপুর আগমন ও লোকাল ঘুরাঘুরি", [
              "KLIA এয়ারপোর্টে পৌঁছানো ও বাজেট হোটেলে চেক-ইন",
              "বিকেলে স্থানীয় মার্কেট ভিজিট",
              "সন্ধ্যায় রাস্তার পাশে স্ট্রিট ফুড টেস্ট"
            ]),

            buildDayPlan("দিন ২: কুয়ালালামপুর বাজেট সিটি ট্যুর", [
              "পেট্রোনাস টুইন টাওয়ার (বাইরে থেকে দেখা)",
              "বুকিত বিনতাং হাঁটাহাঁটি ও শপিং",
              "চায়না টাউন ভ্রমণ ও লোকাল খাবার"
            ]),

            buildDayPlan("দিন ৩: বাটু কেভস ও আশেপাশের এলাকা", [
              "লোকাল ট্রেনে বাটু কেভস যাত্রা",
              "মন্দির ও পাহাড়ি গুহা ঘুরে দেখা",
              "লোকাল রেস্টুরেন্টে লাঞ্চ"
            ]),

            buildDayPlan("দিন ৪: মেলাকা ঐতিহাসিক শহর", [
              "বাসে করে মেলাকা যাত্রা",
              "ডাচ স্কয়ার ও সেন্ট পল চার্চ",
              "মেলাকা নদী ক্রুজ ও স্ট্রিট ফুড"
            ]),

            buildDayPlan("দিন ৫: শেষ দিন ও শপিং", [
              "লোকাল মার্কেট থেকে উপহার কেনাকাটা",
              "প্যাভিলিয়ন মল ভ্রমণ (শুধু ঘুরাঘুরি)",
              "ফ্লাইটের প্রস্তুতি ও দেশে ফেরা"
            ]),

            const SizedBox(height: 30),

            const Text(
              "✔ ৪ রাতের বাজেট হোটেল থাকা\n✔ সকালের নাস্তা\n✔ লোকাল বাস/ট্রেন টিকিট\n✔ লোকাল গাইড\n\n"
                  "🚌 এয়ারপোর্ট পিকআপ (শেয়ার্ড)\n🎟 জনপ্রিয় স্পট এন্ট্রি টিকেট (যেখানে প্রয়োজন)\n📷 ফটোস্পট সাজেশন",
              style: TextStyle(fontSize: 15),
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
                    "💰 বাজেট প্যাকেজ খরচ:",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent),
                  ),
                  SizedBox(height: 8),
                  Text("প্রতি জন: 45,000 টাকা (এয়ারফেয়ার ছাড়া)", style: TextStyle(fontSize: 15)),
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
                  Text("ট্রাভেল এজেন্সি: Budget Holiday BD"),
                  Text("হটলাইন: +880 1712-987654"),
                  Text("ইমেইল: budget@holiday.com"),
                  Text("ওয়েবসাইট: www.budgetholiday.com"),
                ],
              ),
            ),

            Center(
              child: ElevatedButton.icon(
                onPressed: () {alertdialogue();},
                icon: const Icon(Icons.flight_takeoff,color: Colors.black,),
                label: const Text("এখনই বুক করুন",style: TextStyle(color: Colors.black),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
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
    return SizedBox(
      width: double.infinity,child: Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orangeAccent),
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
    ),
    );
  }
}
