import '../../../common_widgets/common_import_helper.dart';

class AddOrEditScopeScreen extends StatefulWidget {
  const AddOrEditScopeScreen({super.key});

  @override
  State<AddOrEditScopeScreen> createState() =>
      _AddOrEditScopeScreenState();
}

class _AddOrEditScopeScreenState extends State<AddOrEditScopeScreen> {
  final TextEditingController scopeController = TextEditingController(),
      jurisdictionController = TextEditingController(),
      categoryController = TextEditingController(),
      equipmentController = TextEditingController(),
      typeOfInspectionController = TextEditingController(),
      additionalInfoController = TextEditingController(),
      validityController = TextEditingController();

  List<String> approvalList = ["A", "B", "C"];
  String? selectedApproval;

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
        title: Text("Create New Scope"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      scopeController,
                      "Scope",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: approvalList,
                      hintText: "Approval",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedApproval = val;
                        });
                      },
                      selectedItem: selectedApproval,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      jurisdictionController,

                      "Jurisdiction",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      categoryController,
                      "Category",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      equipmentController,
                      "Equipment / Training Subject",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      typeOfInspectionController,
                      "Type Of Inspection",
                      isValidate: false,
                    ),
                  ),
                ],
              ),

              Row(
                children: [

                  Expanded(
                    child: CustomTextFormField(
                      additionalInfoController,
                      "Additional Info",
                      isValidate: false,
                    ),
                  ),
                  Expanded(
                    child: CustomTextFormField(
                      validityController,
                      "Validity",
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
