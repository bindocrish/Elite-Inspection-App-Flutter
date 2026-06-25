
import 'package:flutter/material.dart';

import '../planner/planner_screen.dart';


class MenuBarBodyWidgetScreen extends StatefulWidget {
  const MenuBarBodyWidgetScreen({super.key,required this.onMenuPressed,
    required this.title});

  final VoidCallback onMenuPressed;
  final String title;

  @override
  State<MenuBarBodyWidgetScreen> createState() => _MenuBarBodyWidgetScreenState();
}

class _MenuBarBodyWidgetScreenState extends State<MenuBarBodyWidgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: widget.onMenuPressed,
        ),
      ),
      body:
      Center(
        child: contentBasedFunction(content: widget.title),
      ),
    );
  }
  Widget contentBasedFunction({String? content}) {
    switch (content) {
      case "Master Data":
        return Container(
          height: 500,
          width: 500,
          color: Colors.white30,
          child: Center(child: Text("Home Screen")),
        );
      case "Planner":
        return CalendarPlannerScreen();
      case "Job List":
        return Container(
          height: 500,
          width: 500,
          color: Colors.orange,
        );
      case "Checklist":
        return Container(
          height: 500,
          width: 500,
          color: Colors.black,
        );
      case "Time Sheet":
        return Container(
          height: 500,
          width: 500,
          color: Colors.amberAccent,
        );
      case "Logout":
        return Container(
          height: 500,
          width: 500,
          color: Colors.blue,
        );
      default:
        return Container(
          height: 500,
          width: 500,
          color: Colors.yellow,
        );
    }
  }

}

