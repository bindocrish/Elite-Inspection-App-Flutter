import 'common_import_helper.dart';


class CommonDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedItem;
  final ValueChanged<T?> onSelected;
  final String Function(T) labelBuilder;
  final Icon? Function(T)? iconBuilder;
  final double? width;
  final bool? isEnabled;
  final bool isReadOnly = false;
  final String hintText;
  final bool? isVisible;
  final  double? bottomPadding;
  final  String? toolTipMsg;
  const CommonDropdown({
    super.key,
    required this.items,
    required this.onSelected,
    required this.labelBuilder,
    this.iconBuilder,
    this.selectedItem,
    this.isVisible = true,
    this.width,
    this.bottomPadding,
    this.toolTipMsg,
    this.isEnabled = true,
    this.hintText = "Select",
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible!,
      child: customTooltip(
        visible: isReadOnly,
        message: toolTipMsg ?? "This field is not editable",
        child: Padding(
          padding:    EdgeInsets.only(bottom: bottomPadding ?? 10),
          child: Container(
            height: 50,
            padding: EdgeInsetsDirectional.only(start: 10),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.grey.shade300),
              color: Colors.white
            ),
            child: DropdownMenu<T>(
              textStyle: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold,fontSize: 14),
              initialSelection: selectedItem,
              hintText: hintText,
              width: width ?? MediaQuery.of(context).size.width * 0.4,

              enabled: isEnabled!,
              inputDecorationTheme: InputDecorationTheme(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),


              label: Text(hintText,style: TextStyle(color: Colors.black54)),
              onSelected: onSelected,
              dropdownMenuEntries: items.map<DropdownMenuEntry<T>>((item) {
                return DropdownMenuEntry<T>(
                  value: item,
                  label: labelBuilder(item),
                  leadingIcon: iconBuilder?.call(item),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
