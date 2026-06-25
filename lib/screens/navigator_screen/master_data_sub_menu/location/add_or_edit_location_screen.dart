import '../../../common_widgets/common_import_helper.dart';

class AddOrEditLocationScreen extends StatefulWidget {
  const AddOrEditLocationScreen({super.key});

  @override
  State<AddOrEditLocationScreen> createState() =>
      _AddOrEditLocationScreenState();
}

class _AddOrEditLocationScreenState extends State<AddOrEditLocationScreen> {
  final TextEditingController cityController = TextEditingController(),
      emiratesController = TextEditingController(),
      countryController = TextEditingController(),
      locationController = TextEditingController()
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
        title: Text("Create New Location"),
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
                      cityController,
                      "Location",
                      isValidate: false,
                    ),
                  ),

                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      cityController,

                      "City",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      cityController,
                      "Emirates",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      cityController,
                      "Country",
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
