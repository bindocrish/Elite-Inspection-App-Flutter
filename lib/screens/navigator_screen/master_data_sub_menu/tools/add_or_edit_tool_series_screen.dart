

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditToolSeriesScreen extends StatefulWidget {
  const AddOrEditToolSeriesScreen({super.key});

  @override
  State<AddOrEditToolSeriesScreen> createState() =>
      _AddOrEditToolSeriesScreenState();
}

class _AddOrEditToolSeriesScreenState extends State<AddOrEditToolSeriesScreen> {
  final TextEditingController makeController = TextEditingController(),
      calibrationDueController = TextEditingController(),
      calDoneByController = TextEditingController(),
      maintenanceDueController = TextEditingController(),
      doneByController = TextEditingController(),
      userController = TextEditingController(),
      scopeController = TextEditingController(),
      rangeController = TextEditingController(),
      seriesController = TextEditingController(),
      equipmentController = TextEditingController()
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
        title: Text("Create New Tools Series"),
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
                      makeController,
                      "Make",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: assetNoList,
                      hintText: "Asset No",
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
                      "Calibration Due",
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
                      "Cal. Done by",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      maintenanceDueController,
                      "Maintenance Due",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      doneByController,
                      "Done By",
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
                      "User",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      scopeController,
                      "Scope",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      rangeController,
                      "Range",
                      isValidate: false,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      rangeController,
                      "Series",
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
