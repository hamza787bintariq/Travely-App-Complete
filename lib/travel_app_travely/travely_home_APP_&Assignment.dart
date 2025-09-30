import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travely_complete_app/travel_app_travely/travel_app1_search_page_travely.dart';
import 'CountriesTourPlanCodes/BangladeshTourPage.dart';
import 'CountriesTourPlanCodes/ChinaTourPage.dart';
import 'CountriesTourPlanCodes/JapanTourPage.dart';
import 'CountriesTourPlanCodes/MalayeshiaTourPlan.dart';
import 'CountriesTourPlanCodes/MaldiveTourPlan.dart';
import 'CountriesTourPlanCodes/Nepal Tour Plan.dart';
import 'CountriesTourPlanCodes/PakisthanTourPlan.dart';
import 'CountriesTourPlanCodes/TurkeyTourPlan.dart';
import 'Travel_loginAPP.dart';
import 'TravelyWidgets/TravelyEndDrawerWidget.dart';

class TravelAppHomePageTravely extends StatefulWidget {
  const TravelAppHomePageTravely({super.key});

  @override
  State<TravelAppHomePageTravely> createState() =>
      _TravelAppHomePageTravelyState();
}

class _TravelAppHomePageTravelyState extends State<TravelAppHomePageTravely> {
  @override
  Widget build(BuildContext context) {
    TextEditingController searchcontroller = TextEditingController();
    final _formkey = GlobalKey<FormState>();
    return Scaffold( // Keyboard উঠলে body কে adjust করবে
      endDrawer: Travelyenddrawerwidget(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image(
                  image: AssetImage("assets/Exploring The World.jpg"),
                  height: 265,
                  width: double.infinity,
                ),

                Column(
                  children: [
                    SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            SizedBox(width: 5),
                            GestureDetector(
                              onTap: () {
                                ScaffoldMessenger.of(
                                  context,
                                ).hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Going to Home Button is Processing",
                                    ),
                                  ),
                                );
                              },
                              child: Icon(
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
                                fontWeight:
                                    FontWeight.bold, // 👉 এখানে টেক্সট bold হবে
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
                                  color: CupertinoColors.darkBackgroundGray
                                      .withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundImage: AssetImage(
                                        'assets/hamzaprofilepic.jpg',
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 5,
                                      right: 5,
                                      child: Container(height: 10, width: 10),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    SizedBox(height: 85),
                    Column(
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "  Explore The World   ",
                                style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(
                                width: double.infinity,
                                height: 60,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 6,
                                    left: 3,
                                    right: 3,
                                    bottom: 0,
                                  ),
                                  child: Form(
                                    key: _formkey,
                                    child: TextFormField(
                                      controller: searchcontroller,
                                      decoration: InputDecoration(
                                        hintText:
                                            "Search for favorite destination.....",
                                        hintStyle: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ), //txtStyle

                                        suffixIcon: IconButton(
                                          onPressed: () {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).hideCurrentSnackBar();
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text("Going To Search Page"),
                                              ),

                                            );
                                            Navigator.push(context,MaterialPageRoute(builder: (context)=>TravelApp1SearchPageTravely()));
                                          }, //onPressed
                                          icon: Icon(
                                            Icons.search,
                                            color: Colors.white,
                                          ),
                                        ), //IconButton
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          borderSide: BorderSide(
                                            width: 1,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ), //InputDecoration
                                    ), //TextformField,
                                  ),
                                ),
                              ), //padding of Search field
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 0),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 35,
                  width: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                    color: Colors.white10,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "  Top Destinations",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 320,
                  width: double.infinity,
                  color: Colors.transparent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 5),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 13),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PakistanTourPage(),
                                    ),
                                  );
                                },
                                child: Container(
                                  color: Colors.transparent,
                                  height: 150,
                                  width: 185,
                                  child: Padding(
                                    padding: EdgeInsets.all(.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              "assets/TopDestiPakistan.jpg",
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          Positioned(
                                            top: 4,
                                            bottom: 110,
                                            left: 77,
                                            right: 5,
                                            child: Container(
                                              height: 85,
                                              width: 25,
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "Pakistan",
                                                    style: TextStyle(
                                                      color: CupertinoColors
                                                          .systemGroupedBackground,
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ), //Pakistan
                              SizedBox(width: 15),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TurkeyTourPage(),
                                    ),
                                  );
                                },
                                child: Container(
                                  color: Colors.transparent,
                                  height: 150,
                                  width: 185,
                                  child: Padding(
                                    padding: EdgeInsets.all(.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              "assets/TopDestiTurkey.jpg",
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          Positioned(
                                            top: 4,
                                            bottom: 110,
                                            left: 99,
                                            right: 5,
                                            child: Container(
                                              height: 85,
                                              width: 25,
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "Turkey",
                                                    style: TextStyle(
                                                      color: CupertinoColors
                                                          .systemGroupedBackground,
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ), //Turkey
                            ],
                          ),

                          SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(width: 13),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ChinaTourPage(),
                                    ),
                                  );
                                },
                                child: Container(
                                  color: Colors.transparent,
                                  height: 150,
                                  width: 185,
                                  child: Padding(
                                    padding: EdgeInsets.all(.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              "assets/TopDestiChina.jpg",
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          Positioned(
                                            top: 4,
                                            bottom: 110,
                                            left: 105,
                                            right: 5,
                                            child: Container(
                                              height: 85,
                                              width: 25,
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "China",
                                                    style: TextStyle(
                                                      color: CupertinoColors
                                                          .systemGroupedBackground,
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ), //China
                              SizedBox(width: 15),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MaldivesTourPage(),
                                    ),
                                  );
                                },
                                child: Container(
                                  color: Colors.transparent,
                                  height: 150,
                                  width: 185,
                                  child: Padding(
                                    padding: EdgeInsets.all(.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Stack(
                                        children: [
                                          Positioned.fill(
                                            child: Image.asset(
                                              "assets/TopDestiMaldives.jpg",
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          Positioned(
                                            top: 4,
                                            bottom: 110,
                                            left: 77,
                                            right: 5,
                                            child: Container(
                                              height: 85,
                                              width: 25,
                                              decoration: BoxDecoration(
                                                color: Colors.black54,
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "Maldives",
                                                    style: TextStyle(
                                                      color: CupertinoColors
                                                          .systemGroupedBackground,
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 5),
                Container(
                  height: 38,
                  width: 230,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white.withOpacity(0.1),
                  ),

                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      " Trending Packages ",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),//Bangladesh Rivers
                // China Mystics
                // Turkey Dreams
                // Japan Zen
                // Malaysia Tropics
                // Maldives Waves
                // Nepal Heights
                // Pakistan Heritage
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto: "assets/trending_package_nepal.jpg",
                  travelTourName: " Nepal Nature Trek",
                  travelTourfansyName:  " Trek & Tranquility",
                  dayCount: 7,
                  SideContainerColor: Colors.blueAccent.withOpacity(0.2),
                  priceInDollar: "349",
                  travelTourNameColor: Colors.blueAccent,
                  travelTourfansyNameColor: Colors.blueAccent.shade100, BookButtonOntap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>NepalTourPage())); },
                ), //Nepal
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                      "assets/TrendingPackage (2)Japan.jpg",
                  travelTourName: " Japan Sakura Escape",
                  travelTourfansyName: "  Tradition & Tech",
                  dayCount: 5,
                  SideContainerColor: Colors.pink.shade900.withOpacity(0.5),
                  priceInDollar: "749",
                  travelTourNameColor: Colors.pinkAccent,
                  travelTourfansyNameColor: Colors.pinkAccent.shade100,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>JapanTourPage())); },
                ),//Japan
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage (5)China.jpg",
                  travelTourName: " China Great Discovery",
                  travelTourfansyName: "  Dynasty & Dragon",
                  dayCount: 7,
                  SideContainerColor: Colors.green.shade900.withOpacity(0.5),
                  priceInDollar: "449",
                  travelTourNameColor: Colors.green,
                  travelTourfansyNameColor: Colors.green.shade100,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ChinaTourPage())); },
                ),//China
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage (3)Malaysia.jpg",
                  travelTourName: " Malaysia Tropical Vibes",
                  travelTourfansyName: "  Adventure & Chill",
                  dayCount: 5,
                  SideContainerColor: Colors.green.shade900.withOpacity(0.2),
                  priceInDollar: "449",
                  travelTourNameColor: Colors.green.shade200.withOpacity(0.8),
                  travelTourfansyNameColor: Colors.green.shade100.withOpacity(0.8),BookButtonOntap: ()
                {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>MalaysiaTourPage()));},
                ),//Malaysia
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage Maldives.jpg",
                  travelTourName: " Maldives Blue Paradise",
                  travelTourfansyName: " Beach & Bliss",
                  dayCount: 6,
                  SideContainerColor: Colors.blue.shade900.withOpacity(0.5),
                  priceInDollar: "949",
                  travelTourNameColor: Colors.lightBlueAccent,
                  travelTourfansyNameColor: Colors.cyanAccent.shade100,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>MaldivesTourPage())); },
                ),//Maldives
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage (5)Pakistan.jpg",
                  travelTourName: " Pakistan Heritage Trails",
                  travelTourfansyName: "  Culture & Adventure",
                  dayCount: 7,
                  SideContainerColor: Colors.blueGrey.shade900.withOpacity(0.5),
                  priceInDollar: "399",
                  travelTourNameColor: Colors.grey,
                  travelTourfansyNameColor: Colors.white70,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PakistanTourPage())); },
                ),//Pakistan
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage (5)Turkey.jpg",
                  travelTourName: " Turkey Dream Journey",
                  travelTourfansyName: "  History & Fantasy",
                  dayCount: 7,
                  SideContainerColor: Colors.brown.shade900.withOpacity(0.5),
                  priceInDollar: "449",
                  travelTourNameColor: Colors.orangeAccent.shade100,
                  travelTourfansyNameColor: Colors.amber.shade100,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>TurkeyTourPage())); },
                ),//Turkey
                SizedBox(height: 10),
                TrendingPackageWidget(
                  travelTrendingAssetPhoto:
                  "assets/TrendingPackage (5)Bangladesh.jpg",
                  travelTourName: " Bangladesh River Tour",
                  travelTourfansyName: "  Nature & Culture",
                  dayCount: 4,
                  SideContainerColor: Colors.yellow.withOpacity(0.04),
                  priceInDollar: "199",
                  travelTourNameColor: Colors.red.shade500,
                  travelTourfansyNameColor: Colors.redAccent,BookButtonOntap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>BangladeshTourPage())); },
                ),//Bangladesh
              ],
            ),
          ],
        ),
      ),

      //Safe
    ); //
    //Column//scflld
  }
}

class TrendingPackageWidget extends StatelessWidget {
  String travelTrendingAssetPhoto;

  String travelTourName;
  Color travelTourNameColor;
  String travelTourfansyName;
  Color travelTourfansyNameColor;
  int dayCount;
  String priceInDollar;
  Color SideContainerColor;
  VoidCallback BookButtonOntap;

  TrendingPackageWidget({
    required this.travelTrendingAssetPhoto,
    required this.travelTourName,
    required this.travelTourNameColor,
    required this.travelTourfansyName,
    required this.travelTourfansyNameColor,
    required this.dayCount,
    required this.SideContainerColor,
    required this.priceInDollar,
    required this.BookButtonOntap,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          borderOnForeground: true,
          shadowColor: Colors.blue,
          color: Colors.white38,
          child: SizedBox(
            height: 150,
            width: 380,
            child: Stack(
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(18),
                        child: Positioned.fill(
                          child: Image(
                            image: AssetImage("$travelTrendingAssetPhoto"),
                            height: 190,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 175,
                  child: Container(
                    height: 150,
                    width: 213,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(20),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 175,
                  child: Container(
                    height: 150,
                    width: 210,
                    decoration: BoxDecoration(
                      color: SideContainerColor,
                      borderRadius: BorderRadius.horizontal(
                        right: Radius.circular(15),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        Row(
                          children: [
                            SizedBox(width: 5),
                            Text(
                              "$travelTourName",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                                color: travelTourNameColor,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          children: [
                            SizedBox(width: 4),
                            Text(
                              "$travelTourfansyName",
                              style: TextStyle(
                                fontSize: 15,
                                color: travelTourfansyNameColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            SizedBox(width: 8),
                            Text(
                              "🕖 $dayCount day",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 3),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 275,
                  top: 105,
                  child: SizedBox(
                    height: 40,
                    width: 120,
                    child: ElevatedButton(
                      onPressed:BookButtonOntap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text("Book Now"),
                    ),
                  ),
                ), //Book Now
                Positioned(
                  bottom: 118,
                  child: Row(
                    children: [
                      SizedBox(width: 7),
                      Container(
                        height: 23,
                        width: 63,
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 4),
                            Icon(Icons.attach_money_sharp, size: 19),
                            Text(
                              "$priceInDollar",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 25),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class TravelyDrawerListTile extends StatelessWidget {
  const TravelyDrawerListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Row(
        children: [
          Icon(Icons.home),
          SizedBox(width: 5),
          Text(
            "Home",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      onTap: () {
        Navigator.of(context).pop();
      },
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
                return ChinaTourPage();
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
