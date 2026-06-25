import 'package:flutter/material.dart';
import '../common_widgets/enum_constants.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key,required this.onItemSelected, required this.currentItem});
  final Function(MenuItem) onItemSelected;
  final MenuItem currentItem;
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A40D5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DrawerHeader(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset("assets/images/png/elite_logo.png"),
                  ),
                ),
              ),
              ExpansionTile(
                title: Text(
                  "Master Data",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                children: [
                  ListTile(
                    title: Text("Customer",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterDataCustomer ? Colors.black : Colors.white,
                    fontWeight: widget.currentItem == MenuItem.masterDataCustomer ? FontWeight.bold : FontWeight.normal
                    ),),
                    selected: widget.currentItem == MenuItem.masterDataCustomer,
                    onTap: () => widget.onItemSelected(MenuItem.masterDataCustomer),
                  ),
                  ListTile(
                    title: Text("Client",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterDataClient ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterDataClient ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterDataClient,
                    onTap: () => widget.onItemSelected(MenuItem.masterDataClient),
                  ),
                  ListTile(
                    title: Text("Sales Order",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterSalesOrder ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterSalesOrder ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterSalesOrder,
                    onTap: () => widget.onItemSelected(MenuItem.masterSalesOrder),
                  ),
                  ListTile(
                    title: Text("Scope",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterScope ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterScope ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterScope,
                    onTap: () => widget.onItemSelected(MenuItem.masterScope),
                  ),
                  ListTile(
                    title: Text("Location",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterLocation ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterLocation ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterLocation,
                    onTap: () => widget.onItemSelected(MenuItem.masterLocation),
                  ),
                  ListTile(
                    title: Text("Category",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterCategory ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterCategory ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterCategory,
                    onTap: () => widget.onItemSelected(MenuItem.masterCategory),
                  ),
                  ListTile(
                    title: Text("Accreditation",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterAccreditation ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterAccreditation ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterAccreditation,
                    onTap: () => widget.onItemSelected(MenuItem.masterAccreditation),
                  ),
                 ExpansionTile(  title: Text(
              "Tools",
              style: TextStyle(
              color: Colors.white,
              ),
              ),
                 children: [
                   ListTile(
                     title: Text("Tools",style: TextStyle(color:
                     widget.currentItem == MenuItem.masterTools ? Colors.black : Colors.white,
                         fontWeight: widget.currentItem == MenuItem.masterTools ? FontWeight.bold : FontWeight.normal
                     )),
                     selected: widget.currentItem == MenuItem.masterTools,
                     onTap: () => widget.onItemSelected(MenuItem.masterTools),
                   ),
                   ListTile(
                     title: Text("Tools Series",style: TextStyle(color:
                     widget.currentItem == MenuItem.masterToolSeries ? Colors.black : Colors.white,
                         fontWeight: widget.currentItem == MenuItem.masterToolSeries ? FontWeight.bold : FontWeight.normal
                     )),
                     selected: widget.currentItem == MenuItem.masterToolSeries,
                     onTap: () => widget.onItemSelected(MenuItem.masterToolSeries),
                   ),
          
                 ],),
                  ListTile(
                    title: Text("Man Power",style: TextStyle(color:
                    widget.currentItem == MenuItem.masterManPower ? Colors.black : Colors.white,
                        fontWeight: widget.currentItem == MenuItem.masterManPower ? FontWeight.bold : FontWeight.normal
                    )),
                    selected: widget.currentItem == MenuItem.masterManPower,
                    onTap: () => widget.onItemSelected(MenuItem.masterManPower),
                  ),
                  ExpansionTile(  title: Text(
                    "Leave Calender",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                    children: [
                      ListTile(
                        title: Text("Leave Calender",style: TextStyle(color:
                        widget.currentItem == MenuItem.masterLeaveCalender ? Colors.black : Colors.white,
                            fontWeight: widget.currentItem == MenuItem.masterLeaveCalender ? FontWeight.bold : FontWeight.normal
                        )),
                        selected: widget.currentItem == MenuItem.masterLeaveCalender,
                        onTap: () => widget.onItemSelected(MenuItem.masterLeaveCalender),
                      ),
                      ListTile(
                        title: Text("Leave Records",style: TextStyle(color:
                        widget.currentItem == MenuItem.masterLeaveRecords ? Colors.black : Colors.white,
                            fontWeight: widget.currentItem == MenuItem.masterLeaveRecords ? FontWeight.bold : FontWeight.normal
                        )),
                        selected: widget.currentItem == MenuItem.masterLeaveRecords,
                        onTap: () => widget.onItemSelected(MenuItem.masterLeaveRecords),
                      ),

                    ],),
                ],
              ),
          
              buildMenuItem(
                context,
                icon: Icons.settings,
                label: 'Planner',
                item: MenuItem.planner,
              ),
              buildMenuItem(
                context,
                icon: Icons.work,
                label: 'Job List',
                item: MenuItem.jobList,
              ),
              buildMenuItem(
                context,
                icon: Icons.checklist,
                label: 'Check List',
                item: MenuItem.checkList,
              ),
              buildMenuItem(
                context,
                icon: Icons.timelapse_sharp,
                label: 'Time Sheet',
                item: MenuItem.timeSheet,
              ),
              buildMenuItem(
                context,
                icon: Icons.logout,
                label: 'Logout',
                item: MenuItem.logout,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildMenuItem(
      BuildContext context, {
        required IconData icon,
        required String label,
        required MenuItem item,
      }) {
    final isSelected = widget.currentItem == item;
    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.black : Colors.white),
      title: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black : Colors.white,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () => widget.onItemSelected(item),
    );
  }
}

