import 'dart:io';

import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
import 'package:Orange_Express/feature/bill_add/logic/cubit/bill_add_cubit.dart';
import 'package:Orange_Express/feature/settings/logic/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:printing/printing.dart';

import '../../data/models/bill_pays_response.dart';
import '../../data/repos/bill_pays_repo.dart';
import '../states/bill_pays_states.dart';

class BillPaysCubit extends Cubit<BillPaysStates> {
  final BillPaysRepo _billpaysRepo;
  BillPaysCubit(this._billpaysRepo) : super(const BillPaysStates.initial());

  var nameController = TextEditingController();

  var phoneController = TextEditingController();

  var passwordController = TextEditingController();

  BillPaysResponse? billpaysResponse;

  var passController = TextEditingController();

  bool isTrader = true;

  var searchController = TextEditingController();

  bool isNotToday = true;
  int currentVendorId = -1;
  int currentDriverId = 0;
  String currStatus = '';

  var currentFromDateController = TextEditingController();

  var currentToDateController = TextEditingController();

  var currentNetFromDateController = TextEditingController();

  var currentNetToDateController = TextEditingController();

  String currentDriverName = '';

  List<int> exportList = [];

  int isFinishedFilter = -1;

  bool fromNet = false;

  List<int> checkedItems = [];

  bool selectAll = true;

  Future<BillPaysResponse> getBillPays(
    BuildContext context,
  ) async {
    emit(const BillPaysStates.loading());

    try {
      billpaysResponse = await _billpaysRepo
          .getBillpays(context)
          .then((value) => value.whenOrNull(
                success: (data) => data,
              ));
      emit(BillPaysStates.success(billpaysResponse!));
      return billpaysResponse!;
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
    return billpaysResponse ?? BillPaysResponse();
  }

  Future<bool?> finishMultiBills(BuildContext context) async {
    try {
      return await _billpaysRepo.finishMultiBills(context).then((value) {
        return value.whenOrNull(success: (data) => data);
      });
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
      return false;
    }
  }

  void getDriverBills(BuildContext context) {
    emit(const BillPaysStates.loading());

    try {
      _billpaysRepo
          .getDriverBills(
            context,
          )
          .then((value) => value.whenOrNull(
                success: (data) {
                  if (data.data!.isNotEmpty) {
                    exportDriverBills(context, response: data);

                    emit(BillPaysStates.success(data));
                  } else {
                    MainClass.showErrorMessageDialog(
                      context,
                      'فواتير السائق',
                      'لا يوجد فواتير مسجلة للسائق بهذا اليوم',
                      ColorManager.statusRed,
                      ColorManager.statusRed,
                    );
                    emit(BillPaysStates.success(data));
                  }
                },
              ));
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
    // return billpaysResponse ?? BillPaysResponse();
  }

  // TODO : exportBillNets
  void exportBillNets(BuildContext context,
      {required BillPaysResponse response}) async {
    emit(const BillPaysStates.loading());

    try {
      var settingsCubit = context.read<SettingsCubit>();
      var billsCubit = context.read<BillPaysCubit>();
      final font = await getFont();
      final pdf = pw.Document();
      final imgNet = await networkImage(settingsCubit.logoLink!);
      //final img = await rootBundle.load('assets/images/login_logo.png');
      // final imageBytes = img.buffer.asUint8List();
      int pageCount = (response.data!.length / 16).ceil();
      for (int page = 0; page < pageCount; page++) {
        pdf.addPage(pw.Page(
            margin: pw.EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) {
              int traderOrderTotal = _getTraderInvTotal(response);
              int traderDeliveryTotal = _getTraderDeliveryTotal(response);
              int traderTotal = _getTraderFinalTotal(response);
              return pw.Directionality(
                  textDirection: pw.TextDirection.rtl,
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: <pw.Widget>[
                        pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Expanded(
                                  child: pw.Column(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: <pw.Widget>[
                                      pw.Text(
                                          settingsCubit
                                              .phoneNumbersController.text,
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 14,
                                              fontWeight: pw.FontWeight.bold)),
                                      pw.Text(
                                          settingsCubit.addressController.text,
                                          style: pw.TextStyle(
                                              font: font, fontSize: 14)),
                                    ])
                              ])),
                              pw.Image(
                                imgNet,
                                fit: pw.BoxFit.fill,
                                height: 75,
                                width: 200,
                              ),
                              pw.Expanded(
                                  child: pw.Column(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisAlignment: pw.MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.end,
                                    children: <pw.Widget>[
                                      pw.Text(settingsCubit.nameController.text,
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 24,
                                              fontWeight: pw.FontWeight.bold)),
                                      pw.Text(
                                          'صفحة رقم : ${page + 1} / $pageCount',
                                          style: pw.TextStyle(
                                              font: font, fontSize: 14)),
                                    ])
                              ])),
                            ]),
                        pw.Divider(thickness: 1),
                        pw.SizedBox(height: 2),
                        pw.Center(
                            child: pw.Text(
                                'كشف حساب السيد / ${response.data![0].vendor_name} عن الفترة من ${billsCubit.currentNetFromDateController.text.substring(0, 10)}  الى  ${billsCubit.currentNetToDateController.text.substring(0, 10)}',
                                style: pw.TextStyle(
                                    font: font,
                                    fontSize: 16,
                                    fontWeight: pw.FontWeight.bold))),
                        pw.SizedBox(height: 10),
                        pw.Table(
                            columnWidths: const <int, pw.TableColumnWidth>{
                              0: pw.FixedColumnWidth(120),
                              1: pw.FixedColumnWidth(55),
                              2: pw.FixedColumnWidth(55),
                              3: pw.FixedColumnWidth(55),
                              4: pw.FixedColumnWidth(55),
                              5: pw.FixedColumnWidth(100),
                              6: pw.FixedColumnWidth(60),
                              7: pw.FixedColumnWidth(60),
                              8: pw.FixedColumnWidth(60),
                            },
                            border: pw.TableBorder.all(
                              color: PdfColors.black,
                              width: 1.5,
                            ),
                            children: <pw.TableRow>[
                              pw.TableRow(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisSize: pw.MainAxisSize.min,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.center,
                                    children: [
                                      pw.Text('ملاحظات',
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 12,
                                              fontWeight: pw.FontWeight.bold))
                                    ]),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('باقى\nالقيمة',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('قيمة\nالتوصيل',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('قيمة\nالطلبية',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('مرات التأجيل',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: <pw.Widget>[
                                        pw.Text('العميل/',
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 12,
                                                fontWeight:
                                                    pw.FontWeight.bold)),
                                        pw.Text('رقم الهاتف',
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 12,
                                                fontWeight:
                                                    pw.FontWeight.bold)),
                                      ]),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('الإمارة/\nالمنطقة',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Center(
                                  child: pw.Text('رقم\nالكوبون',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                    padding:
                                        pw.EdgeInsets.symmetric(vertical: 4),
                                    child: pw.Text('رقم\nمسلسل',
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 11,
                                            fontWeight: pw.FontWeight.bold)))
                              ]),
                              ...List.generate(16, (index) {
                                index = (page > 0) ? page * 16 + index : index;
                                if (index >= response.data!.length) {
                                  return pw.TableRow(children: []);
                                }
                                if (exportList.isNotEmpty) {
                                  if (!exportList
                                      .contains(response.data![index].id!)) {
                                    return pw.TableRow(children: []);
                                  }
                                }

                                int rowOrderFees =
                                    _traderRowTotalFees(response, index);
                                int rowDeliveryFees =
                                    response.data![index].delivery_fees!;
                                int rowTotal =
                                    (response.data![index].pay_type! < 2)
                                        ? rowOrderFees - rowDeliveryFees
                                        : 0;

                                return pw.TableRow(
                                    decoration: pw.BoxDecoration(
                                      color:
                                          response.data![index].pay_type! == 2
                                              ? PdfColor.fromInt(0xFFD3D3D3)
                                              : PdfColor.fromInt(0xFFFFFFFF),
                                    ),
                                    children: <pw.Widget>[
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 1, vertical: 1),
                                        child: pw.Text(
                                            response.data![index].notes ?? '',
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(rowTotal.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            rowDeliveryFees.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(rowOrderFees.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            '${response.data![index].delay_counter ?? 0}',
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                          padding: pw.EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children: [
                                                pw.Padding(
                                                    padding:
                                                        pw.EdgeInsets.symmetric(
                                                            horizontal: 4),
                                                    child: pw.Text(
                                                        response.data![index]
                                                                .receiver ??
                                                            '',
                                                        style: pw.TextStyle(
                                                            font: font,
                                                            fontSize: 10,
                                                            fontWeight: pw
                                                                .FontWeight
                                                                .normal),
                                                        overflow: pw
                                                            .TextOverflow.clip,
                                                        maxLines: 1)),
                                                pw.Padding(
                                                    padding:
                                                        pw.EdgeInsets.symmetric(
                                                            horizontal: 4),
                                                    child: pw.Text(
                                                        response.data![index]
                                                                .receiver_phone ??
                                                            '',
                                                        style: pw.TextStyle(
                                                            font: font,
                                                            fontSize: 10,
                                                            fontWeight: pw
                                                                .FontWeight
                                                                .normal))),
                                              ])),
                                      pw.Padding(
                                          padding: pw.EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children: [
                                                pw.Padding(
                                                    padding:
                                                        pw.EdgeInsets.symmetric(
                                                            horizontal: 4),
                                                    child: pw.Text(
                                                        response.data![index]
                                                                .emira ??
                                                            '',
                                                        style: pw.TextStyle(
                                                            font: font,
                                                            fontSize: 10,
                                                            fontWeight: pw
                                                                .FontWeight
                                                                .normal))),
                                                pw.Padding(
                                                  padding:
                                                      pw.EdgeInsets.symmetric(
                                                          horizontal: 4),
                                                  child: pw.Text(
                                                      response.data![index]
                                                              .area ??
                                                          '',
                                                      style: pw.TextStyle(
                                                          font: font,
                                                          fontSize: 10,
                                                          fontWeight: pw
                                                              .FontWeight
                                                              .normal),
                                                      overflow:
                                                          pw.TextOverflow.clip,
                                                      maxLines: 1),
                                                )
                                              ])),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            response.data![index]
                                                    .cobon_number ??
                                                '',
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text((index + 1).toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      )
                                    ]);
                              }),
                              (page != pageCount - 1)
                                  ? pw.TableRow(children: [])
                                  : pw.TableRow(children: [
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text('',
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(traderTotal.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            traderDeliveryTotal.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            traderOrderTotal.toString(),
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text('الإجمالي',
                                            textAlign: pw.TextAlign.end,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text('',
                                            textAlign: pw.TextAlign.center,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                    ])
                            ]),
                      ]));
              // Center
            }));
      }
      final Directory dir = await getApplicationDocumentsDirectory();
      final File file = File('${dir.path}/billNets.pdf');
      await file.writeAsBytes(await pdf.save());
      MainClass.showErrorMessageDialog(
          context,
          MainClass.screenNames[4],
          'تم استخراج الملف بنجاح الى المسار :  "${file.path}"',
          ColorManager.statusGreen,
          ColorManager.statusGreen);
      exportList = [];
      await OpenFile.open(file.path);

      emit(BillPaysStates.success(true));
    } catch (e) {
      MainClass.showErrorMessageDialog(context, MainClass.screenNames[4],
          e.toString(), ColorManager.statusRed, ColorManager.statusRed);
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
  }

  // TODO : exportDriverBills
  void exportDriverBills(BuildContext context,
      {required BillPaysResponse response}) async {
    emit(const BillPaysStates.loading());

    try {
      var settingsCubit = context.read<SettingsCubit>();
      var billsCubit = context.read<BillPaysCubit>();
      final font = await getFont();
      final pdf = pw.Document();
      final imgNet = await networkImage(settingsCubit.logoLink!);
      //final img = await rootBundle.load('assets/images/login_logo.png');
      // final imageBytes = img.buffer.asUint8List();
      int pageCount = (response.data!.length / 16).ceil();
      for (int page = 0; page < pageCount; page++) {
        pdf.addPage(pw.Page(
            margin: pw.EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) {
              return pw.Directionality(
                  textDirection: pw.TextDirection.rtl,
                  child: pw.Column(
                      mainAxisAlignment: pw.MainAxisAlignment.start,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: <pw.Widget>[
                        pw.Row(
                            mainAxisAlignment:
                                pw.MainAxisAlignment.spaceBetween,
                            children: [
                              pw.Expanded(
                                  child: pw.Column(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.start,
                                    children: <pw.Widget>[
                                      pw.Text(
                                          settingsCubit
                                              .phoneNumbersController.text,
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 14,
                                              fontWeight: pw.FontWeight.bold)),
                                      pw.Text(
                                          settingsCubit.addressController.text,
                                          style: pw.TextStyle(
                                              font: font, fontSize: 14)),
                                    ])
                              ])),
                              pw.Image(
                                imgNet,
                                fit: pw.BoxFit.fill,
                                height: 75,
                                width: 200,
                              ),
                              pw.Expanded(
                                  child: pw.Column(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisAlignment: pw.MainAxisAlignment.end,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.end,
                                    children: <pw.Widget>[
                                      pw.Text(settingsCubit.nameController.text,
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 24,
                                              fontWeight: pw.FontWeight.bold)),
                                    ])
                              ])),
                            ]),
                        pw.Divider(thickness: 1),
                        pw.SizedBox(height: 2),
                        pw.Center(
                            child: pw.RichText(
                                text: pw.TextSpan(
                                    children: [
                              pw.TextSpan(
                                  text: 'كشف حركة مندوب للسيد / ',
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.TextSpan(
                                  text: billsCubit.currentDriverName,
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 16,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.TextSpan(
                                  text: ' عن الفترة من ',
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.TextSpan(
                                  text: billsCubit
                                      .currentFromDateController.text
                                      .substring(0, 10),
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 16,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.TextSpan(
                                  text: ' الى ',
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 12,
                                      fontWeight: pw.FontWeight.bold)),
                              pw.TextSpan(
                                  text: billsCubit.currentToDateController.text
                                      .substring(0, 10),
                                  style: pw.TextStyle(
                                      font: font,
                                      fontSize: 16,
                                      fontWeight: pw.FontWeight.bold)),
                            ],
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 16,
                                        fontWeight: pw.FontWeight.bold)))),
                        pw.SizedBox(height: 10),
                        pw.Table(
                            columnWidths: const <int, pw.TableColumnWidth>{
                              0: pw.FixedColumnWidth(100.0),
                              1: pw.FixedColumnWidth(55),
                              2: pw.FixedColumnWidth(60),
                              3: pw.FixedColumnWidth(100),
                              4: pw.FixedColumnWidth(100),
                              5: pw.FixedColumnWidth(100),
                              6: pw.FixedColumnWidth(80),
                              7: pw.FixedColumnWidth(60),
                            },
                            border: pw.TableBorder.all(
                              color: PdfColors.black,
                              width: 1.5,
                            ),
                            children: <pw.TableRow>[
                              pw.TableRow(children: <pw.Widget>[
                                pw.Column(
                                    mainAxisSize: pw.MainAxisSize.min,
                                    mainAxisAlignment:
                                        pw.MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        pw.CrossAxisAlignment.center,
                                    children: [
                                      pw.Text('ملاحظات',
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 12,
                                              fontWeight: pw.FontWeight.bold))
                                    ]),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('قيمة\nالطلبية',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('مرات التأجيل',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  child: pw.Column(
                                      mainAxisAlignment:
                                          pw.MainAxisAlignment.spaceEvenly,
                                      crossAxisAlignment:
                                          pw.CrossAxisAlignment.start,
                                      children: <pw.Widget>[
                                        pw.Text('العميل/',
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 12,
                                                fontWeight:
                                                    pw.FontWeight.bold)),
                                        pw.Text('رقم الهاتف',
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 12,
                                                fontWeight:
                                                    pw.FontWeight.bold)),
                                      ]),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 4),
                                  child: pw.Text('الإمارة/\nالمنطقة',
                                      textAlign: pw.TextAlign.start,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Center(
                                  child: pw.Text('إسم\nالتاجر',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Center(
                                  child: pw.Text('رقم\nالكوبون',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)),
                                ),
                                pw.Padding(
                                    padding:
                                        pw.EdgeInsets.symmetric(vertical: 4),
                                    child: pw.Text('رقم\nمسلسل',
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 12,
                                            fontWeight: pw.FontWeight.bold)))
                              ]),
                              ...List.generate(16, (index) {
                                index =
                                    (page > 0) ? index + (page * 16) : index;
                                if (index >= response.data!.length) {
                                  return pw.TableRow(children: []);
                                }
                                int rowTotal =
                                    _countDeliveryRowTotal(response, index);

                                return pw.TableRow(children: <pw.Widget>[
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 1, vertical: 1),
                                    child: pw.Text(
                                        response.data![index].notes ?? '',
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  ),
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 4, vertical: 4),
                                    child: pw.Text(rowTotal.toString(),
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  ),
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 4, vertical: 4),
                                    child: pw.Text(
                                        '${response.data![index].delay_counter ?? 0}',
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  ),
                                  pw.Padding(
                                      padding: pw.EdgeInsets.symmetric(
                                          horizontal: 4, vertical: 4),
                                      child: pw.Column(
                                          mainAxisAlignment:
                                              pw.MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              pw.CrossAxisAlignment.start,
                                          children: [
                                            pw.Text(
                                                response.data![index]
                                                        .receiver ??
                                                    '',
                                                style: pw.TextStyle(
                                                    font: font,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        pw.FontWeight.normal),
                                                overflow: pw.TextOverflow.clip,
                                                maxLines: 1),
                                            pw.Text(
                                                response.data![index]
                                                        .receiver_phone ??
                                                    '',
                                                style: pw.TextStyle(
                                                    font: font,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        pw.FontWeight.normal)),
                                          ])),
                                  pw.Padding(
                                      padding: pw.EdgeInsets.symmetric(
                                          horizontal: 4, vertical: 4),
                                      child: pw.Column(
                                          mainAxisAlignment:
                                              pw.MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              pw.CrossAxisAlignment.start,
                                          children: [
                                            pw.Text(
                                                response.data![index].emira ??
                                                    '',
                                                style: pw.TextStyle(
                                                    font: font,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        pw.FontWeight.normal)),
                                            pw.Text(
                                                response.data![index].area ??
                                                    '',
                                                style: pw.TextStyle(
                                                    font: font,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        pw.FontWeight.normal),
                                                overflow: pw.TextOverflow.clip,
                                                maxLines: 1),
                                          ])),
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 4, vertical: 4),
                                    child: pw.Text(
                                        response.data![index].vendor_name ?? '',
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  ),
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 4, vertical: 4),
                                    child: pw.Text(
                                        response.data![index].cobon_number ??
                                            '',
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  ),
                                  pw.Padding(
                                    padding: pw.EdgeInsets.symmetric(
                                        horizontal: 4, vertical: 4),
                                    child: pw.Text((index + 1).toString(),
                                        textAlign: pw.TextAlign.center,
                                        style: pw.TextStyle(
                                            font: font,
                                            fontSize: 10,
                                            fontWeight: pw.FontWeight.normal)),
                                  )
                                ]);
                              }),
                              (page < pageCount - 1)
                                  ? pw.TableRow(children: [])
                                  : pw.TableRow(children: [
                                      // pw.Padding(
                                      //   padding: pw.EdgeInsets.symmetric(
                                      //       horizontal: 4, vertical: 4),
                                      //   child: pw.Text('',
                                      //       textAlign: pw.TextAlign.center,
                                      //       style: pw.TextStyle(
                                      //           font: font,
                                      //           fontSize: 10,
                                      //           fontWeight: pw.FontWeight.normal)),
                                      // ),
                                      // pw.Padding(
                                      //   padding: pw.EdgeInsets.symmetric(
                                      //       horizontal: 4, vertical: 4),
                                      //   child: pw.Text(
                                      //       _getRestTotal(response).toString(),
                                      //       textAlign: pw.TextAlign.center,
                                      //       style: pw.TextStyle(
                                      //           font: font,
                                      //           fontSize: 10,
                                      //           fontWeight: pw.FontWeight.normal)),
                                      // ),
                                      // pw.Padding(
                                      //   padding: pw.EdgeInsets.symmetric(
                                      //       horizontal: 4, vertical: 4),
                                      //   child: pw.Text(
                                      //       _getDeliveryTotal(response).toString(),
                                      //       textAlign: pw.TextAlign.center,
                                      //       style: pw.TextStyle(
                                      //           font: font,
                                      //           fontSize: 10,
                                      //           fontWeight: pw.FontWeight.normal)),
                                      // ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text('',
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            (_countFinalDeliveryTotal(response))
                                                .toString(),
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      ),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text('الإجمالي',
                                            textAlign: pw.TextAlign.end,
                                            style: pw.TextStyle(
                                                font: font,
                                                fontSize: 10,
                                                fontWeight:
                                                    pw.FontWeight.normal)),
                                      )
                                    ])
                            ]),
                        // pw.Table(
                        //     columnWidths: const <int, pw.TableColumnWidth>{
                        //       0: pw.FixedColumnWidth(165.5),
                        //       1: pw.FlexColumnWidth(),
                        //     },
                        //     border: pw.TableBorder.all(
                        //         color: PdfColors.black,
                        //         width: 1.5,
                        //         style: pw.BorderStyle.solid),
                        //     children: [
                        //        ])
                      ]));
              // Center
            }));
      }
      final Directory dir = await getApplicationDocumentsDirectory();
      final File file = File('${dir.path}/driverBills.pdf');
      await file.writeAsBytes(await pdf.save());
      MainClass.showErrorMessageDialog(
          context,
          MainClass.screenNames[4],
          'تم استخراج الملف بنجاح الى المسار :  "${file.path}"',
          ColorManager.statusGreen,
          ColorManager.statusGreen);
      await OpenFile.open(file.path);

      emit(BillPaysStates.success(true));
    } catch (e) {
      MainClass.showErrorMessageDialog(context, MainClass.screenNames[4],
          e.toString(), ColorManager.statusRed, ColorManager.statusRed);
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
  }

  changeIsTrader(bool value) {
    isTrader = value;
    emit(BillPaysStates.success(isTrader));
  }

  changeIsToday(bool value) {
    isNotToday = value;
    emit(BillPaysStates.success(isNotToday));
  }

  void clearFilters(BuildContext context) {
    try {
      var cubit = context.read<BillAddCubit>();
      var cubitPay = context.read<BillPaysCubit>();
      fromNet = false;
      cubitPay.searchController.text = '';

      MainClass.perPage = 10;
      MainClass.currGettingpage = 1;
      cubit.driverId = 0;
      cubit.vendorId = 0;

      isNotToday = false;
      isTrader = false;
      currentFromDateController.text =
          DateTime.now().toString().substring(0, 10);
      currentToDateController.text = DateTime.now().toString().substring(0, 10);
      currentNetFromDateController.text =
          DateTime.now().toString().substring(0, 10);
      currentNetToDateController.text =
          DateTime.now().toString().substring(0, 10);

      currentVendorId = 0;
      currentDriverId = 0;
      cubit.currPayType = 0;
      cubit.vendorTextController.text = '';
      isFinishedFilter = -1;
      cubitPay.getBillPays(context);

      emit(BillPaysStates.success(isNotToday));
      emit(BillPaysStates.success(isTrader));
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
  }

  changeCurrToDate(DateTime dateTime) {
    currentToDateController.text = dateTime.toString().substring(0, 10);
    emit(BillPaysStates.success(dateTime));
  }

  changeCurrFromDate(DateTime dateTime) {
    currentFromDateController.text = dateTime.toString().substring(0, 10);
    emit(BillPaysStates.success(dateTime));
  }

  String getStatusText(BuildContext context, String s) {
    switch (s) {
      case 'pending':
        return 'إنتظار';
      case 'accepted':
        return 'مستلمة';
      case 'cancelled':
        return 'ملغاه';
      default:
        return 'مؤجلة';
    }
  }

  Color getStatusColor(BuildContext context, String s) {
    switch (s) {
      case 'pending':
        return ColorManager.mainGreen;
      case 'accepted':
        return ColorManager.statusGreen;
      case 'cancelled':
        return ColorManager.statusRed;
      default:
        return ColorManager.subTitleColor;
    }
  }

  String getStatusVal(Object? value) {
    switch (value) {
      case 'إنتظار':
        return 'pending';
      case 'مستلمة':
        return 'accepted';
      case 'ملغاه':
        return 'cancelled';
      default:
        return 'rejected';
    }
  }

  int _countDeliveryRowTotal(BillPaysResponse response, int index) {
    switch (response.data![index].pay_type!) {
      case 0:
        return (response.data![index].order_fees!) +
            (response.data![index].delivery_fees!);
      case 1:
        return 0;
      case 2:
        return response.data![index].delivery_fees!;
    }
    return 0;
  }

  int _countFinalDeliveryTotal(BillPaysResponse response) {
    int total = 0;
    for (int i = 0; i < response.data!.length; i++) {
      total += _countDeliveryRowTotal(response, i);
    }
    return total;
  }

  int _traderRowTotalFees(BillPaysResponse response, int index) {
    int rowTotal = 0;
    if (exportList.isNotEmpty) {
      if (exportList.contains(response.data![index].id!)) {
        rowTotal = response.data![index].total!;
      } else {
        rowTotal = 0;
      }
    } else {
      rowTotal = response.data![index].total!;
    }
    switch (response.data![index].pay_type!) {
      case 0:
        return rowTotal;
      case 1:
        return 0;
      case 2:
        return 0;
    }
    return 0;
  }

  // int _traderRowDeliveryFees(BillPaysResponse response, int index) {
  //   switch (response.data![index].pay_type!) {
  //     case 0:
  //       return response.data![index].delivery_fees!;
  //     case 1:
  //       return response.data![index].delivery_fees!;
  //     case 2:
  //       return 0;
  //   }
  //   return 0;
  // }

  // void saveFile(Document document) async {
  //   final Directory dir = await getApplicationDocumentsDirectory();
  //   final File file = File('${dir.path}/billNets.pdf');

  //   await file.writeAsBytes(await document.save());
  //   debugPrint('Saved exported PDF at: ${file.path}');
  // }

  _getTraderInvTotal(BillPaysResponse response) {
    int total = 0;
    for (int i = 0; i < response.data!.length; i++) {
      total += _traderRowTotalFees(response, i);
    }
    return total;
  }

  _getTraderDeliveryTotal(BillPaysResponse response) {
    int total = 0;

    for (int i = 0; i < response.data!.length; i++) {
      int rowTotal = 0;
      if (exportList.isNotEmpty) {
        if (exportList.contains(response.data![i].id!)) {
          rowTotal = response.data![i].delivery_fees!;
        } else {
          rowTotal = 0;
        }
      } else {
        rowTotal = response.data![i].delivery_fees!;
      }
      total += rowTotal;
    }
    return total;
  }

  Future<pw.Font> getFont() async => pw.Font.ttf(
      await rootBundle.load('assets/fonts/DINNextLTArabic-Regular.ttf'));

  int _getTraderFinalTotal(BillPaysResponse response) {
    int total = 0;
    for (int i = 0; i < response.data!.length; i++) {
      int rowOrderFees = _traderRowTotalFees(response, i);
      int rowDeliveryFees = response.data![i].delivery_fees!;
      int rowTotal = (response.data![i].pay_type! < 2)
          ? rowOrderFees - rowDeliveryFees
          : 0;
      if (exportList.isNotEmpty) {
        if (exportList.contains(response.data![i].id!)) {
          rowTotal = rowTotal;
        } else {
          rowTotal = 0;
        }
      } else {
        rowTotal = rowTotal;
      }
      total += rowTotal;
    }
    return total;
  }

  void removeFromExportList(int i) {
    if (!exportList.contains(i)) return;
    emit(BillPaysStates.loading());
    exportList.removeWhere((element) => element == i);
    emit(BillPaysStates.success(exportList));
  }

  void addToExportList(int i) {
    emit(BillPaysStates.loading());
    exportList.add(i);
    emit(BillPaysStates.success(exportList));
  }

  void changeIsFinishedFilter(BuildContext context, int? value) {
    isFinishedFilter = value!;
    MainClass.currGettingpage = 1;
    getBillPays(
      context,
    );
  }
}
