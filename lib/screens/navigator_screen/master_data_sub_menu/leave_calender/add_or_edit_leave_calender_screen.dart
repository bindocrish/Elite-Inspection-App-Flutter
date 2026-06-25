

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditLeaveCalenderScreen extends StatefulWidget {
  const AddOrEditLeaveCalenderScreen({super.key});

  @override
  State<AddOrEditLeaveCalenderScreen> createState() =>
      _AddOrEditLeaveCalenderScreenState();
}

class _AddOrEditLeaveCalenderScreenState extends State<AddOrEditLeaveCalenderScreen> {
  final TextEditingController nameController = TextEditingController(),
      govtHolidaysController = TextEditingController(),
      comboOffController = TextEditingController(),
      maintenanceDueController = TextEditingController(),
      doneByController = TextEditingController(),
      userController = TextEditingController(),
      scopeController = TextEditingController(),
      rangeController = TextEditingController()
  ;
  List<String> annualLeaveList = ["A", "B", "C"];
  List<String> medicalLeaveList = ["A", "B", "C"];
  String? selectedMedicalLeave;
  String? selectedAnnualLeave;

  final customWidget = CustomWidget();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text("Create New Tools"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      nameController,
                      "Name",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: annualLeaveList,
                      hintText: "Annual Leave",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedAnnualLeave = val;
                        });
                      },
                      selectedItem: selectedAnnualLeave,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      govtHolidaysController,
                      "Govt Holidays",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      comboOffController,
                      "Combo Off",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: medicalLeaveList,
                      hintText: "Medical Leave",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedMedicalLeave = val;
                        });
                      },
                      selectedItem: selectedMedicalLeave,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),

                ],
              ),




              SizedBox(height: 20),
              customWidget.customCancelAndCreateButton(cancel: "Cancel", create: "Create",cancelChanged: (){},createChanged: (){})
            ],
          ),
        ),
      ),
    );
  }
}
