import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Bangladesh15DaysBudgetTourPage extends StatelessWidget {
  const Bangladesh15DaysBudgetTourPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "বাংলাদেশ ১৫ দিনের বাজেট ট্যুর",
          style: GoogleFonts.notoSerifBengali(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ট্যুরের পরিচিতি
            Text(
              "বাংলাদেশের প্রাকৃতিক সৌন্দর্য, ঐতিহ্য, নদী, পাহাড়, সমুদ্র, ঐতিহাসিক নিদর্শন সব একসাথে কম খরচে ঘুরে দেখা।",
              style: GoogleFonts.notoSerifBengali(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "এই প্যাকেজে ঢাকা – সিলেট – সুনামগঞ্জ – চট্টগ্রাম – কক্সবাজার – সেন্টমার্টিন – সুন্দরবন – বরিশাল – কুয়াকাটা – সোনারগাঁও সব অন্তর্ভুক্ত।",
              style: GoogleFonts.notoSerifBengali(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // দিনভিত্তিক প্ল্যান
            Text(
              "📅 দিনভিত্তিক পরিকল্পনা",
              style: GoogleFonts.notoSerifBengali(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 12),

            _dayPlan("দিন ১: ঢাকা শহর",
                "লালবাগ কেল্লা, আহসান মঞ্জিল, মুক্তিযুদ্ধ জাদুঘর, হাতিরঝিল লেক, বনানী ফুড স্ট্রিট।"),
            _dayPlan("দিন ২–৩: সিলেট",
                "শাহজালাল ও শাহপরান মাজার, চা-বাগান, লালাখাল, জাফলং, বিছানাকান্দি, জাদুকাটা নদী।"),
            _dayPlan("দিন ৪–৫: সুনামগঞ্জ",
                "টাঙ্গুয়ার হাওর নৌকা ভ্রমণ (ডে + নাইট স্টে), বারিক টিলা, লোকাল গ্রাম অভিজ্ঞতা।"),
            _dayPlan("দিন ৬–৭: চট্টগ্রাম ও রাঙ্গামাটি",
                "পতেঙ্গা বিচ, ফয়’স লেক, বাটালি হিল, কাপ্তাই লেক বোট ট্রিপ, ঝুলন্ত ব্রিজ।"),
            _dayPlan("দিন ৮–৯: কক্সবাজার ও সেন্টমার্টিন",
                "ইনানি বিচ, হিমছড়ি, কোরাল আইল্যান্ড, সীফুড BBQ, ব্লু ওয়াটার অভিজ্ঞতা।"),
            _dayPlan("দিন ১০–১১: সুন্দরবন",
                "হারবারিয়া, কটকা, কচিখালি অভয়ারণ্য, হরিণ, কুমির ও পাখি দেখা।"),
            _dayPlan("দিন ১২: বরিশাল", "দুর্গাসাগর, গুড়াদিয়া মসজিদ, নদীর ধারে হাঁটা।"),
            _dayPlan("দিন ১৩: কুয়াকাটা",
                "সানরাইজ ও সানসেট, রাঙাবালি দ্বীপ, সমুদ্র সৈকতে অবস্থান।"),
            _dayPlan("দিন ১৪: সোনারগাঁও",
                "পানাম নগরী, লোকশিল্প জাদুঘর, কাঁচাবাজার ও হস্তশিল্প কেনাকাটা।"),
            _dayPlan("দিন ১৫: ঢাকা (শপিং + বিদায়)",
                "নিউমার্কেট, বসুন্ধরা সিটি, গাউছিয়া শপিং, ট্যুর সমাপ্তি।"),

            const SizedBox(height: 20),

            // খরচ
            Text(
              "💰 প্যাকেজ মূল্য",
              style: GoogleFonts.notoSerifBengali(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("• প্রাপ্তবয়স্ক: ৳২২,০০০ (পুরো ১৫ দিন)",
                style: GoogleFonts.notoSerifBengali(fontSize: 16)),
            Text("• শিশু (৫–১০ বছর): ৳১২,০০০",
                style: GoogleFonts.notoSerifBengali(fontSize: 16)),

            const SizedBox(height: 20),

            // অন্তর্ভুক্ত সুবিধা
            Text(
              "✅ অন্তর্ভুক্ত সুবিধা",
              style: GoogleFonts.notoSerifBengali(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 8),
            _bullet("নন-এসি বাস/ট্রেন ভাড়া"),
            _bullet("বাজেট হোটেল/গেস্টহাউস স্টে"),
            _bullet("প্রতিদিন সকালের নাস্তা + সহজ লাঞ্চ/ডিনার"),
            _bullet("লোকাল ট্রান্সপোর্ট (রিকশা, সিএনজি, লোকাল বাস)"),
            _bullet("ট্যুর গাইড ও বেসিক ট্রাভেল ইন্স্যুরেন্স"),

            const SizedBox(height: 20),

            // অন্তর্ভুক্ত নয়
            Text(
              "❌ অন্তর্ভুক্ত নয়",
              style: GoogleFonts.notoSerifBengali(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
            ),
            const SizedBox(height: 8),
            _bullet("বিমানের টিকিট"),
            _bullet("ব্যক্তিগত খরচ (শপিং, অতিরিক্ত খাবার)"),
            _bullet("লাক্সারি রিসোর্ট/হোটেল"),
            _bullet("ক্যামেরা/ড্রোন চার্জ"),

            const SizedBox(height: 20),

            // কেন এই ট্যুর সেরা
            Text(
              "🛎 কেন এই ট্যুর সেরা?",
              style: GoogleFonts.notoSerifBengali(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
            ),
            const SizedBox(height: 8),
            _bullet("দেশের প্রায় সব দর্শনীয় জায়গা কভার করা হয়েছে"),
            _bullet("বাজেট পরিবহন ও হোটেল ব্যবহার"),
            _bullet("গ্রুপ ট্যুর হওয়ায় খরচ ভাগ হয়ে যায়"),
            _bullet("পরিবার ও ছাত্রছাত্রী সবার জন্য উপযোগী"),
          ],
        ),
      ),
    );
  }

  // Helper Widget: দিনভিত্তিক প্ল্যান
  Widget _dayPlan(String title, String details) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.notoSerifBengali(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal)),
          Text(details,
              style: GoogleFonts.notoSerifBengali(fontSize: 16)),
        ],
      ),
    );
  }

  // Helper Widget: বুলেট পয়েন্ট
  Widget _bullet(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("• ",
            style: TextStyle(fontSize: 18, height: 1.4, color: Colors.black87)),
        Expanded(
          child: Text(text,
              style: GoogleFonts.notoSerifBengali(fontSize: 16, height: 1.4)),
        ),
      ],
    );
  }
}
