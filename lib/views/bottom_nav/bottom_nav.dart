import 'dart:ui';


import 'package:eko_igi/views/bookmarks/bookmarks.dart';
import 'package:eko_igi/views/home/dashboard_screen.dart';
import 'package:eko_igi/views/home/tree/treedetails.dart';
import 'package:eko_igi/views/settings/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data_models/bottom_nav_data_model.dart';
import '../../view_model/page_view_model/page-view-model.dart';


class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<StatefulWidget> createState() {
    return _BottomNavState();
  }
}

class _BottomNavState extends State<BottomNav> {
  var hasInternetConnection = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {


      // subscribeToTopic();
    });
  }


  @override
  Widget build(BuildContext context) {
    PageViewModel pageViewModel = context.watch<PageViewModel>();

    Size size = MediaQuery.of(context).size;
    var screenHeight = size.height;
    var screenWidth = size.width;

    final List<BottomNavigationModel> bottomNav = [
      BottomNavigationModel(
        title: "Home",
        icon: Icon(Icons.home),
        screen: DashboardScreen(),
      ),

      BottomNavigationModel(
        title: "BookMarks",
        icon: Icon(Icons.bookmark),
        screen: BookmarksScreen(),
      ),
      BottomNavigationModel(
        title: "Settings",
        icon: Icon(Icons.settings),
        screen: SettingsScreen(),
      ),

    ];

    return WillPopScope(
      onWillPop: () async {
        if (pageViewModel.appIndex != 0) {
          pageViewModel.setIndex(0);
          return false;
        } else {
          return true;
        }
      },
        child: SafeArea(
          child: Scaffold(
            body: Column(
              children: [

                Expanded(

                      child: bottomNav[pageViewModel.appIndex].screen,
                    ),
              ],
            ),
            bottomNavigationBar: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32.0),
                topRight: Radius.circular(32.0),
              ),
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32.0),
                      topRight: Radius.circular(32.0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        spreadRadius: 5,
                        blurRadius: 10,
                      ),
                    ],
                    border: Border.all(
                        color: Theme.of(context).primaryColor, width: 1)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                  child: Container(
                    color: Colors.white,
                    child: BottomNavigationBar(
                      selectedLabelStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12.0,
                      ),
                      type: BottomNavigationBarType.fixed,
                      selectedItemColor: Theme.of(context).primaryColor,
                      unselectedItemColor: Colors.grey,
                      unselectedLabelStyle: TextStyle(
                        fontSize: 10.0,
                      ),
                      currentIndex: pageViewModel.appIndex,
                      onTap: (index) {
                        pageViewModel.setIndex(index);
                      },
                      showUnselectedLabels: true,
                      items: bottomNav.map((e) {
                        return BottomNavigationBarItem(
                            label: e.title,
                            icon: e.icon,);
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

    );
  }



}
