import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/wedgits/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDropDownWidget extends StatelessWidget {
  final int? selectedIndex;
  final Function? selectedIndexChanged;
  final List<String>? items;
  final TextStyle? itemStyle;
  final String? hint;
  final String? innerText;
  final TextStyle? hintStyle;
  const AppDropDownWidget({
    required this.selectedIndex,
    required this.selectedIndexChanged,
    required this.items,
    required this.itemStyle,
    required this.hint,
    required this.hintStyle,
    this.innerText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      onPressed: () {},
      buttWidth: double.infinity.h,
      borderColor: ColorManager.mainOffWhite,
      borderWidth: 1.5,
      borderRadius: 8,
      backgroundColor: ColorManager.mainWhite,
      buttonText: Row(
        children: [
          (innerText != null)
              ? Text(innerText!, style: itemStyle)
              : SizedBox.shrink(),
          Expanded(
            child: DropdownButton<int>(
              menuWidth: 120.w,
              alignment: Alignment.centerRight,
              selectedItemBuilder: (context) => items!
                  .map((e) => Text(
                        e,
                        style: itemStyle,
                      ))
                  .toList(),
              borderRadius: BorderRadius.circular(8.0),
              dropdownColor: ColorManager.mainWhite,
              iconDisabledColor: ColorManager.mainBlack,
              iconEnabledColor: ColorManager.mainBlack,
              iconSize: 10.sp,
              icon: const Icon(Icons.keyboard_arrow_down),
              hint: Text(hint ?? '', style: hintStyle),
              isExpanded: true,
              underline: const SizedBox(),
              items: items!
                  .map((e) => DropdownMenuItem<int>(
                        value: items!.indexOf(e),
                        child: Text(e, style: itemStyle),
                      ))
                  .toList(),
              value: selectedIndex,
              onChanged: (selectedIndex) =>
                  selectedIndexChanged!(selectedIndex),
            ),
          ),
        ],
      ),
    );
  }
}
