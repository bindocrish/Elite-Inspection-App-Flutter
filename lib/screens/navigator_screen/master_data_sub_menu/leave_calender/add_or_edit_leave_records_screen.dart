

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditLeaveRecordScreen extends StatefulWidget {
  const AddOrEditLeaveRecordScreen({super.key});

  @override
  State<AddOrEditLeaveRecordScreen> createState() =>
      _AddOrEditLeaveRecordScreenState();
}

class _AddOrEditLeaveRecordScreenState extends State<AddOrEditLeaveRecordScreen> {
  final TextEditingController nameController = TextEditingController(),
      typeOfLeaveController = TextEditingController(),
      previousLeaveController = TextEditingController(),
      balanceLeaveController = TextEditingController(),
      noOfDaysRequestedController = TextEditingController(),
      plannedStartDateController = TextEditingController(),
      plannedEndDateController = TextEditingController(),
      actualStartDateController = TextEditingController(),
      actualEndDateController = TextEditingController(),
      differenceController = TextEditingController()
  ;
  List<String> joiningDateList = ["A", "B", "C"];
  String? selectedJoiningDate;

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
                      items: joiningDateList,
                      hintText: "Asset No",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedJoiningDate = val;
                        });
                      },
                      selectedItem: selectedJoiningDate,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      typeOfLeaveController,
                      "Type of Leave",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      previousLeaveController,
                      "Previous Leave",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      balanceLeaveController,
                      "Balance Leave",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      noOfDaysRequestedController,
                      "No of Days Requested",
                      isValidate: false,
                    ),
                  ),
                ],
              ),

              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      plannedStartDateController,
                      "Planned Start Date",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      plannedEndDateController,
                      "Planned End Date",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      actualStartDateController,
                      "Actual Start Date",
                      isValidate: false,
                    ),
                  ),
                ],
              ),

              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      actualEndDateController,
                      "Actual End Date",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      differenceController,
                      "Difference",
                      isValidate: false,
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
