import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'master_data_sub_menu/accreditations_approvals/accreditations_list_screen.dart';
import 'master_data_sub_menu/category/category_list_screen.dart';
import 'master_data_sub_menu/client/client_list_screen.dart';
import 'master_data_sub_menu/customer/customer_list_screen.dart';
import 'master_data_sub_menu/leave_calender/leave_calender_list_screen.dart';
import 'master_data_sub_menu/leave_calender/leave_records_list_screen.dart';
import 'master_data_sub_menu/location/location_list_screen.dart';
import 'master_data_sub_menu/man_power/man_power_list_screen.dart';
import 'master_data_sub_menu/scope/scope_list_screen.dart';
import 'master_data_sub_menu/tools/tools_list_screen.dart';
import 'master_data_sub_menu/tools/tools_series_list_screen.dart';
import 'menu_widget_screen.dart';
import 'menu_screen.dart';
import '../common_widgets/enum_constants.dart';

class ZoomBarNavigatorScreen extends StatefulWidget {
  const ZoomBarNavigatorScreen({super.key});

  @override
  State<ZoomBarNavigatorScreen> createState() => _ZoomBarNavigatorScreenState();
}

class _ZoomBarNavigatorScreenState extends State<ZoomBarNavigatorScreen> {
  final ZoomDrawerController _drawerController = ZoomDrawerController();
  MenuItem _selectedItem = MenuItem.masterData;

  Widget _getScreen(MenuItem item) {
    switch (item) {
      case MenuItem.masterData:
        return MenuBarBodyWidgetScreen(
          title: "Master Data",
          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
      case MenuItem.masterDataCustomer:
        return CustomerListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterDataClient:
        return ClientListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterSalesOrder:
        return MenuBarBodyWidgetScreen(
          title: "Sales Order",
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterScope:
        return ScopeListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterLocation:
        return LocationListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterCategory:
        return CategoryListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterAccreditation:
        return AccreditationListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterTools:
        return ToolsListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterToolSeries:
        return ToolsSeriesListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterManPower:
        return ManPowerListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterLeaveCalender:
        return LeaveCalenderListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.masterLeaveRecords:
        return LeaveRecordsListScreen(
          onMenuPressed: () => _drawerController.toggle!(),
        );
      case MenuItem.planner:
        return MenuBarBodyWidgetScreen(
          title: "Planner",
          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
      case MenuItem.jobList:
        return MenuBarBodyWidgetScreen(
          title: "Job List",

          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
      case MenuItem.checkList:
        return MenuBarBodyWidgetScreen(
          title: "Check List",

          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
      case MenuItem.timeSheet:
        return MenuBarBodyWidgetScreen(
          title: "Time Sheet",

          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
      case MenuItem.logout:
        return MenuBarBodyWidgetScreen(
          title: "Logout",
          onMenuPressed: () {
            _drawerController.toggle!();
          },
        );
    }
  }
  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      controller: _drawerController,
      style: DrawerStyle.defaultStyle,
      menuScreen: MenuScreen(
        currentItem: _selectedItem,
        onItemSelected: (item) {
          setState(() {
            _selectedItem = item;
          });
          _drawerController.toggle!();
        },
      ),
      mainScreen: _getScreen(_selectedItem),
      borderRadius: 24.0,
      showShadow: true,
      angle: -12.0,

      slideWidth: MediaQuery.of(context).size.width * 0.60,
      openCurve: Curves.fastOutSlowIn,
      closeCurve: Curves.bounceIn,
    );
  }
}

