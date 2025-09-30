import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'CountriesTourPlanCodes/BangladeshTourPage.dart';
import 'CountriesTourPlanCodes/ChinaTourPage.dart';
import 'CountriesTourPlanCodes/Hamza.dart';
import 'CountriesTourPlanCodes/JapanTourPage.dart';
import 'CountriesTourPlanCodes/MalayeshiaTourPlan.dart';
import 'CountriesTourPlanCodes/MaldiveTourPlan.dart';
import 'CountriesTourPlanCodes/Nepal Tour Plan.dart';
import 'CountriesTourPlanCodes/PakisthanTourPlan.dart';
import 'CountriesTourPlanCodes/TurkeyTourPlan.dart';
import 'Travel_loginAPP.dart';
import 'TravelyWidgets/TravelyEndDrawerWidget.dart';

class TravelApp1SearchPageTravely extends StatefulWidget {
  const TravelApp1SearchPageTravely({super.key});

  @override
  State<TravelApp1SearchPageTravely> createState() =>
      _TravelApp1SearchPageTravelyState();
}

class _TravelApp1SearchPageTravelyState
    extends State<TravelApp1SearchPageTravely> {
  @override
  Widget build(BuildContext context) {
    TextEditingController searchcontroller = TextEditingController();

    final formkey = GlobalKey<FormState>();
    return Scaffold(

      resizeToAvoidBottomInset: true, // Keyboard উঠলে body কে adjust করবে
      appBar: AppBar(
        backgroundColor: Colors.black,  automaticallyImplyLeading: false, // বাম পাশের ☰ মুছে যাবে
        actions: const <Widget>[], // 👉 খালি রাখলে ডানপাশের ⋮ আর আসবে না
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Going to Home Button is Processing"),
                      ),
                    );
                  },
                  child: /* Image(
                image: AssetImage(
                  'assets/Screenshot_2025-09-10_130557-removebg-preview.png',
                ),
                height: 50,
                width: 50,
              ),*/ Icon(
                    Icons.airplanemode_on_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                Text(
                  " Travaly",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold, // 👉 এখানে টেক্সট bold হবে
                  ),
                ),

              ],
            ),
            Builder(
              builder: (context) {
                return GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openEndDrawer();
                  },
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: CupertinoColors.darkBackgroundGray,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: AssetImage('assets/hamzaprofilepic.jpg'),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Container(
                            height: 10,
                            width: 10,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

          ],
        ),

      ),
      endDrawer: Travelyenddrawerwidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    "   Find Your Dream Location",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ), //"Search Anything",
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "    in Your budget",
                    style: TextStyle(fontSize: 15, color: Colors.blueAccent),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Padding(
                // padding:const EdgeInsets.symmetric(vertical: 45,horizontal: 45)),
                //padding:const EdgeInsets.only(left: 10,right: 10,top: 7,bottom: 13)),,
                padding: const EdgeInsets.all(10),
                child: Form(
                  key: formkey,
                  child: TextFormField(
                    controller: searchcontroller,
                    decoration: InputDecoration(
                      hintText: "Search for destination.....",
                      //txtStyle
                      prefixIcon: Icon(Icons.search),
                      suffixIcon: IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("QR Code Open")),
                          );
                        }, //onPressed
                        icon: Icon(Icons.qr_code_scanner),
                      ), //IconButton
                    ), //InputDecoration
                  ), //TextformField,
                ),
              ), //padding of Search field
Row(
  children: [
    SizedBox(width: 10,),
    // 🌎 Categories
    Align(
      alignment: Alignment.centerLeft,
      child: const Text(
        "Categories",
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  ],
),

              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategory(name:"Beach", icon:Icons.beach_access_rounded, color:Colors.blue,  ),
                    _buildCategory(name:"Mountains",  icon:Icons.terrain, color:Colors.green,),
                    _buildCategory( name:"City",icon: Icons.location_city ,color:Colors.orange,  ),
                    _buildCategory(
                      name:"Historical",
                      icon:Icons.account_balance, color:Colors.brown,
                    ),
                    _buildCategory( name: "Adventure", icon:Icons.hiking_outlined, color:Colors.red,),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.tour),
                    Text(
                      "Popular Destinations                     For Weakend",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.touch_app_rounded),
                  ],
                ),
              ), //"Populer Destinations",
              SizedBox(height: 10),
              // SizedBox(
              //   height: 100,
              //   width: 200,
              //   child:  Row(
              //       children: [
              //         CityWidget(
              //           imagepath: "assets/Bangaladesh (3).jpg",
              //           title: "Bangladesh",
              //           ratting: "9.2",
              //         ),
              //         CityWidget(
              //           imagepath: "assets/china.jpg",
              //           title: "China",
              //           ratting: '9.8',
              //         ),
              //         CityWidget(
              //           imagepath: "assets/tyrkey.jpg",
              //           title: "Terkey",
              //           ratting: '10.7',),
              //         CityWidget(
              //           imagepath: "assets/japan.jpg",
              //           title: "Japan",
              //           ratting: '10.5',),
              //         CityWidget(
              //           imagepath: "assets/malayeshia.jpg",
              //           title: "Malayeshia",
              //           ratting: '6.7',),
              //         CityWidget(
              //           imagepath: "assets/nepal.jpg",
              //           title: 'Nepal',
              //           ratting: '8.9',),
              //         CityWidget(
              //           imagepath: "assets/pakisthan.jpg",
              //           title: "Pakistan",
              //           ratting: '9.4',),
              //       ],
              //     ),
              //
              // ),
              /* SizedBox(
                height: 200,
                width: double.infinity,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12), // ডান-বাম 12px ফাঁকা
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            10,
                          ), // চাইলে কর্নার রাউন্ড করবেন
                          child: Stack(
                            children: [
                              Image.asset(
                                'assets/Bangaladesh (3).jpg', //ekhane widget.imagepath diteobe
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                             ),
                              Positioned(
                                top: 155,
                                left: 40,
                                child: Text(
                                  "Bangladesh",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 5,
                                left: 5,
                                child: Container(
                                  height: 35,

                                  child: ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).hideCurrentSnackBar();
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Bangladesh Reted And Liked",
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white.withOpacity(
                                        0.5,
                                      ),
                                    ),
                                    child: Text(
                                      " 5.5",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 15,
                                child: Text(
                                  "⭐",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),*/
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    CityWidgetForTravely(
                      imagepath: "assets/Bangaladesh (3).jpg",
                      title: "Bangladesh",
                      ratting: "9.2",
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/china.jpg",
                      title: "China",
                      ratting: '9.8',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/tyrkey.jpg",
                      title: "Turkey",
                      ratting: '10.7',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/japan.jpg",
                      title: "Japan",
                      ratting: '10.5',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/malayeshia.jpg",
                      title: "Malaysia",
                      ratting: '6.7',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/nepal.jpg",
                      title: 'Nepal',
                      ratting: '8.9',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/pakisthan.jpg",
                      title: "Pakistan",
                      ratting: '9.4',
                    ),
                    CityWidgetForTravely(
                      imagepath: "assets/maldives.jpg",
                      title: "Maldives",
                      ratting: "9.9",
                    ),
                  ],
                ),
              ),//Top destination photos
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(items:[
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home" ),
        BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search" ),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile" ),
      ] ,),

      //Safe
    ); //
    //Column//scflld
  }
}

class _buildCategory extends StatelessWidget {
  Color color ;
  String name ;
  IconData icon ;
   _buildCategory({
    super.key,required this.icon,required this.color,required this.name
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35, color: color),
          const SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}






class CityWidgetForTravely extends StatefulWidget {
  final String imagepath, title, ratting;
  const CityWidgetForTravely({
    super.key,
    required this.imagepath,
    required this.title,
    required this.ratting,
  });

  @override
  State<CityWidgetForTravely> createState() => _CityWidgetForTravelyState();
}

class _CityWidgetForTravelyState extends State<CityWidgetForTravely> {
  var CountryPageList = [
    {"Pakistan": PakistanTourPage()},
    {BangladeshTourPage()},
    {ChinaTourPage()},
    {TurkeyTourPage()},
    {JapanTourPage()},
    {MalaysiaTourPage()},
    {MaldivesTourPage()},
  ];
  late var Hamza = (widget.title);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              if (widget.title == "Bangladesh") {
                return BangladeshTourPage();
              } else if (widget.title == "China") {
                return Bangladesh15DaysBudgetTourPage();
              } else if (widget.title == "Turkey") {
                return TurkeyTourPage();
              } else if (widget.title == "Japan") {
                return JapanTourPage();
              } else if (widget.title == "Malaysia") {
                return MalaysiaTourPage();
              } else if (widget.title == "Maldives") {
                return MaldivesTourPage();
              } else if (widget.title == "Nepal") {
                return NepalTourPage();
              } else {
                return PakistanTourPage();
              }
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(12), // ডান-বাম 12px ফাঁকা
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10), // চাইলে কর্নার রাউন্ড করবেন
          child: Stack(
            children: [
              Image.asset(
                widget.imagepath, //ekhane widget.imagepath diteobe
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 155,
                left: 40,
                child: Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                top: 5,
                left: 5,
                child: SizedBox(
                  height: 35,

                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("You Ratted ${widget.title} ")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.5),
                    ),
                    child: Text(
                      " ${widget.ratting}",
                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 15,
                child: Text("⭐", style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
