import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/Theming/colors.dart';
import '../../../../core/Theming/styles.dart';
import '../../../../core/wedgits/app_form_text_field.dart';
import '../../../drivers/logic/cubit/drivers_cubit.dart';
import '../../../drivers/logic/states/drivers_states.dart';
import '../../../traders/logic/cubit/traders_cubit.dart';
import '../../../traders/logic/states/traders_states.dart';
import '../../logic/cubit/bill_add_cubit.dart';

class SearchDialogWidget extends StatefulWidget {
  final int searchIn;

  const SearchDialogWidget({super.key, required this.searchIn});

  @override
  State<SearchDialogWidget> createState() => _SearchDialogWidgetState();
}

class _SearchDialogWidgetState extends State<SearchDialogWidget> {
  List<dynamic> searchList = [];
  List foundList = [];

  @override
  void initState() {
    super.initState();
    MainClass.perPage = 100;
    switch (widget.searchIn) {
      case 0:
        context.read<TradersCubit>().getTraders(context, 0, '').then((value) {
          setState(() {
            searchList = value.data!.data!;
          });
        });
        break;
      case 1:
        context.read<DriversCubit>().getDrivers(context, 0, '').then((value) {
          setState(() {
            searchList = value.data!.data!;
          });
        });
        break;
      default:
        searchList = [
          'عجمان',
          'رأس الخيمة',
          'الفجيرة',
          'أم القيوين',
          'دبي',
          'أبو ظبي',
          'الشارقة'
        ];
        foundList = searchList;
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.searchIn) {
      case 0:
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppFormTextField(
              onSubmit: (p0) => {},
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 4.w, vertical: 15.h),
              borderRadius: 8,
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search,
                    color: ColorManager.subTitleColor, size: 35),
              ),
              validator: (value) {},
              hintText: 'ابحث فى التجار',
              onChanged: (value) {
                MainClass.perPage = 100;
                context
                    .read<TradersCubit>()
                    .getTraders(context, 1, value!)
                    .then((value) {
                  setState(() {
                    searchList = context
                        .read<TradersCubit>()
                        .tradersResponse!
                        .data!
                        .data!;
                  });
                });
              },
              hintStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              inputStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              controller: context.read<BillAddCubit>().searchTextController,
            ),
            BlocBuilder<TradersCubit, TradersStates>(
              builder: (context, state) => state is TradersStatesLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: searchList.length,
                        itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ListTile(
                              tileColor: ColorManager.mainWhite,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              leading: CircleAvatar(
                                radius: 30.r,
                                backgroundColor:
                                    ColorManager.mainBlack.withOpacity(0.2),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    searchList[index].id.toString(),
                                  ),
                                ),
                              ),
                              onTap: () {
                                Navigator.pop(context, searchList[index]);
                              },
                              title: Text(
                                searchList[index].name,
                                style: TextStyles.headlineSmallDark(context)
                                    .copyWith(
                                        color: ColorManager.mainBlack,
                                        fontWeight: FontWeight.w500),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: ColorManager.mainBlack,
                              ),
                            )),
                      ),
                    ),
            ),
          ],
        );

      case 1:
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppFormTextField(
              onSubmit: (p0) => {},
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 4.w, vertical: 15.h),
              borderRadius: 8,
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search,
                    color: ColorManager.subTitleColor, size: 35),
              ),
              validator: (value) {},
              hintText: 'ابحث فى المندوبين',
              onChanged: (value) {
                context
                    .read<DriversCubit>()
                    .getDrivers(context, 0, value!)
                    .then((value) {
                  setState(() {
                    searchList = value.data!.data!;
                  });
                });
              },
              hintStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              inputStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              controller: context.read<BillAddCubit>().searchTextController,
            ),
            BlocBuilder<DriversCubit, DriversStates>(
                builder: (context, state) => state is DriversStatesLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: searchList.length,
                          itemBuilder: (context, index) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: ListTile(
                                tileColor: ColorManager.mainWhite,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                leading: CircleAvatar(
                                  radius: 30.r,
                                  backgroundColor:
                                      ColorManager.mainBlack.withOpacity(0.2),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      searchList[index].id.toString(),
                                    ),
                                  ),
                                ),
                                onTap: () {
                                  Navigator.pop(context, searchList[index]);
                                },
                                title: Text(
                                  searchList[index].name,
                                  style: TextStyles.headlineSmallDark(context)
                                      .copyWith(
                                          color: ColorManager.mainBlack,
                                          fontWeight: FontWeight.w500),
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  color: ColorManager.mainBlack,
                                ),
                              )),
                        ),
                      )),
          ],
        );
      default:
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AppFormTextField(
              onSubmit: (p0) => {},
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 4.w, vertical: 15.h),
              borderRadius: 8,
              suffixIcon: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Icon(Icons.search,
                    color: ColorManager.subTitleColor, size: 35),
              ),
              validator: (value) {},
              hintText: 'ابحث فى الإمارات',
              onChanged: (value) {
                setState(() {
                  foundList = searchList
                      .where((element) => element.contains(value!))
                      .toList();
                });
              },
              hintStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              inputStyle: TextStyles.headlineMediumDark(context).copyWith(
                color: ColorManager.subTitleColor,
              ),
              controller: context.read<BillAddCubit>().searchTextController,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: foundList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      tileColor: ColorManager.mainWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      leading: CircleAvatar(
                        radius: 30.r,
                        backgroundColor:
                            ColorManager.mainBlack.withOpacity(0.2),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            (searchList[index].split(' ').length > 1)
                                ? searchList[index]
                                        .split(' ')[0][0]
                                        .toString() +
                                    searchList[index]
                                        .split(' ')[1][0]
                                        .toString()
                                : searchList[index].split(' ')[0][0].toString(),
                          ),
                        ),
                      ),
                      onTap: () {
                        context.read<BillAddCubit>().emaraTextController.text =
                            searchList[index];
                        Navigator.pop(context);
                      },
                      title: Text(
                        searchList[index],
                        style: TextStyles.headlineSmallDark(context).copyWith(
                            color: ColorManager.mainBlack,
                            fontWeight: FontWeight.w500),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        color: ColorManager.mainBlack,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
    }
  }
}
