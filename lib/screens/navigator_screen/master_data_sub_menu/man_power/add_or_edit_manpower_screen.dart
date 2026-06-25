

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditManPowerScreen extends StatefulWidget {
  const AddOrEditManPowerScreen({super.key});

  @override
  State<AddOrEditManPowerScreen> createState() =>
      _AddOrEditManPowerScreenState();
}

class _AddOrEditManPowerScreenState extends State<AddOrEditManPowerScreen> {
  final TextEditingController nameController = TextEditingController(),
      dateOfBirthController = TextEditingController(),
      joinDateController = TextEditingController(),
      qualificationController = TextEditingController(),
      previousExpController = TextEditingController(),
      expEliteController = TextEditingController(),
      positionController = TextEditingController(),
      equipmentController = TextEditingController(),
      groupController  = TextEditingController(),
      reportingToMainController  = TextEditingController(),
      reportingToAltController  = TextEditingController(),
      statusController  = TextEditingController()
  ;
  List<String> categoryList = ["A", "B", "C"];
  String? selectedCategory;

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
        title: Text("Create New Man Power"),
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
                      items: categoryList,
                      hintText: "Category",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedCategory = val;
                        });
                      },
                      selectedItem: selectedCategory,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      dateOfBirthController,
                      "Date Of Birth",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      joinDateController,
                      "Join Date",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      qualificationController,
                      "Qualification",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      previousExpController,
                      "Previous Exp",
                      isValidate: false,
                    ),
                  ),
                ],
              ),

              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      expEliteController,
                      "Exp | Elite",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      positionController,
                      "Position",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      equipmentController,
                      "Equipment",
                      isValidate: false,
                    ),
                  ),
                ],
              ),
              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      statusController,
                      "Status",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      reportingToMainController,
                      "Reporting to (Main)",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      reportingToAltController,
                      "Reporting to (Alt)",
                      isValidate: false,
                    ),
                  ),
                ],
              ),
              CustomTextFormField(
                groupController,
                "Group",
                isValidate: false,
              ),
              SizedBox(height: 10),
              Text("Calibration Certificate"),
              SizedBox(height: 10),
              Container(
                width: 120,
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(color: AppColors.primary)
                ),
                child: Center(
                  child: Row(
                    children: [
                      Icon(Icons.file_upload_outlined,color: Colors.blue),
                      Text("Upload",style: TextStyle(color: Colors.blue,fontSize: 14)),
                    ],
                  ),
                ),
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
