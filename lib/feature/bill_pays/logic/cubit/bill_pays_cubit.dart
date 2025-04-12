import 'dart:io';

import 'package:Orange_Express/core/Theming/colors.dart';
import 'package:Orange_Express/core/helpers/main_class.dart';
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

  Future<BillPaysResponse> getBillPays(
      BuildContext context, int page, String search) async {
    emit(const BillPaysStates.loading());

    try {
      billpaysResponse = await _billpaysRepo
          .getBillpays(MainClass.perPage, page, search)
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

  void exportBillNets(BuildContext context,
      {required BillPaysResponse response}) async {
    emit(const BillPaysStates.loading());

    try {
      final font = await getFont();
      final pdf = pw.Document();
      final imgNet = await networkImage(
          'https://img.freepik.com/free-vector/indonesian-halal-logo-new-branding-2022_17005-1495.jpg?t=st=1744323122~exp=1744326722~hmac=853b08e827611b029cadd8d5494b3c2d49983a9ecdf2de7ca7008c29dea2dbb5&w=740');
      final img = await rootBundle.load('assets/images/login_logo.png');
      final imageBytes = img.buffer.asUint8List();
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
                          crossAxisAlignment: pw.CrossAxisAlignment.center,
                          children: [
                            pw.Expanded(
                                child: pw.Column(children: <pw.Widget>[
                              pw.Row(
                                  mainAxisAlignment:
                                      pw.MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.center,
                                  children: [
                                    pw.Column(
                                        mainAxisAlignment:
                                            pw.MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            pw.CrossAxisAlignment.start,
                                        children: <pw.Widget>[
                                          pw.Text(
                                              'اسم التاجر:  ${response.data![0].vendor_name} ',
                                              style: pw.TextStyle(
                                                  font: font,
                                                  fontSize: 14,
                                                  fontWeight:
                                                      pw.FontWeight.bold)),
                                          pw.Text(
                                              'العنـــوان:  ${response.data![0].vendor_name} ',
                                              style: pw.TextStyle(
                                                  font: font,
                                                  fontSize: 14,
                                                  fontWeight:
                                                      pw.FontWeight.bold)),
                                          pw.Text(
                                              'رقم الهاتف:  ${'response.data![0].vendor_phone'}',
                                              style: pw.TextStyle(
                                                  font: font, fontSize: 14)),
                                        ])
                                  ])
                            ])),
                            pw.Container(
                              child: pw.Image(
                                pw.MemoryImage(imageBytes),
                              ),
                              width: 150,
                              height: 200,
                            ),
                          ]),
                      pw.Divider(thickness: 1),
                      pw.SizedBox(height: 8),
                      pw.Center(
                          child: pw.Text(
                              'كشف حساب عن الفترة من ${DateTime.now().toString().substring(0, 10)}  الى  ${DateTime.now().toString().substring(0, 10)}',
                              style: pw.TextStyle(
                                  font: font,
                                  fontSize: 16,
                                  fontWeight: pw.FontWeight.bold))),
                      pw.SizedBox(height: 10),
                      pw.Table(
                          border: pw.TableBorder.all(
                            color: PdfColors.black,
                            width: 1.5,
                          ),
                          children: <pw.TableRow>[
                            pw.TableRow(children: <pw.Widget>[
                              pw.Center(
                                child: pw.Text('ملاحظات',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Center(
                                child: pw.Text('الباقى',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Center(
                                child: pw.Text('التوصيل',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Center(
                                child: pw.Text('قيمة الطلبية',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                child: pw.Text('العميل\nتليفون',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 4),
                                child: pw.Text('الإمارة\nالمنطقة',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Center(
                                child: pw.Text('رقم الكوبون',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              ),
                              pw.Center(
                                child: pw.Text('مسلسل',
                                    style: pw.TextStyle(
                                        font: font,
                                        fontSize: 12,
                                        fontWeight: pw.FontWeight.bold)),
                              )
                            ]),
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

  // void saveFile(Document document) async {
  //   final Directory dir = await getApplicationDocumentsDirectory();
  //   final File file = File('${dir.path}/billNets.pdf');

  //   await file.writeAsBytes(await document.save());
  //   debugPrint('Saved exported PDF at: ${file.path}');
  // }
}

Future<pw.Font> getFont() async => pw.Font.ttf(
    await rootBundle.load('assets/fonts/DINNextLTArabic-Regular.ttf'));
