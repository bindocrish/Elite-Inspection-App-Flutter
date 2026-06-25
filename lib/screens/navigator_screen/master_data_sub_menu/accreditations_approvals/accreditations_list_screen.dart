import 'package:elite_project_flutter/screens/common_widgets/app_constant.dart';
import 'package:flutter/material.dart';

import 'add_or_edit_accredition_screen.dart';

class AccreditationListScreen extends StatefulWidget {
  const AccreditationListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;
  @override
  State<AccreditationListScreen> createState() => _AccreditationListScreenState();
}

class _AccreditationListScreenState extends State<AccreditationListScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(title: Text('Accreditation'),
            leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: widget.onMenuPressed,
            )),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder:
                  (context) => AddOrEditAccreditationScreen(),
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
                    Expanded(flex: 2, child: Text('Scope', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Accreditions / Approvals', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Jurisdiction', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Type / Description', style: TextStyle(fontWeight: FontWeight.bold))),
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
                        Expanded(flex: 2, child: Text('Inspection')),
                        Expanded(flex: 2, child: Text("EIAC")),
                        Expanded(flex: 2, child: Text("Dubai")),
                        Expanded(flex: 2, child: Text("Elite")),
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
