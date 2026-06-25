import 'package:elite_project_flutter/screens/common_widgets/app_constant.dart';
import 'package:flutter/material.dart';
import 'add_or_edit_leave_records_screen.dart';

class LeaveRecordsListScreen extends StatefulWidget {
  const LeaveRecordsListScreen({super.key,required this.onMenuPressed});
  final VoidCallback onMenuPressed;
  @override
  State<LeaveRecordsListScreen> createState() => _LeaveRecordsListScreenState();
}

class _LeaveRecordsListScreenState extends State<LeaveRecordsListScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBar(title: Text('Leave Records'),
            leading: IconButton(
              icon: Icon(Icons.menu),
              onPressed: widget.onMenuPressed,
            )),
        floatingActionButton: FloatingActionButton(onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(
              builder:
                  (context) => AddOrEditLeaveRecordScreen(),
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
                    Expanded(flex: 2, child: Text('Date of Joining', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Type of Leave', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Previous Leave', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Balance Leave', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('No of Days Requested', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Difference', style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(flex: 1, child: Text('Action', style: TextStyle(fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
              // The dynamic list
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: 7,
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
                        Expanded(flex: 2, child: Text('John Doe')),
                        Expanded(flex: 2, child: Text("08/16/16")),
                        Expanded(flex: 2, child: Text("Paid")),
                        Expanded(flex: 2, child: Text("5")),
                        Expanded(flex: 2, child: Text("5")),
                        Expanded(flex: 2, child: Text("2")),
                        Expanded(flex: 2, child: Text("2")),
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
                        'Total Items: ${7}',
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
