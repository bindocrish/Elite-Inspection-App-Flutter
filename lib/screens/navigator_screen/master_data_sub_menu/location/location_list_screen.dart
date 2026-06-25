import 'package:elite_project_flutter/screens/common_widgets/app_constant.dart';
import 'package:flutter/material.dart';
import 'add_or_edit_location_screen.dart';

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
        appBar:  AppBar(title: Text('Location'),
            leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: widget.onMenuPressed,
            )),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder:
                  (context) => AddOrEditLocationScreen(),
              fullscreenDialog: true,
            ),
          );
        },backgroundColor: AppColors.primary,child: Icon(Icons.add,color: Colors.white)),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              // Header row
              Container(
                color: Colors.grey.shade200,
                padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: Text('Location', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('City', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Emirates', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Country', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 1, child: Text('Action', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
              // The dynamic list
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) {

                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                    margin: EdgeInsets.only(top: 8),
                    decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8)
                    ),
                    child: Row(
                      children: [
                        Expanded(flex: 2, child: Text('Al Barsha')),
                        Expanded(flex: 2, child: Text("Dubai")),
                        Expanded(flex: 2, child: Text("Dubai")),
                        Expanded(flex: 2, child: Text("United Arab Emirates")),
                        Expanded(flex: 1, child: Container(
                            alignment: Alignment.topLeft,
                            child: Icon(Icons.remove_red_eye,color: AppColors.primary,size: 18))),

                      ],
                    ),
                  );
                },
              ),
              // Footer row (optional)
              Container(
                color: Colors.grey[200],
                padding: EdgeInsets.symmetric(vertical: 8),
                margin: EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Total Items: ${5}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }
}
