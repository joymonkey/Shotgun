import 'dart:typed_data';
import 'package:flutter/material.dart' hide Page;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../config/app_config.dart';
import '../config/road_type_options.dart';
import '../config/state_rules.dart';
import '../config/weather_options.dart';
import '../models/drive_log.dart';
import '../models/learner_profile.dart';
import '../models/supervisor_profile.dart';

class PdfExportService {
  /// Normalizes common Unicode punctuation (em/en-dashes, smart quotes, bullets,
  /// narrow non-breaking spaces) to Latin-1/ASCII so built-in offline PDF fonts
  /// never render missing-glyph boxes.
  static String sanitizePdfText(String input) {
    return input
        .replaceAll('\u2014', '-') // em-dash
        .replaceAll('\u2013', '-') // en-dash
        .replaceAll('\u2022', '|') // bullet
        .replaceAll('\u2018', "'")
        .replaceAll('\u2019', "'")
        .replaceAll('\u201C', '"')
        .replaceAll('\u201D', '"')
        .replaceAll('\u202F', ' ')
        .replaceAll('\u00A0', ' ');
  }

  static String _weatherDisplay(String weatherId) {
    if (weatherId.isEmpty) return '';
    final match = weatherOptions.where((w) => w.id == weatherId);
    return match.isNotEmpty ? match.first.label : weatherId;
  }

  /// Generates the US-Letter (`8.5" x 11"`) printable driving log PDF bytes.
  /// Pure byte builder so it can also be unit-tested headlessly.
  static Future<Uint8List> buildPdfBytes({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    StateRules? stateRules,
    List<SupervisorProfile> supervisors = const [],
  }) async {
    final pdf = pw.Document();
    final sortedLogs = List<DriveLog>.from(logs)
      ..sort((a, b) => a.startTime.compareTo(b.startTime));

    final supervisorInitialsById = <String, String>{
      for (final s in supervisors)
        if (s.initials.trim().isNotEmpty)
          s.supervisorId: s.initials.trim().toUpperCase(),
    };
    final supervisorInitialsByName = <String, String>{
      for (final s in supervisors)
        if (s.initials.trim().isNotEmpty)
          s.name.trim().toLowerCase(): s.initials.trim().toUpperCase(),
    };

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.letter,
        margin: const pw.EdgeInsets.fromLTRB(32, 32, 32, 36),
        footer: (pw.Context ctx) => pw.Container(
          margin: const pw.EdgeInsets.only(top: 10),
          padding: const pw.EdgeInsets.only(top: 6),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              top: pw.BorderSide(color: PdfColors.grey400, width: 0.5),
            ),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Generated with ${AppConfig.fullName} (Independent practice record - verify current forms with your state DMV/RMV)',
                style: const pw.TextStyle(
                  fontSize: 7.5,
                  color: PdfColors.grey700,
                ),
              ),
              pw.Text(
                'Page ${ctx.pageNumber} of ${ctx.pagesCount}',
                style: const pw.TextStyle(
                  fontSize: 8,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
        ),
        build: (pw.Context pdfContext) {
          return [
            _buildHeader(learner, stateRules),
            pw.SizedBox(height: 12),
            _buildSummaryTable(learner, sortedLogs.length, stateRules),
            pw.SizedBox(height: 14),
            _buildLogsTable(
              sortedLogs,
              supervisorInitialsById,
              supervisorInitialsByName,
            ),
            pw.SizedBox(height: 18),
            _buildCertificationBlock(stateRules),
          ];
        },
      ),
    );

    return pdf.save();
  }

  static Future<void> exportLogsToPdf({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    required BuildContext context,
    StateRules? stateRules,
    List<SupervisorProfile> supervisors = const [],
    bool isOfflineMode = false,
  }) async {
    final bytes = await buildPdfBytes(
      learner: learner,
      logs: logs,
      stateRules: stateRules,
      supervisors: supervisors,
    );

    await Printing.layoutPdf(
      format: PdfPageFormat.letter,
      onLayout: (PdfPageFormat _) async => bytes,
      name: '${learner.name.trim().replaceAll(' ', '_')}_Supervised_Driving_Log',
    );
  }

  static pw.Widget _buildHeader(LearnerProfile learner, StateRules? rules) {
    final stateSubtitle = rules != null
        ? '${rules.stateName} (${rules.stateCode}) - Supervised Behind-the-Wheel Practice Log'
        : 'Supervised Behind-the-Wheel Practice Log';
    final permitDateStr = learner.permitIssueDate != null
        ? sanitizePdfText(DateFormat.yMMMd().format(learner.permitIssueDate!))
        : '____ / ____ / ________';

    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 10),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: PdfColors.black, width: 1.2),
        ),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'SUPERVISED DRIVING LOG',
                    style: pw.TextStyle(
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    stateSubtitle,
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey800,
                    ),
                  ),
                ],
              ),
              pw.Text(
                sanitizePdfText(
                  'Printed: ${DateFormat.yMMMd().format(DateTime.now())}',
                ),
                style: const pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey700,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 10),
          pw.Row(
            children: [
              pw.Expanded(
                flex: 4,
                child: _infoField(
                  'Learner Full Name',
                  sanitizePdfText(learner.name),
                ),
              ),
              pw.SizedBox(width: 12),
              pw.Expanded(
                flex: 3,
                child: _infoField('Learner Permit #', '________________________'),
              ),
              pw.SizedBox(width: 12),
              pw.Expanded(
                flex: 3,
                child: _infoField('Permit Issue Date', permitDateStr),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _infoField(String label, String value) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          label.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 7.5,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.grey700,
          ),
        ),
        pw.SizedBox(height: 2),
        pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 10.5,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
      ],
    );
  }

  static pw.Widget _buildSummaryTable(
    LearnerProfile learner,
    int sessionCount,
    StateRules? rules,
  ) {
    final totalDayHours = (learner.totalDayMinutes / 60).toStringAsFixed(1);
    final totalNightHours = (learner.totalNightMinutes / 60).toStringAsFixed(1);
    final totalHours =
        ((learner.totalDayMinutes + learner.totalNightMinutes) / 60)
            .toStringAsFixed(1);

    final totalTargetSuffix =
        (rules != null && rules.totalHoursRequired > 0)
            ? ' / ${rules.totalHoursRequired} hrs req.'
            : '';
    final nightTargetSuffix =
        (rules != null && rules.nightHoursRequired > 0)
            ? ' / ${rules.nightHoursRequired} hrs req.'
            : '';

    return pw.TableHelper.fromTextArray(
      headers: const [
        'Total Sessions',
        'Daytime Hours',
        'Nighttime Hours',
        'Total Supervised Hours',
      ],
      data: [
        [
          '$sessionCount ${sessionCount == 1 ? 'drive' : 'drives'}',
          '$totalDayHours hrs',
          '$totalNightHours hrs$nightTargetSuffix',
          '$totalHours hrs$totalTargetSuffix',
        ],
      ],
      headerStyle: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold),
      cellStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
      cellAlignment: pw.Alignment.center,
      cellPadding: const pw.EdgeInsets.symmetric(vertical: 5, horizontal: 6),
    );
  }

  static pw.Widget _buildLogsTable(
    List<DriveLog> logs,
    Map<String, String> initialsById,
    Map<String, String> initialsByName,
  ) {
    const headers = [
      '#',
      'Date',
      'Start',
      'Day',
      'Night',
      'Road Types, Route & Conditions',
      'Supervising Driver',
      'Initials',
    ];

    final data = logs.map((log) {
      final dateStr = DateFormat('MM/dd/yyyy').format(log.startTime);
      final timeStr = sanitizePdfText(DateFormat.jm().format(log.startTime));

      final List<String> conditionParts = [];
      final roadStr = formatRoadTypes(log.roadTypes);
      if (roadStr.isNotEmpty) conditionParts.add(roadStr);
      if (log.location.trim().isNotEmpty) {
        conditionParts.add(sanitizePdfText(log.location.trim()));
      }
      final weatherStr = _weatherDisplay(log.weather);
      if (weatherStr.isNotEmpty) conditionParts.add(weatherStr);

      final initials = initialsById[log.supervisorUid] ??
          initialsByName[log.supervisorName.trim().toLowerCase()] ??
          // Supervisor from a merged backup (not a local profile): derive
          // initials from the name stored on the drive.
          SupervisorProfile(
            supervisorId: '',
            name: log.supervisorName,
            createdTimestamp: DateTime.now(),
          ).displayInitials;

      return [
        log.driveNumber.toString(),
        dateStr,
        timeStr,
        log.dayMinutes > 0 ? '${log.dayMinutes}m' : '-',
        log.nightMinutes > 0 ? '${log.nightMinutes}m' : '-',
        conditionParts.isEmpty
            ? '-'
            : sanitizePdfText(conditionParts.join(' | ')),
        log.supervisorName.trim().isEmpty
            ? 'Supervisor'
            : sanitizePdfText(log.supervisorName),
        sanitizePdfText(initials),
      ];
    }).toList();

    return pw.TableHelper.fromTextArray(
      headers: headers,
      data: data,
      headerStyle: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold),
      cellStyle: const pw.TextStyle(fontSize: 8.5),
      headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      rowDecoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
        ),
      ),
      cellPadding: const pw.EdgeInsets.symmetric(vertical: 4.5, horizontal: 5),
      cellAlignments: {
        0: pw.Alignment.center,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.centerLeft,
        3: pw.Alignment.centerRight,
        4: pw.Alignment.centerRight,
        5: pw.Alignment.centerLeft,
        6: pw.Alignment.centerLeft,
        7: pw.Alignment.center,
      },
      columnWidths: {
        0: const pw.FixedColumnWidth(22),
        1: const pw.FixedColumnWidth(58),
        2: const pw.FixedColumnWidth(50),
        3: const pw.FixedColumnWidth(34),
        4: const pw.FixedColumnWidth(36),
        5: const pw.FlexColumnWidth(3.2),
        6: const pw.FlexColumnWidth(1.6),
        7: const pw.FixedColumnWidth(44),
      },
    );
  }

  static pw.Widget _buildCertificationBlock(StateRules? rules) {
    final stateName = rules?.stateName ?? 'state';

    return pw.Wrap(
      children: [
        pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey600, width: 0.8),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'PARENT / LEGAL GUARDIAN CERTIFICATION',
                style: pw.TextStyle(
                  fontSize: 9.5,
                  fontWeight: pw.FontWeight.bold,
                  letterSpacing: 0.4,
                ),
              ),
              pw.SizedBox(height: 5),
              pw.Text(
                'I hereby certify under penalty of perjury that I am the parent, legal guardian, or authorized licensed supervising adult of the learner named above, and that the supervised behind-the-wheel driving hours recorded in this log are true, accurate, and completed in accordance with $stateName motor vehicle licensing requirements.',
                style: const pw.TextStyle(fontSize: 8.5, lineSpacing: 1.5),
              ),
              pw.SizedBox(height: 18),
              pw.Row(
                children: [
                  pw.Expanded(
                    flex: 3,
                    child: _signatureLine('Parent / Guardian Printed Name'),
                  ),
                  pw.SizedBox(width: 16),
                  pw.Expanded(
                    flex: 2,
                    child: _signatureLine('Relationship to Learner'),
                  ),
                  pw.SizedBox(width: 16),
                  pw.Expanded(
                    flex: 3,
                    child: _signatureLine('Driver\'s License # & State'),
                  ),
                ],
              ),
              pw.SizedBox(height: 20),
              pw.Row(
                children: [
                  pw.Expanded(
                    flex: 5,
                    child: _signatureLine('Parent / Legal Guardian Signature'),
                  ),
                  pw.SizedBox(width: 16),
                  pw.Expanded(
                    flex: 2,
                    child: _signatureLine('Date Signed'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  static pw.Widget _signatureLine(String label) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          height: 14,
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(color: PdfColors.black, width: 0.7),
            ),
          ),
        ),
        pw.SizedBox(height: 3),
        pw.Text(
          label,
          style: const pw.TextStyle(fontSize: 7.5, color: PdfColors.grey800),
        ),
      ],
    );
  }
}
