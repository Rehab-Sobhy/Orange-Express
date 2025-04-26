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
  DateTime? fromDate, toDate;
  String currStatus = '';

  var currentFromDateController = TextEditingController();

  var currentToDateController = TextEditingController();

  String currentDriverName = '';

  Future<BillPaysResponse> getBillPays(
    BuildContext context,
    int page,
  ) async {
    emit(const BillPaysStates.loading());

    try {
      billpaysResponse = await _billpaysRepo
          .getBillpays(
            context,
            MainClass.perPage,
            page,
          )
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

  void getDriverBills(BuildContext context) {
    emit(const BillPaysStates.loading());

    try {
      _billpaysRepo
          .getDriverBills(
            context,
          )
          .then((value) => value.whenOrNull(
                success: (data) => exportDriverBills(context, response: data),
              ));
    } catch (e) {
      emit(BillPaysStates.error(error: 'Error: $e'));
    }
    // return billpaysResponse ?? BillPaysResponse();
  }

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
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Expanded(
                                child: pw.Column(children: <pw.Widget>[
                              pw.Column(
                                  mainAxisAlignment: pw.MainAxisAlignment.start,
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
                                  crossAxisAlignment: pw.CrossAxisAlignment.end,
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
                          child: pw.Text(
                              'كشف حساب السادة / ${response.data![0].vendor_name} عن الفترة من ${billsCubit.fromDate.toString().substring(0, 10)}  الى  ${billsCubit.toDate.toString().substring(0, 10)}',
                              style: pw.TextStyle(
                                  font: font,
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold))),
                      pw.SizedBox(height: 10),
                      pw.Table(
                          columnWidths: const <int, pw.TableColumnWidth>{
                            0: pw.FixedColumnWidth(100.0),
                            1: pw.FixedColumnWidth(55),
                            2: pw.FixedColumnWidth(55),
                            3: pw.FixedColumnWidth(55),
                            4: pw.FixedColumnWidth(150),
                            5: pw.FixedColumnWidth(100),
                            6: pw.FixedColumnWidth(100),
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
                                              fontWeight: pw.FontWeight.bold)),
                                      pw.Text('رقم الهاتف',
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 12,
                                              fontWeight: pw.FontWeight.bold)),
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
                                  padding: pw.EdgeInsets.symmetric(vertical: 4),
                                  child: pw.Text('رقم\nمسلسل',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)))
                            ]),
                            ...List.generate(
                                response.data!.length,
                                (index) => pw.TableRow(children: <pw.Widget>[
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
                                        child: pw.Text(
                                            response.data![index].order_fees ==
                                                    null
                                                ? '0'
                                                : response
                                                    .data![index].order_fees
                                                    .toString(),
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
                                            response.data![index]
                                                        .delivery_fees ==
                                                    null
                                                ? '0'
                                                : response
                                                    .data![index].delivery_fees
                                                    .toString(),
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
                                            response.data![index].total == null
                                                ? '0'
                                                : response.data![index].total
                                                    .toString(),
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
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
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
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                    overflow:
                                                        pw.TextOverflow.clip,
                                                    maxLines: 1),
                                                pw.Text(
                                                    response.data![index]
                                                            .receiver_phone ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight
                                                            .normal)),
                                              ])),
                                      pw.Padding(
                                          padding: pw.EdgeInsets.symmetric(
                                              horizontal: 4, vertical: 4),
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children: [
                                                pw.Text(
                                                    response.data![index]
                                                            .emira ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight
                                                            .normal)),
                                                pw.Text(
                                                    response.data![index]
                                                            .area ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                    overflow:
                                                        pw.TextOverflow.clip,
                                                    maxLines: 1),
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
                                    ])),
                            pw.TableRow(children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                child: pw.Text('',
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
                                    _getRestTotal(response).toString(),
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
                                    _getDeliveryTotal(response).toString(),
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
                                    _getInvTotal(response).toString(),
                                    textAlign: pw.TextAlign.center,
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 10,
                                        fontWeight: pw.FontWeight.normal)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                child: pw.Text('الإجمالي',
                                    textAlign: pw.TextAlign.end,
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 10,
                                        fontWeight: pw.FontWeight.normal)),
                              )
                            ])
                          ]),
                    ]));
            // Center
          }));
      final Directory dir = await getApplicationDocumentsDirectory();
      final File file = File('${dir.path}/billNets.pdf');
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
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Expanded(
                                child: pw.Column(children: <pw.Widget>[
                              pw.Column(
                                  mainAxisAlignment: pw.MainAxisAlignment.start,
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
                                  crossAxisAlignment: pw.CrossAxisAlignment.end,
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
                          child: pw.Text(
                              'كشف حركة المندوب / ${billsCubit.currentDriverName} يوم  ${billsCubit.fromDate.toString().substring(0, 10)}',
                              style: pw.TextStyle(
                                  font: font,
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold))),
                      pw.SizedBox(height: 10),
                      pw.Table(
                          columnWidths: const <int, pw.TableColumnWidth>{
                            0: pw.FixedColumnWidth(100.0),
                            1: pw.FixedColumnWidth(55),
                            2: pw.FixedColumnWidth(100),
                            3: pw.FixedColumnWidth(65),
                            4: pw.FixedColumnWidth(100),
                            5: pw.FixedColumnWidth(60),
                            6: pw.FixedColumnWidth(60),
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
                              // pw.Padding(
                              //   padding: pw.EdgeInsets.symmetric(
                              //       horizontal: 4, vertical: 4),
                              //   child: pw.Text('باقى\nالقيمة',
                              //       textAlign: pw.TextAlign.center,
                              //       style: pw.TextStyle(
                              //           font: font,
                              //           fontSize: 12,
                              //           fontWeight: pw.FontWeight.bold)),
                              // ),
                              // pw.Padding(
                              //   padding: pw.EdgeInsets.symmetric(
                              //       horizontal: 4, vertical: 4),
                              //   child: pw.Text('قيمة\nالتوصيل',
                              //       textAlign: pw.TextAlign.center,
                              //       style: pw.TextStyle(
                              //           font: font,
                              //           fontSize: 12,
                              //           fontWeight: pw.FontWeight.bold)),
                              // ),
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
                                              fontWeight: pw.FontWeight.bold)),
                                      pw.Text('رقم الهاتف',
                                          style: pw.TextStyle(
                                              font: font,
                                              fontSize: 12,
                                              fontWeight: pw.FontWeight.bold)),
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
                                  padding: pw.EdgeInsets.symmetric(vertical: 4),
                                  child: pw.Text('رقم\nمسلسل',
                                      textAlign: pw.TextAlign.center,
                                      style: pw.TextStyle(
                                          font: font,
                                          fontSize: 12,
                                          fontWeight: pw.FontWeight.bold)))
                            ]),
                            ...List.generate(
                                response.data!.length,
                                (index) => pw.TableRow(children: <pw.Widget>[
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
                                        child: pw.Text(
                                            response.data![index].total == null
                                                ? '0'
                                                : response.data![index].total
                                                    .toString(),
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
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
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
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                    overflow:
                                                        pw.TextOverflow.clip,
                                                    maxLines: 1),
                                                pw.Text(
                                                    response.data![index]
                                                            .receiver_phone ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight
                                                            .normal)),
                                              ])),
                                      pw.Padding(
                                          padding: pw.EdgeInsets.symmetric(
                                              horizontal: 4, vertical: 4),
                                          child: pw.Column(
                                              mainAxisAlignment: pw
                                                  .MainAxisAlignment
                                                  .spaceBetween,
                                              crossAxisAlignment:
                                                  pw.CrossAxisAlignment.start,
                                              children: [
                                                pw.Text(
                                                    response.data![index]
                                                            .emira ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight
                                                            .normal)),
                                                pw.Text(
                                                    response.data![index]
                                                            .area ??
                                                        '',
                                                    style: pw.TextStyle(
                                                        font: font,
                                                        fontSize: 10,
                                                        fontWeight: pw
                                                            .FontWeight.normal),
                                                    overflow:
                                                        pw.TextOverflow.clip,
                                                    maxLines: 1),
                                              ])),
                                      pw.Padding(
                                        padding: pw.EdgeInsets.symmetric(
                                            horizontal: 4, vertical: 4),
                                        child: pw.Text(
                                            response.data![index].vendor_name ??
                                                '',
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
                                    ])),
                          ]),
                      pw.Table(
                          columnWidths: const <int, pw.TableColumnWidth>{
                            0: pw.FixedColumnWidth(159.5),
                            1: pw.FlexColumnWidth(),
                          },
                          border: pw.TableBorder.all(
                              color: PdfColors.black,
                              width: 1.5,
                              style: pw.BorderStyle.solid),
                          children: [
                            pw.TableRow(children: [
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
                                child: pw.Text(
                                    _getInvTotal(response).toString(),
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 10,
                                        fontWeight: pw.FontWeight.normal)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                child: pw.Text('الإجمالي',
                                    textAlign: pw.TextAlign.end,
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 10,
                                        fontWeight: pw.FontWeight.normal)),
                              )
                            ])
                          ])
                    ]));
            // Center
          }));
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
      MainClass.perPage = 10;
      cubit.driverId = 0;
      cubit.vendorId = 0;

      isNotToday = false;
      isTrader = false;
      currentFromDateController.text =
          DateTime.now().toString().substring(0, 10);
      currentToDateController.text = DateTime.now().toString().substring(0, 10);

      fromDate = DateTime.parse(currentFromDateController.text);
      toDate = DateTime.parse(currentToDateController.text);
      currentVendorId = 0;
      currentDriverId = 0;
      cubit.vendorController.text = '';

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
        return 'مرفوضة';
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

  // void saveFile(Document document) async {
  //   final Directory dir = await getApplicationDocumentsDirectory();
  //   final File file = File('${dir.path}/billNets.pdf');

  //   await file.writeAsBytes(await document.save());
  //   debugPrint('Saved exported PDF at: ${file.path}');
  // }
}

_getInvTotal(BillPaysResponse response) {
  double total = 0;
  for (int i = 0; i < response.data!.length; i++) {
    total += response.data![i].total ?? 0;
  }
  return total;
}

_getDeliveryTotal(BillPaysResponse response) {
  double total = 0;
  for (int i = 0; i < response.data!.length; i++) {
    total += response.data![i].delivery_fees ?? 0;
  }
  return total;
}

_getRestTotal(BillPaysResponse response) {
  double total = 0;
  for (int i = 0; i < response.data!.length; i++) {
    total += response.data![i].order_fees ?? 0;
  }
  return total;
}

Future<pw.Font> getFont() async => pw.Font.ttf(
    await rootBundle.load('assets/fonts/DINNextLTArabic-Regular.ttf'));
