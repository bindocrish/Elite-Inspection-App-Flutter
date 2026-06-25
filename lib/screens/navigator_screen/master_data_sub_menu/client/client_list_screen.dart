import 'package:elite_project_flutter/screens/common_widgets/app_constant.dart';
import 'package:flutter/material.dart';

import 'add_or_edit_client_screen.dart';

class ClientListScreen extends StatefulWidget {
  const ClientListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;
  @override
  State<ClientListScreen> createState() => _ClientListScreenState();
}

class _ClientListScreenState extends State<ClientListScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(title: Text('Client'),
            leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: widget.onMenuPressed,
            )),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder:
                  (context) => AddOrEditClientScreen(),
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
                    Expanded(flex: 2, child: Text('Name', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Industry', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Contact', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Location', style: TextStyle(fontWeight: FontWeight.bold))),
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
                        Expanded(flex: 2, child: Text('Esther Howard')),
                        Expanded(flex: 2, child: Text("Esports")),
                        Expanded(flex: 2, child: Text("+9876543210")),
                        Expanded(flex: 2, child: Text("Dubai")),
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
