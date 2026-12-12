import 'package:flutter/material.dart' hide Page;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';
import '../config/app_config.dart';

class PdfExportService {
  static Future<void> exportLogsToPdf({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    required BuildContext context,
    bool isOfflineMode = false,
  }) async {
    final pdf = pw.Document();

    final sortedLogs = List<DriveLog>.from(logs)..sort((a, b) => a.startTime.compareTo(b.startTime));

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context pdfContext) {
          return [
            _buildHeader(learner),
            pw.SizedBox(height: 20),
            _buildSummaryTable(learner),
            pw.SizedBox(height: 20),
            pw.Text('Driving Log Details', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 10),
            _buildLogsTable(sortedLogs, isOfflineMode),
          ];
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: '${learner.name}_Driving_Logs',
    );
  }

  static pw.Widget _buildHeader(LearnerProfile learner) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text('${AppConfig.fullName} - Supervised Driving Log', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 8),
        pw.Text('Learner Name: ${learner.name}', style: const pw.TextStyle(fontSize: 16)),
        pw.Text('Generated On: ${DateFormat.yMMMd().format(DateTime.now())}', style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700)),
      ],
    );
  }

  static pw.Widget _buildSummaryTable(LearnerProfile learner) {
    final totalDayHours = (learner.totalDayMinutes / 60).toStringAsFixed(1);
    final totalNightHours = (learner.totalNightMinutes / 60).toStringAsFixed(1);
    final totalHours = ((learner.totalDayMinutes + learner.totalNightMinutes) / 60).toStringAsFixed(1);

    return pw.TableHelper.fromTextArray(
      headers: ['Day Hours', 'Night Hours', 'Total Hours'],
      data: [
        [totalDayHours, totalNightHours, totalHours],
      ],
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      cellAlignment: pw.Alignment.center,
    );
  }

  static pw.Widget _buildLogsTable(List<DriveLog> logs, bool isOfflineMode) {
    final headers = [
      '#',
      'Date',
      'Start Time',
      'Day (m)',
      'Night (m)',
      'Location / Weather',
      if (!isOfflineMode) 'Supervisor'
    ];

    final data = logs.map((log) {
      final dateStr = DateFormat.yMMMd().format(log.startTime);
      final timeStr = DateFormat.jm().format(log.startTime);
      
      String locWeather = '';
      if (log.location.isNotEmpty) {
        locWeather = log.location;
      }
      if (log.weather.isNotEmpty) {
        if (locWeather.isNotEmpty) {
          locWeather += ' (${log.weather})';
        } else {
          locWeather = '(${log.weather})';
        }
      }

      return [
        log.driveNumber.toString(),
        dateStr,
        timeStr,
        log.dayMinutes.toString(),
        log.nightMinutes.toString(),
        locWeather.isEmpty ? '-' : locWeather,
        if (!isOfflineMode) log.supervisorName,
      ];
    }).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
      cellAlignment: pw.Alignment.centerLeft,
      columnWidths: {
        0: const pw.FlexColumnWidth(1),
        1: const pw.FlexColumnWidth(3),
        2: const pw.FlexColumnWidth(3),
        3: const pw.FlexColumnWidth(2),
        4: const pw.FlexColumnWidth(2),
        5: const pw.FlexColumnWidth(5),
        if (!isOfflineMode) 6: const pw.FlexColumnWidth(3),
      },
    );
  }
}
