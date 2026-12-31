import 'dart:math' as math;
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
import '../utils/time_utils.dart';

class PdfDisplayRow {
  final DriveLog log;
  final int dayMinutes;
  final int nightMinutes;

  const PdfDisplayRow({
    required this.log,
    required this.dayMinutes,
    required this.nightMinutes,
  });

  int get totalMinutes => dayMinutes + nightMinutes;
}

class PdfDisplaySummary {
  final List<PdfDisplayRow> rows;
  final int totalDayMinutes;
  final int totalNightMinutes;

  const PdfDisplaySummary({
    required this.rows,
    required this.totalDayMinutes,
    required this.totalNightMinutes,
  });

  int get totalMinutes => totalDayMinutes + totalNightMinutes;
}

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

  /// Rounds any legacy non-15-minute row up to quarter-hour blocks and sums
  /// the displayed rows so the PDF summary table matches the log table exactly.
  static PdfDisplaySummary computePdfDisplayRows(List<DriveLog> sortedLogs) {
    final rows = <PdfDisplayRow>[];
    int sumDay = 0;
    int sumNight = 0;

    for (final log in sortedLogs) {
      final split = TimeUtils.roundLegacySplitToQuarterHours(
        dayMinutes: log.dayMinutes,
        nightMinutes: log.nightMinutes,
      );
      rows.add(
        PdfDisplayRow(
          log: log,
          dayMinutes: split.dayMinutes,
          nightMinutes: split.nightMinutes,
        ),
      );
      sumDay += split.dayMinutes;
      sumNight += split.nightMinutes;
    }

    return PdfDisplaySummary(
      rows: rows,
      totalDayMinutes: sumDay,
      totalNightMinutes: sumNight,
    );
  }

  /// Generates the US-Letter (`8.5" x 11"`) printable driving log PDF bytes.
  /// Pure byte builder so it can also be unit-tested headlessly.
  static Future<Uint8List> buildPdfBytes({
    required LearnerProfile learner,
    required List<DriveLog> logs,
    StateRules? stateRules,
    List<SupervisorProfile> supervisors = const [],
    bool? includeInitialsColumn,
  }) async {
    final pdf = pw.Document();
    final sortedLogs = List<DriveLog>.from(logs)
      ..sort((a, b) => a.startTime.compareTo(b.startTime));
    final displaySummary = computePdfDisplayRows(sortedLogs);
    final showInitials =
        includeInitialsColumn ?? stateRules?.requiresPerDriveInitials ?? false;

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
            _buildSummaryTable(displaySummary, stateRules),
            pw.SizedBox(height: 14),
            _buildLogsTable(
              displaySummary.rows,
              includeInitialsColumn: showInitials,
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
    bool? includeInitialsColumn,
  }) async {
    final bytes = await buildPdfBytes(
      learner: learner,
      logs: logs,
      stateRules: stateRules,
      supervisors: supervisors,
      includeInitialsColumn: includeInitialsColumn,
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
              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  _buildPdfLogoMark(size: 36),
                  pw.SizedBox(width: 10),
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

  static pw.Widget _buildPdfLogoMark({double size = 36}) {
    return pw.CustomPaint(
      size: PdfPoint(size, size),
      painter: (PdfGraphics canvas, PdfPoint boxSize) {
        const cx = 512.0;
        const cy = 560.0;
        const ox = 512.0;
        const oy = 514.0;
        const baseSpan = 740.0;
        const bezelR = 286.0;
        const monoInnerR = 232.0;

        final minDim = math.min(boxSize.x, boxSize.y);
        final s = minDim / baseSpan;
        final outCx = boxSize.x / 2.0;
        final outCy = boxSize.y / 2.0;

        // PDF coordinates are Y-up, so negate (ny - oy) to keep pushers at top.
        PdfPoint mapPt(double nx, double ny) =>
            PdfPoint(outCx + (nx - ox) * s, outCy - (ny - oy) * s);

        List<PdfPoint> rotPts(
          List<PdfPoint> pts,
          double deg,
        ) {
          final rad = deg * math.pi / 180.0;
          final ca = math.cos(rad);
          final sa = math.sin(rad);
          return pts.map((p) {
            final dx = p.x - cx;
            final dy = p.y - cy;
            return PdfPoint(cx + dx * ca - dy * sa, cy + dx * sa + dy * ca);
          }).toList();
        }

        List<PdfPoint> roundedRectPts(
          double x,
          double y,
          double w,
          double h,
          double r, {
          double rotDeg = 0.0,
          int segs = 6,
        }) {
          final rx = math.min(r, math.min(w / 2.0, h / 2.0));
          final corners = [
            [x + w - rx, y + rx, -90.0, 0.0],
            [x + w - rx, y + h - rx, 0.0, 90.0],
            [x + rx, y + h - rx, 90.0, 180.0],
            [x + rx, y + rx, 180.0, 270.0],
          ];
          final pts = <PdfPoint>[];
          for (final c in corners) {
            for (var i = 0; i <= segs; i++) {
              final a = (c[2] + (c[3] - c[2]) * (i / segs)) * math.pi / 180.0;
              pts.add(PdfPoint(c[0] + rx * math.cos(a), c[1] + rx * math.sin(a)));
            }
          }
          return rotDeg == 0.0 ? pts : rotPts(pts, rotDeg);
        }

        void fillPoly(List<PdfPoint> pts, PdfColor color) {
          if (pts.length < 3) return;
          canvas.setFillColor(color);
          final p0 = mapPt(pts.first.x, pts.first.y);
          canvas.moveTo(p0.x, p0.y);
          for (var i = 1; i < pts.length; i++) {
            final p = mapPt(pts[i].x, pts[i].y);
            canvas.lineTo(p.x, p.y);
          }
          canvas.closePath();
          canvas.fillPath();
        }

        void strokePoly(List<PdfPoint> pts, PdfColor color, double strokeW) {
          if (pts.length < 3) return;
          canvas
            ..setStrokeColor(color)
            ..setLineWidth(strokeW * s)
            ..setLineJoin(PdfLineJoin.round);
          final p0 = mapPt(pts.first.x, pts.first.y);
          canvas.moveTo(p0.x, p0.y);
          for (var i = 1; i < pts.length; i++) {
            final p = mapPt(pts[i].x, pts[i].y);
            canvas.lineTo(p.x, p.y);
          }
          canvas.closePath();
          canvas.strokePath();
        }

        List<PdfPoint> clipPoly(List<PdfPoint> subject, List<PdfPoint> clipper) {
          bool inside(PdfPoint p, PdfPoint a, PdfPoint b) {
            return (b.x - a.x) * (p.y - a.y) - (b.y - a.y) * (p.x - a.x) >= -1e-9;
          }

          PdfPoint intersect(PdfPoint p1, PdfPoint p2, PdfPoint a, PdfPoint b) {
            final denom =
                (p1.x - p2.x) * (a.y - b.y) - (p1.y - p2.y) * (a.x - b.x);
            if (denom.abs() < 1e-12) return p2;
            final t = ((p1.x - a.x) * (a.y - b.y) - (p1.y - a.y) * (a.x - b.x)) /
                denom;
            return PdfPoint(p1.x + t * (p2.x - p1.x), p1.y + t * (p2.y - p1.y));
          }

          var output = List<PdfPoint>.from(subject);
          for (var i = 0; i < clipper.length; i++) {
            if (output.isEmpty) break;
            final a = clipper[i];
            final b = clipper[(i + 1) % clipper.length];
            final input = output;
            output = <PdfPoint>[];
            var prev = input.last;
            for (final curr in input) {
              if (inside(curr, a, b)) {
                if (!inside(prev, a, b)) {
                  output.add(intersect(prev, curr, a, b));
                }
                output.add(curr);
              } else if (inside(prev, a, b)) {
                output.add(intersect(prev, curr, a, b));
              }
              prev = curr;
            }
          }
          return output;
        }

        PdfPoint cubic(
          PdfPoint p0,
          PdfPoint p1,
          PdfPoint p2,
          PdfPoint p3,
          double t,
        ) {
          final u = 1.0 - t;
          return PdfPoint(
            u * u * u * p0.x +
                3 * u * u * t * p1.x +
                3 * u * t * t * p2.x +
                t * t * t * p3.x,
            u * u * u * p0.y +
                3 * u * u * t * p1.y +
                3 * u * t * t * p2.y +
                t * t * t * p3.y,
          );
        }

        PdfPoint cubicDeriv(
          PdfPoint p0,
          PdfPoint p1,
          PdfPoint p2,
          PdfPoint p3,
          double t,
        ) {
          final u = 1.0 - t;
          return PdfPoint(
            3 * u * u * (p1.x - p0.x) +
                6 * u * t * (p2.x - p1.x) +
                3 * t * t * (p3.x - p2.x),
            3 * u * u * (p1.y - p0.y) +
                6 * u * t * (p2.y - p1.y) +
                3 * t * t * (p3.y - p2.y),
          );
        }

        const ink = PdfColors.grey900;
        const paper = PdfColors.white;

        // 1. Three top pushers
        fillPoly(
          roundedRectPts(cx - 29, cy - bezelR - 52, 58, 70, 5, segs: 3),
          ink,
        );
        fillPoly(
          roundedRectPts(cx - 64, cy - bezelR - 106, 128, 62, 18, segs: 6),
          ink,
        );
        for (final angle in const [-42.0, 42.0]) {
          fillPoly(
            roundedRectPts(
              cx - 23,
              cy - bezelR - 44,
              46,
              62,
              5,
              rotDeg: angle,
              segs: 3,
            ),
            ink,
          );
          fillPoly(
            roundedRectPts(
              cx - 47,
              cy - bezelR - 88,
              94,
              52,
              15,
              rotDeg: angle,
              segs: 6,
            ),
            ink,
          );
        }

        // 2. Outer stopwatch ring & crisp white dial interior
        final dialCenter = mapPt(cx, cy);
        canvas
          ..setFillColor(ink)
          ..drawEllipse(dialCenter.x, dialCenter.y, bezelR * s, bezelR * s)
          ..fillPath()
          ..setFillColor(paper)
          ..drawEllipse(dialCenter.x, dialCenter.y, monoInnerR * s, monoInnerR * s)
          ..fillPath();

        // 3. Eight non-cardinal dial ticks (1, 2, 4, 5, 7, 8, 10, 11 o'clock)
        canvas
          ..setStrokeColor(ink)
          ..setLineWidth(15.5 * s)
          ..setLineCap(PdfLineCap.round);
        for (final deg in const [
          30.0,
          60.0,
          120.0,
          150.0,
          210.0,
          240.0,
          300.0,
          330.0,
        ]) {
          final rad = (deg - 90.0) * math.pi / 180.0;
          final p1 = mapPt(cx + 186.0 * math.cos(rad), cy + 186.0 * math.sin(rad));
          final p2 = mapPt(cx + 214.0 * math.cos(rad), cy + 214.0 * math.sin(rad));
          canvas
            ..drawLine(p1.x, p1.y, p2.x, p2.y)
            ..strokePath();
        }

        // 4. White-filled MUTCD diamond with bold outer ink stroke & inner hairline
        final diamondOuter = roundedRectPts(
          cx - 152,
          cy - 152,
          304,
          304,
          28,
          rotDeg: 45.0,
          segs: 6,
        );
        final diamondInner = roundedRectPts(
          cx - 134,
          cy - 134,
          268,
          268,
          19,
          rotDeg: 45.0,
          segs: 6,
        );
        final roadClip = roundedRectPts(
          cx - 129,
          cy - 129,
          258,
          258,
          15,
          rotDeg: 45.0,
          segs: 6,
        );
        final dashClip = roundedRectPts(
          cx - 121,
          cy - 121,
          242,
          242,
          13,
          rotDeg: 45.0,
          segs: 6,
        );

        fillPoly(diamondOuter, paper);
        strokePoly(diamondOuter, ink, 16.0);
        strokePoly(diamondInner, ink, 5.0);

        // 5. Constant-width 180°-symmetric S-curve highway clipped inside diamond
        const seg1 = [
          PdfPoint(cx - 42, cy + 168),
          PdfPoint(cx + 88, cy + 114),
          PdfPoint(cx + 80, cy + 32),
          PdfPoint(cx, cy),
        ];
        const seg2 = [
          PdfPoint(cx, cy),
          PdfPoint(cx - 80, cy - 32),
          PdfPoint(cx - 88, cy - 114),
          PdfPoint(cx + 42, cy - 168),
        ];

        PdfPoint evalPt(double u) => u <= 0.5
            ? cubic(seg1[0], seg1[1], seg1[2], seg1[3], u * 2.0)
            : cubic(seg2[0], seg2[1], seg2[2], seg2[3], (u - 0.5) * 2.0);
        PdfPoint evalDeriv(double u) => u <= 0.5
            ? cubicDeriv(seg1[0], seg1[1], seg1[2], seg1[3], u * 2.0)
            : cubicDeriv(seg2[0], seg2[1], seg2[2], seg2[3], (u - 0.5) * 2.0);

        const steps = 120;
        final curvePts = <PdfPoint>[];
        final curveNormals = <PdfPoint>[];
        final arc = <double>[0.0];
        for (var i = 0; i <= steps; i++) {
          final u = i / steps;
          final p = evalPt(u);
          final d = evalDeriv(u);
          final mag = math.sqrt(d.x * d.x + d.y * d.y);
          final tx = mag > 1e-9 ? d.x / mag : 0.0;
          final ty = mag > 1e-9 ? d.y / mag : -1.0;
          curvePts.add(p);
          curveNormals.add(PdfPoint(-ty, tx));
          if (i > 0) {
            final prev = curvePts[i - 1];
            final ddx = p.x - prev.x;
            final ddy = p.y - prev.y;
            arc.add(arc.last + math.sqrt(ddx * ddx + ddy * ddy));
          }
        }
        final totalLen = arc.last;

        const halfRoad = 37.0;
        final leftEdge = <PdfPoint>[];
        final rightEdge = <PdfPoint>[];
        for (var i = 0; i <= steps; i++) {
          final p = curvePts[i];
          final n = curveNormals[i];
          leftEdge.add(PdfPoint(p.x + n.x * halfRoad, p.y + n.y * halfRoad));
          rightEdge.add(PdfPoint(p.x - n.x * halfRoad, p.y - n.y * halfRoad));
        }
        final roadPoly = [...leftEdge, ...rightEdge.reversed];
        fillPoly(clipPoly(roadPoly, roadClip), ink);

        // 6. Six symmetric white center dashes clipped cleanly inside inset diamond
        (PdfPoint, PdfPoint) sampleAtS(double sVal) {
          final target = sVal.clamp(0.0, 1.0) * totalLen;
          for (var i = 1; i < arc.length; i++) {
            if (arc[i] >= target) {
              final span = arc[i] - arc[i - 1];
              final frac = span > 1e-9 ? (target - arc[i - 1]) / span : 0.0;
              final u = ((i - 1) + frac) / steps;
              final p = evalPt(u);
              final d = evalDeriv(u);
              final mag = math.sqrt(d.x * d.x + d.y * d.y);
              final tx = mag > 1e-9 ? d.x / mag : 0.0;
              final ty = mag > 1e-9 ? d.y / mag : -1.0;
              return (p, PdfPoint(-ty, tx));
            }
          }
          return (curvePts.last, curveNormals.last);
        }

        const halfDash = 4.5;
        for (final s0 in const [0.11, 0.25, 0.39, 0.53, 0.67, 0.81]) {
          final s1 = s0 + 0.08;
          final dLeft = <PdfPoint>[];
          final dRight = <PdfPoint>[];
          for (var k = 0; k <= 8; k++) {
            final (p, n) = sampleAtS(s0 + (s1 - s0) * (k / 8.0));
            dLeft.add(PdfPoint(p.x + n.x * halfDash, p.y + n.y * halfDash));
            dRight.add(PdfPoint(p.x - n.x * halfDash, p.y - n.y * halfDash));
          }
          fillPoly(clipPoly([...dLeft, ...dRight.reversed], dashClip), paper);
        }
      },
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
    PdfDisplaySummary summary,
    StateRules? rules,
  ) {
    final sessionCount = summary.rows.length;
    final totalDayHours =
        TimeUtils.formatQuarterHourFraction(summary.totalDayMinutes);
    final totalNightHours =
        TimeUtils.formatQuarterHourFraction(summary.totalNightMinutes);
    final totalHours =
        TimeUtils.formatQuarterHourFraction(summary.totalMinutes);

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

  /// Builds the column headers for the printable driving log table.
  /// Omits the sequential `#` column and optionally appends a blank write-in
  /// `Initials` column for states that require per-drive verification.
  static List<String> buildLogTableHeaders({
    required bool includeInitialsColumn,
  }) {
    return [
      'Date',
      'Start',
      'Day (hrs)',
      'Night (hrs)',
      'Road Types, Route & Conditions',
      'Supervising Driver',
      if (includeInitialsColumn) 'Initials',
    ];
  }

  /// Builds the row cells for the printable driving log table.
  /// When [includeInitialsColumn] is true, the trailing cell is left blank so
  /// the supervising adult can hand-write initials after printing.
  static List<List<String>> buildLogTableData(
    List<PdfDisplayRow> rows, {
    required bool includeInitialsColumn,
  }) {
    return rows.map((row) {
      final log = row.log;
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

      return [
        dateStr,
        timeStr,
        row.dayMinutes > 0
            ? TimeUtils.formatQuarterHourFraction(row.dayMinutes)
            : '-',
        row.nightMinutes > 0
            ? TimeUtils.formatQuarterHourFraction(row.nightMinutes)
            : '-',
        conditionParts.isEmpty
            ? '-'
            : sanitizePdfText(conditionParts.join(' | ')),
        log.supervisorName.trim().isEmpty
            ? 'Supervisor'
            : sanitizePdfText(log.supervisorName),
        if (includeInitialsColumn) '',
      ];
    }).toList();
  }

  static pw.Widget _buildLogsTable(
    List<PdfDisplayRow> rows, {
    required bool includeInitialsColumn,
  }) {
    final headers = buildLogTableHeaders(
      includeInitialsColumn: includeInitialsColumn,
    );
    final data = buildLogTableData(
      rows,
      includeInitialsColumn: includeInitialsColumn,
    );

    final cellAlignments = includeInitialsColumn
        ? {
            0: pw.Alignment.centerLeft,
            1: pw.Alignment.centerLeft,
            2: pw.Alignment.centerRight,
            3: pw.Alignment.centerRight,
            4: pw.Alignment.centerLeft,
            5: pw.Alignment.centerLeft,
            6: pw.Alignment.center,
          }
        : {
            0: pw.Alignment.centerLeft,
            1: pw.Alignment.centerLeft,
            2: pw.Alignment.centerRight,
            3: pw.Alignment.centerRight,
            4: pw.Alignment.centerLeft,
            5: pw.Alignment.centerLeft,
          };

    final columnWidths = includeInitialsColumn
        ? {
            0: const pw.FixedColumnWidth(58),
            1: const pw.FixedColumnWidth(50),
            2: const pw.FixedColumnWidth(44),
            3: const pw.FixedColumnWidth(44),
            4: const pw.FlexColumnWidth(3.1),
            5: const pw.FlexColumnWidth(1.5),
            6: const pw.FixedColumnWidth(48),
          }
        : {
            0: const pw.FixedColumnWidth(58),
            1: const pw.FixedColumnWidth(50),
            2: const pw.FixedColumnWidth(44),
            3: const pw.FixedColumnWidth(44),
            4: const pw.FlexColumnWidth(3.4),
            5: const pw.FlexColumnWidth(1.6),
          };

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
      cellAlignments: cellAlignments,
      columnWidths: columnWidths,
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
