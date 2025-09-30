import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:travely_complete_app/travel_app_travely/travely_home_APP_&Assignment.dart';
// তোমার প্রকল্পে কনফার্ম করা import রাখবে

class Travely_LogInAPP extends StatefulWidget {
  const Travely_LogInAPP({super.key});

  @override
  State<Travely_LogInAPP> createState() => _Travely_LogInAPPState();
}

class _Travely_LogInAPPState extends State<Travely_LogInAPP> {
  bool _showContainer = true;
  bool _obscurePassword = true;

  // Controllers should live in state so their values persist and can be cleared
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passWordController = TextEditingController();

  // Single form key for both fields
  final _formkey = GlobalKey<FormState>();

  // Bangladesh phone regex:
  // Accepts:
  //  - 01XXXXXXXXX  (11 digits, starts with 01 and second digit 3-9)
  //  - 8801XXXXXXXXX
  //  - +8801XXXXXXXXX
  final RegExp bdPhoneRegex = RegExp(r'^(?:\+88|88)?01[3-9]\d{8}$');

  // Strong password: min 8 chars, at least 1 upper, 1 lower, 1 digit, 1 special char
  // NOTE: Using normal string with escaped backslashes and escaped $ at end.
  final RegExp strongPasswordRegex = RegExp(
    '^(?=.*[A-Z])(?=.*[a-z])(?=.*\\\\d)(?=.*[!@#\\\\\\\$%\\\\^&\\\\*()_+\\-=\n\\\\[\\\\]{};:\'\"\\\\\\\\|,.<>/?~`]).{8,}\\\$'
        .replaceAll(
          '\n',
          '',
        ), // keep regex in one line (just to avoid very long literal line issues)
  );

  @override
  void dispose() {
    // dispose controllers when widget removed
    phoneController.dispose();
    passWordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor:
          Colors.black, // make background black as your texts expect white
      resizeToAvoidBottomInset: true, // Keyboard উঠলে body কে adjust করবে
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("HomeTap  Button processing ")),
                );
              },
              child: const Icon(Icons.flight_takeoff),
            ),
            const Text(
              " Travely",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Sign in Or",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Create New Account",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Single Form wrapping both fields
              Padding(
                padding: const EdgeInsets.all(10),
                child: Form(
                  key: _formkey,
                  child: Column(
                    children: [
                      // Phone field
                      TextFormField(
                        controller: phoneController,
                        maxLength: 14, // allow +880 prefix length too
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText:
                              "Enter Your Phone Number (e.g. 01XXXXXXXXX or +8801XXXXXXXXX)",
                          hintStyle: const TextStyle(color: Colors.white70),
                          labelText: "Phone Number",
                          labelStyle: const TextStyle(color: Colors.white),
                          prefixIcon: const Icon(
                            Icons.phone_android,
                            color: Colors.white,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              ScaffoldMessenger.of(
                                context,
                              ).hideCurrentSnackBar();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("ContactButton Open"),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.add_call,
                              color: Colors.white,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: const BorderSide(color: Colors.green),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'অনুগ্রহ করে ফোন নম্বর লিখুন';
                          }
                          final v = value.trim();
                          if (!bdPhoneRegex.hasMatch(v)) {
                            return 'বাংলাদেশের ভারুদ মোবাইল নম্বর দিন। উদাহরণ: 01XXXXXXXXX বা +8801XXXXXXXXX';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height:5),

                      // Password field
                      TextFormField(
                        controller: passWordController,
                        obscureText:
                            _obscurePassword, // <-- eye icon এর ওপর নির্ভর করে
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Enter Your login Password",
                          hintStyle: const TextStyle(color: Colors.white70),
                          labelText: "Password",
                          labelStyle: const TextStyle(color: Colors.white),
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Colors.white,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword; // toggle
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white,
                            ),
                            tooltip: _obscurePassword
                                ? 'Show password'
                                : 'Hide password',
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: const BorderSide(color: Colors.green),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'অনুগ্রহ করে পাসওয়ার্ড লিখুন';
                          }
                          if (value.length < 8) {
                            return 'পাসওয়ার্ড কমপক্ষে ৮ অক্ষরের হতে হবে';
                          }
                          // যদি strongPasswordRegex ব্যবহার করো, রাখো:
                          // if (!strongPasswordRegex.hasMatch(value)) {
                          //   return 'পাসওয়ার্ডে থাকতে হবে: বড় অক্ষর, ছোট অক্ষর, সংখ্যা ও একটি বিশেষ চিহ্ন';
                          // }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Forget Password Clicked "),
                          ),
                        );
                      },
                      child: const Text(
                        "Forget Password??",
                        style: TextStyle(fontSize: 13, color: Colors.redAccent),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("New Account Create Clicked "),
                          ),
                        );
                      },
                      child: const Text(
                        "Sign Up for New Account",
                        style: TextStyle(fontSize: 13, color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: 300,
                child: ElevatedButton(
                  onPressed: () {
                    // Validate form
                    if (_formkey.currentState!.validate()) {
                      // both validators passed
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Phone Number & Password collected"),
                        ),
                      );

                      // clear controllers
                      passWordController.clear();
                      phoneController.clear();

                      // navigate to home
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TravelAppHomePageTravely(),
                        ),
                      );
                    } else {
                      // If validation fails, show a hint SnackBar (validators will show inline errors too)
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("অনুগ্রহ করে ভুলগুলো ঠিক করুন"),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const SizedBox(
                height: 50,
                width: 300,
                child: Center(
                  child: Text(
                    "____________or____________",
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  ),
                ),
              ),

              // ... (rest of your social buttons and ad container - keep as before)
              // Social buttons (kept same)
              const SizedBox(height: 10),
              SizedBox(
                height: 50,
                width: 300,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please Wait We transfer you to Apple Account page",
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      side: const BorderSide(
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Icon(Icons.apple, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "Sign in with Apple ID",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 50,
                width: 300,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please Wait We transfer you to Facebook Account page",
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      side: const BorderSide(
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Icon(Icons.facebook, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "Sign in with Facebook ",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 50,
                width: 300,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Please Wait We transfer you to Google Account page",
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                      side: const BorderSide(
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/Google.png', height: 25),
                      const SizedBox(width: 10),
                      const Text(
                        "Sign in with Google",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
