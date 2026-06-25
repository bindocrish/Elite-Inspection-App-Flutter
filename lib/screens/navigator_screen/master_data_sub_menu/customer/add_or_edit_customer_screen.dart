import '../../../common_widgets/common_import_helper.dart';

class AddOrEditCustomerScreen extends StatefulWidget {
  const AddOrEditCustomerScreen({super.key});

  @override
  State<AddOrEditCustomerScreen> createState() =>
      _AddOrEditCustomerScreenState();
}

class _AddOrEditCustomerScreenState extends State<AddOrEditCustomerScreen> {
  final TextEditingController nameController = TextEditingController(),
      addressController = TextEditingController(),
      contactController = TextEditingController(),
      locationController = TextEditingController(),
      creditLimitController = TextEditingController(),
      gatePassController = TextEditingController();

  List<String> industryList = ["A", "B", "C"];
  String? selectedIndustry;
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
        title: Text("Create New Customer"),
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
                      nameController,
                      "Name",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CommonDropdown(
                      items: industryList,
                      hintText: "Industry",
                      isEnabled: true,
                      onSelected: (val) {
                        setState(() {
                          selectedIndustry = val;
                        });
                      },
                      selectedItem: selectedIndustry,
                      labelBuilder: (item) => item.toString(),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      addressController,
                      "Address",
                      isValidate: false,
                    ),
                  ),

                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      contactController,
                      "Contact",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      locationController,
                      "Location",
                      isValidate: false,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomTextFormField(
                      creditLimitController,
                      "Credit Limit",
                      isValidate: false,
                    ),
                  ),
                ],
              ),
              CustomTextFormField(
                gatePassController,
                "Gate Pass / Permit",
                isValidate: false,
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
