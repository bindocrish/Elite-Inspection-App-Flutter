

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditAccreditationScreen extends StatefulWidget {
  const AddOrEditAccreditationScreen({super.key});

  @override
  State<AddOrEditAccreditationScreen> createState() =>
      _AddOrEditAccreditationScreenState();
}

class _AddOrEditAccreditationScreenState extends State<AddOrEditAccreditationScreen> {
  final TextEditingController scopeController = TextEditingController(),
      accreditationController = TextEditingController(),
      jurisdictionController = TextEditingController(),
      typeDescriptionController = TextEditingController()
  ;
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
        title: Text("Create New Accreditations / Approvals"),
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
                    child: CustomTextFormField(
                      accreditationController,
                      "Accreditations / Approvals",
                      isValidate: false,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      jurisdictionController,
                      "Jurisdiction",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      typeDescriptionController,
                      "Type / Description",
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
