import 'package:flutter/material.dart';
import 'package:todo_listview_builder/constants/app_colors.dart';
import 'package:todo_listview_builder/view/setting_screen.dart';
import 'package:todo_listview_builder/view/todo_screen.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int cindex = 0;
  List screens = [TodoScreen(username: "Haris"), SettingScreen()];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appbarColor,
        title: Text(
          "Home Page",
          style: TextStyle(fontSize: 26, color: AppColors.bgColor),
        ),
      ),
      body: screens[cindex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting ,
        currentIndex: cindex,
        onTap: (value) {
          setState(() {
            cindex = value;
          });
        },
        iconSize: 45,
        selectedItemColor: AppColors.fabIconColor,
        unselectedItemColor: AppColors.completedText,
        backgroundColor: AppColors.appbarColor.withValues(alpha: 0.5),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home", backgroundColor: AppColors.appbarColor),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
            backgroundColor: AppColors.appbarColor
          ),
        ],
      ),
    );
  }
}