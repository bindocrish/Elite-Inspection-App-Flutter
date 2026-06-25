
import 'package:flutter/material.dart';


class EquipmentListScreen extends StatefulWidget {
  const EquipmentListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;

  @override
  State<EquipmentListScreen> createState() => _EquipmentListScreenState();
}

class _EquipmentListScreenState extends State<EquipmentListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("expens"),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: widget.onMenuPressed,
        ),
      ),
      body:
      Center(
        child: Container(
          height: 600,
          width: 600,
          color: Colors.brown,
          child: Text("Expems"),
        ),
      ),
    );
  }
}

class LocationListScreen extends StatefulWidget {
  const LocationListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;

  @override
  State<LocationListScreen> createState() => _LocationListScreenState();
}

class _LocationListScreenState extends State<LocationListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LocationListScreen"),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: widget.onMenuPressed,
        ),
      ),
      body:
      Center(
        child: Container(
          height: 600,
          width: 600,
          color: Colors.brown,
          child: Text("LocationListScreen"),
        ),
      ),
    );
  }
}


class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("UserListScreen"),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: widget.onMenuPressed,
        ),
      ),
      body:
      Center(
        child: Container(
          height: 600,
          width: 600,
          color: Colors.brown,
          child: Text("UserListScreen"),
        ),
      ),
    );
  }
}

