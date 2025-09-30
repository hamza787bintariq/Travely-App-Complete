import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../Travel_loginAPP.dart';
import '../TravelyPages/InviteFriendsPage.dart';
import '../TravelyPages/MyEventPage.dart';
import '../TravelyPages/SettingPage.dart';
import '../TravelyPages/TaskPage.dart';
import '../TravelyPages/aboutPage.dart';
import '../travel_app1_search_page_travely.dart';
import '../travely_home_APP_&Assignment.dart';






class Travelyenddrawerwidget extends StatefulWidget {
  const Travelyenddrawerwidget({super.key});

  @override
  State<Travelyenddrawerwidget> createState() => _TravelyenddrawerwidgetState();
}

class _TravelyenddrawerwidgetState extends State<Travelyenddrawerwidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(

      backgroundColor: CupertinoColors.darkBackgroundGray,
      child: ListView(
        children: [
      TravelyDrawerHeader(
      profileImage: "assets/hamzaprofilepic.jpg",
        userName: "Hamza Bin Tariq",
        email: "🌐 hbintariq3@gmail.com",
        phone: "☎️ +8801327402961",
        tagLine: "🟢 Top Traveler From 🇧🇩",
        eventInfo: "🏝️ Event : 15 times",
      ),
        // এখানে অন্য Drawer item গুলো যাবে
          TravelyDrawerListTile(DrawerIcon: Icons.home, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelAppHomePageTravely()));
          }, Drawertext: "Home",),
          SizedBox(height: 5),

          TravelyDrawerListTile(DrawerIcon: Icons.search, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelApp1SearchPageTravely()));
          }, Drawertext: "Search Destination",),
          SizedBox(height: 5),
          TravelyDrawerListTile(DrawerIcon: Icons.event, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelyMyEventPage()));
          }, Drawertext: "My Event",),

          SizedBox(height: 5),
          TravelyDrawerListTile(DrawerIcon: Icons.task_alt_sharp, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelyTasksPage()));
          }, Drawertext: "Tasks",),

          SizedBox(height: 5),
          TravelyDrawerListTile(DrawerIcon: Icons.outgoing_mail, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelyInviteFriendsPage()));
          }, Drawertext:"Invite Friends",),

          SizedBox(height: 5),
          TravelyDrawerListTile(DrawerIcon: Icons.settings, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelySettingsPage()));
          }, Drawertext: "Settings",),

          SizedBox(height: 5),
          TravelyDrawerListTile(DrawerIcon: Icons.info_outlined, DrawerOnTap:() {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>TravelyAboutPage()));
          }, Drawertext: "About Us",),

          SizedBox(height: 200),
          TravelyDrawerListTile(DrawerIcon: Icons.arrow_circle_right_outlined, DrawerOnTap:() {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Travely_LogInAPP()));}, Drawertext: "Sign Out",),

        ],
      ),
    );
  }
}
class TravelyDrawerListTile extends StatelessWidget {
  IconData DrawerIcon;
  String Drawertext;
  VoidCallback DrawerOnTap;
  TravelyDrawerListTile({
    super.key,required this.DrawerIcon,required this.DrawerOnTap,required this.Drawertext
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Row(
        children: [
          Icon(DrawerIcon),
          SizedBox(width: 5),
          Text(
            Drawertext,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      onTap: DrawerOnTap,
    );
  }
}
class TravelyDrawerHeader extends StatelessWidget {
  final String profileImage;
  final String userName;
  final String email;
  final String phone;
  final String tagLine;
  final String eventInfo;

  const TravelyDrawerHeader({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.email,
    required this.phone,
    required this.tagLine,
    required this.eventInfo,
  });

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(profileImage),
                  maxRadius: 35,
                ),
                const SizedBox(width: 15), // <-- এখানে height এর জায়গায় width দিবে
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      email,
                      style: const TextStyle(fontSize: 15),
                    ),
                    Text(
                      phone,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                Text(tagLine),
                const SizedBox(height: 2),
                Text(eventInfo),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
