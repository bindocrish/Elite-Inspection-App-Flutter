

import '../../../common_widgets/common_import_helper.dart';

class AddOrEditCategoryScreen extends StatefulWidget {
  const AddOrEditCategoryScreen({super.key});

  @override
  State<AddOrEditCategoryScreen> createState() =>
      _AddOrEditCategoryScreenState();
}

class _AddOrEditCategoryScreenState extends State<AddOrEditCategoryScreen> {
  final TextEditingController scopeController = TextEditingController(),
      categoryController = TextEditingController(),
      subCategoryController = TextEditingController(),
      equipmentController = TextEditingController(),
      validityController = TextEditingController()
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
        title: Text("Create New Category"),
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
                      categoryController,
                      "Cateory",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      subCategoryController,
                      "Sub-Category",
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
                  SizedBox(width: 10),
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
