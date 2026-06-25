import 'common_import_helper.dart';

class CustomWidget {
  final customStringHelper = CustomStringHelper();
  Widget custRowTextWidget(String label, dynamic data,
      {int maxLine = 1,
        bool isDateFormat = false,
        bool isAmount = false,
        Color? textColor = Colors.black54}) {
    String value = isDateFormat
        ? customStringHelper.dateFormat(data, AppConstants.ddMMMyyyy,
        opVal: "-")
        : customStringHelper.stringNullCheck(data, opVal: "-");
    return Padding(
        padding: const EdgeInsets.only(bottom: 10.0),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 3, child: Text(label, style: AppTextStyles.subtitle1)),
          Expanded(
              flex: 5,
              child: RichText(
                maxLines: maxLine,
                text: TextSpan(
                  text: ': ',
                  style: AppTextStyles.headline3,
                  children: <TextSpan>[
                    TextSpan(
                        text: isAmount ? " \u{20B9} $value" : value,
                        style: TextStyle(color: textColor))
                  ],
                ),
              ))
        ]));
  }

  Widget customCancelAndCreateButton({String? cancel, String? create,Function()? cancelChanged,Function()? createChanged}){
    return Row(
      children: [
        InkWell(
          onTap: cancelChanged,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                border: Border.all(color: AppColors.primary)
            ),
            child: Text(cancel!,style: TextStyle(color: Colors.blue,fontSize: 14)),
          ),
        ),
        SizedBox(width: 10),
        InkWell(
          onTap: createChanged,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: AppColors.primary,
            ),
            child: Text(create!,style: TextStyle(color: Colors.white,fontSize: 14)),
          ),
        )
      ],
    );
  }
  Widget customScrollbar(
      {required Widget child,
        double radius = 10.0,
        Color thumpColor = const Color(0xFFc7c8c7),
        double thickness = 5,
        ScrollController? controller}) {
    return Theme(
      data: ThemeData(
          scrollbarTheme: ScrollbarThemeData(
              thumbColor: WidgetStateProperty.all(thumpColor))),
      child: Padding(
        padding: const EdgeInsets.only(right: 0.5),
        child: Scrollbar(
            thickness: thickness,
            radius: Radius.circular(radius),
            controller: controller,
            child: child),
      ),
    );
  }
  Widget getNoFoundWidget(
      {double? topPadding,
        double? bottomPadding,
        double? height,
        double? width,
        String text = "No Data Found !"}) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
            top: topPadding ?? 100.0, bottom: bottomPadding ?? 0.0),
        child: Center(
          child: Column(
            children: [
              Image.asset("assets/images/nodata.png",height: 400,width: 400,),

              Text(text,
                  style: AppTextStyles.cardText
                      .copyWith(color: Colors.orange)),
            ],
          ),
        ),
      ),
    );
  }
  Widget customDragHandle() {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 10),
      width: 33,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: const BorderRadius.all(Radius.circular(3)),
      ),
    );
  }
  Widget customRadiobutton(
      {required String name,
        required int val,
        required int groupValue,
        required Function(int v) callback,
        TextStyle textStyle = AppTextStyles.cardText1,
        Color color =  Colors.grey,
        bool multi = false,
        bool isReadOnly = false,
        bool enable = true}) {
    return GestureDetector(
      onTap: isReadOnly
          ? null
          : !enable
          ? () {

        CustomToaster.errorToasterMessage("$name is disabled!");
      }
          : () => callback(val),
      child: Row(
          mainAxisSize: multi ? MainAxisSize.min : MainAxisSize.max,
          children: [
            SizedBox(
              height: 20.0,
              width: 17.0,
              child: Transform.scale(
                scale: 0.9,
                child: Radio(
                    fillColor: WidgetStateColor.resolveWith(
                          (Set<WidgetState> states) {
                        if (states.contains(WidgetState.selected) && enable) {
                          return  Colors.orange; //active color
                        } else if (!enable) {
                          return Colors.grey.shade300; //active color
                        }
                        return color; //inacive color
                      },
                    ),
                    value: val,
                    groupValue: !enable ? val : groupValue,
                    onChanged: isReadOnly
                        ? null
                        : !enable
                        ? null
                        : (dynamic value) {
                      callback(val);
                    }),
              ),
            ),
            const SizedBox(
              width: 5,
            ),
            Text(name,
                style: textStyle.copyWith(
                    color: !enable ? Colors.grey : null,
                    overflow: TextOverflow.ellipsis)), //projectTableDataStyle
          ]),
    );
  }

  void showAutoCloseDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        Future.delayed(Duration(seconds: 2), () {
          if (context.mounted && Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
        }).then((_) {});
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Information",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black38,
                ),
              ),
              Divider(thickness: 1, color: Colors.grey.shade400, height: 20),
              Text(
                "Allowed File format : ",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black38,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  children: [
                    Text(
                      "* .jpg",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black38,
                      ),
                    ),
                    Text(
                      "* .png",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "File size should be less then 3 MB.",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black38,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Select up to 3 images in one go.",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black38,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
  void showCustomAlertDialog({
    required BuildContext context,
    required Widget iconOrText,
    required String message,
    String confirmText = "OK",
    String cancelText = "Cancel",
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.orange.shade200),
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.white
                  ),
                  child: iconOrText)
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (onCancel != null) onCancel();
              },
              child: Text(cancelText),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (onConfirm != null) onConfirm();
              },
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }
  Widget customSwitch({
    required bool value,
    bool disable = false,
    required Function(bool v) onChanged,
  }) {
    return SizedBox(
      height: 20,
      width: 35.0,
      child: Transform.scale(
          scale: 0.6,
          child: Switch(
            thumbColor: WidgetStateProperty.all(Colors.white),
            trackOutlineWidth: WidgetStateProperty.all(0.1),
            trackOutlineColor: WidgetStateProperty.all(Colors.grey.shade300),
            trackColor: WidgetStateProperty.resolveWith(
                  (Set<WidgetState> states) {
                if (states.contains(WidgetState.selected)) {
                  return AppColors.primary;
                }
                return Colors.grey.shade300;
              },
            ),
            value: value,
            onChanged: disable ? null : onChanged,
          )),
    );
  }
  Widget customChipItems(
      {required String text,
        Function()? onClosePressed,
        Function()? onTap,
        required int index,
        bool isAdd = false,
        Color? color,
        bool isSelected = false,
        bool showAvatar = true}) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
                margin: const EdgeInsets.only(left: 4, top: 10.0, right: 4),
                padding:
                const EdgeInsets.symmetric(vertical: 5.0, horizontal: 6.5),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: isAdd
                        ? Colors.orange
                        : !isSelected
                        ? const Color(0xffF5F7FA)
                        : Colors.orange,
                    borderRadius: const BorderRadius.all(Radius.circular(5))),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Visibility(
                          visible: showAvatar,
                          child: Container(
                              margin: const EdgeInsets.only(right: 6.5),
                              height: 18.0,
                              width: 18.0,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.0),
                                  color: AppColors()
                                      .multiColor[index % 9]
                              ),
                              child: Text(CustomStringHelper().nameLabel(text),
                                  style: AppTextStyles.headline4
                                      .copyWith(
                                      color: Colors.white,
                                      fontSize: 10.0)))),
                      if (isAdd) // Add New tag Button
                        Container(
                            height: 18.0,
                            width: 18.0,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.0),
                                color: Colors.orange),
                            child: Icon(Icons.add,
                                size: 14,
                                color: color ?? const Color(0xff6E7585))),
                      Container(
                          constraints: BoxConstraints(
                              maxWidth:
                              MediaQuery.of(navigatorKey.currentContext!)
                                  .size
                                  .width *
                                  .25),
                          child: Text(text,
                              style: AppTextStyles.headline4
                                  .copyWith(
                                  color: isSelected
                                      ? Colors.orange
                                      : color ?? const Color(0xff6E7585)))),
                      if (onClosePressed != null)
                        Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                    borderRadius: BorderRadius.circular(20.0),
                                    onTap: onClosePressed,
                                    child: const Padding(
                                        padding: EdgeInsets.all(2.0),
                                        child: Icon(Icons.close,
                                            size: 14,
                                            color: Color(0xff6E7585)))))),
                    ])),
          ),
        ]);
  }
  void customPoupCircularLoadingBar(BuildContext context) {
    FocusScope.of(context).unfocus();
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return Center(
          // heightFactor: 20,
          child: CircularProgressIndicator(
            backgroundColor: AppColors.primary,
            valueColor:
            const AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        );
      },
    );
  }
  void stopCircularLoadingBar(BuildContext context) =>
      Navigator.of(context).pop();
  Widget customCheckbox(
      {required bool value,
        required Function(bool v) onChanged,
        String? title,
        double? height,
        double size = -5,
        bool isEnable = true,
        Color? splashColor,
        double? width}) {
    return SizedBox(
      height: height,
      width: width,
      child: InkWell(
          splashColor: splashColor ?? Colors.grey.shade200,
          highlightColor: splashColor ?? Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10.0),
          onTap: () => isEnable ? onChanged(!value) : null,
          child: Transform.translate(
              offset: Offset(size, 0),
              child: Row(children: [
                Transform.scale(
                  scale: 0.9,
                  child: Checkbox(
                    fillColor: isEnable
                        ? null
                        : WidgetStatePropertyAll(Colors.grey.shade300),
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3.0)),
                    side: BorderSide(
                        color: !isEnable ? Colors.transparent : Colors.grey),
                    activeColor: Colors.orange,
                    //  unselectedWidgetColor:
                    //   const Color(0xffcdcfd2)
                    value: value,
                    onChanged: (bool? val) => isEnable ? onChanged(val!) : null,
                  ),
                ),
                SizedBox(width: title != null ? 1.0 : 0),
                Text(title ?? "", style: AppTextStyles.cardText1)
              ]))),
    );
  }
}