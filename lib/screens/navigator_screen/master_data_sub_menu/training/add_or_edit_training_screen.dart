

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditTrainingScreen extends StatefulWidget {
  const AddOrEditTrainingScreen({super.key});

  @override
  State<AddOrEditTrainingScreen> createState() =>
      _AddOrEditTrainingScreenState();
}

class _AddOrEditTrainingScreenState extends State<AddOrEditTrainingScreen> {
  final TextEditingController traineeNameController = TextEditingController(),
      calibrationDueController = TextEditingController(),
      calDoneByController = TextEditingController(),
      maintenanceDueController = TextEditingController(),
      doneByController = TextEditingController(),
      userController = TextEditingController(),
      scopeController = TextEditingController(),
      rangeController = TextEditingController()
  ;
  List<String> assetNoList = ["A", "B", "C"];
  String? selectedAssetNo;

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
        title: Text("Create New Training"),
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
                      traineeNameController,
                      "Trainee Name",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: assetNoList,
                      hintText: "Training Subject",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedAssetNo = val;
                        });
                      },
                      selectedItem: selectedAssetNo,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      calibrationDueController,
                      "Training By",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      calDoneByController,
                      "Approvals",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      maintenanceDueController,
                      "Type of Training",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      doneByController,
                      "Date of Joining",
                      isValidate: false,
                    ),
                  ),
                ],
              ),

              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      userController,
                      "No of Days",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      scopeController,
                      "Cost of Training",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      rangeController,
                      "Purpose",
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
