import 'dart:ui' show Locale;
import 'license_path_es.dart';
import 'license_path_fr.dart';
import 'license_path_pt.dart';

/// One stage on a state's path from learner's permit to a full license.
class LicenseStep {
  final String title;
  final String summary;
  final List<String> details;

  const LicenseStep({
    required this.title,
    required this.summary,
    this.details = const [],
  });
}

/// A state's licensing path. [holdingMonths] is the minimum permit-hold
/// period before the road test (0 = none / unknown).
class LicensePath {
  final int holdingMonths;
  final List<LicenseStep> steps;

  const LicensePath({required this.holdingMonths, required this.steps});

  /// Index of the step that covers "practice hours" (shown with live progress).
  static const int practiceIndex = 1;
}

const LicensePath massachusettsPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 16 with parental consent. Pass the written exam.',
      details: [
        'Bring proof of age, signature, and Massachusetts residency.',
        'Pass the vision screening and the 25-question exam.',
        'A parent or guardian must attend a 2-hour parent class.',
        'Complete a certified Driver\'s Ed program.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '40 supervised hours and a 6-month permit hold.',
      details: [
        'At least 6 of the hours should be at night.',
        'Your supervisor must be 21+ with a license held for 1+ year.',
        'No driving from 12:00 am to 5:00 am without a parent or guardian.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book the RMV road test once hours and hold period are met.',
      details: [
        'The learner must be at least 16½.',
        'Bring the signed driving log and certification from your parent.',
      ],
    ),
    LicenseStep(
      title: 'Junior Operator License',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'No driving from 12:30 am to 5:00 am without a parent or guardian.',
        'For the first 6 months, no passengers under 18 (other than '
            'immediate family) unless a licensed driver 21+ is along.',
        'Tougher penalties for speeding and other violations.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Converts automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath californiaPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 15½+ with Driver\'s Ed and parental consent.',
      details: [
        'Complete or enroll in a DMV-approved Driver\'s Ed course.',
        'Pass the knowledge and vision tests at the DMV.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and a 6-month permit hold.',
      details: [
        'Complete 6 hours of professional behind-the-wheel training.',
        'Supervisor must be a parent/guardian or licensed California driver 25+.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book the DMV behind-the-wheel test at 16+.',
      details: [
        'Bring proof of 50 supervised hours, 6-month hold, and driver training.',
      ],
    ),
    LicenseStep(
      title: 'Provisional license',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'First 12 months: no driving 11:00 pm to 5:00 am.',
        'First 12 months: no passengers under 20 without a licensed adult 25+.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath texasPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Learner license',
      summary: 'Apply at 15+ after finishing Driver\'s Ed classroom hours.',
      details: [
        'Pass the DPS knowledge and vision exams.',
        'Bring parent/guardian consent and Texas residency documents.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '30 supervised hours (10 at night) and a 6-month hold.',
      details: [
        'Includes 14 hours of behind-the-wheel Driver\'s Ed instruction.',
        'Supervisor must be 21+ with a valid license held for 1+ year.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Complete the ITTD program and pass the driving test at 16+.',
      details: [
        'Watch the Impact Texas Teen Drivers (ITTD) video within 90 days of the test.',
        'Bring your completed 30-hour practice log.',
      ],
    ),
    LicenseStep(
      title: 'Provisional license',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'No driving 12:00 am to 5:00 am (except work, school, or emergency).',
        'Max 1 non-family passenger under 21.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Converts at 18.',
    ),
  ],
);

const LicensePath floridaPath = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: "Learner's license",
      summary: 'Apply at 15+ after completing the TLSAE course.',
      details: [
        'Complete the 4-hour Traffic Law & Substance Abuse Education course.',
        'Pass the Class E knowledge and vision exams.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and a 12-month permit hold.',
      details: [
        'First 3 months: daylight hours only; then until 10:00 pm.',
        'Supervisor must be a licensed driver 21+ in the front passenger seat.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Take the driving skills test at 16+ once eligible.',
      details: [
        'Bring parent/guardian certification of 50 supervised hours.',
      ],
    ),
    LicenseStep(
      title: 'Intermediate license',
      summary: 'Curfew restrictions apply for ages 16 and 17.',
      details: [
        'Age 16: no driving 11:00 pm to 6:00 am without a licensed adult 21+ (or work).',
        'Age 17: no driving 1:00 am to 5:00 am without a licensed adult 21+ (or work).',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath newYorkPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Learner permit',
      summary: 'Apply at 16+ with parental consent and pass the written test.',
      details: [
        'Pass the DMV written and vision exams.',
        'Regional practice time/curfew rules apply in NYC and Long Island.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (15 at night) and a 6-month permit hold.',
      details: [
        'Complete the 5-hour pre-licensing course (or Driver\'s Ed).',
        'Parent/guardian certifies hours on Form MV-262.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book the NYSDMV road test once hold and hours are met.',
      details: [
        'Bring your permit, 5-hour course certificate, and signed MV-262.',
      ],
    ),
    LicenseStep(
      title: 'Junior license (DJ)',
      summary: 'Restricted license for drivers under 18.',
      details: [
        'Max 1 passenger under 21 (excluding immediate family).',
        'Regional nighttime limits apply in Upstate NY, Long Island, and NYC.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Converts to Class D at 18 (or 17 with approved Driver\'s Ed).',
    ),
  ],
);

const LicensePath pennsylvaniaPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 16+ with a physical exam (DL-180) and parent consent.',
      details: [
        'Pass the PennDOT knowledge and vision tests.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '65 supervised hours (10 night, 5 inclement weather) over 6 months.',
      details: [
        'Includes 5 hours of bad-weather driving.',
        'Supervisor must be 21+ (or parent, guardian, or spouse 18+).',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Schedule the PennDOT road test after 6 months and 65 hours.',
      details: [
        'Bring parent/guardian certification of all 65 hours.',
      ],
    ),
    LicenseStep(
      title: 'Junior license',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'No driving 11:00 pm to 5:00 am (except work or volunteer service).',
        'First 6 months: max 1 non-family passenger under 18; max 3 thereafter.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Upgrades at 18 (or 17½ with Driver\'s Ed and a clean record).',
    ),
  ],
);

const LicensePath illinoisPath = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Instruction permit',
      summary: 'Apply at 15+ while enrolled in an approved Driver\'s Ed course.',
      details: [
        'Pass the Secretary of State written and vision exams.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and a 9-month permit hold.',
      details: [
        'Supervisor must be 21+ with a license held for 1+ year.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Take the driving test at 16+ after Driver\'s Ed and 9-month hold.',
      details: [
        'Bring your 50-hour signed log and Driver\'s Ed completion certificate.',
      ],
    ),
    LicenseStep(
      title: 'Initial licensing phase',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'Curfew: Sun–Thu 10:00 pm–6:00 am; Fri–Sat 11:00 pm–6:00 am.',
        'First 12 months: max 1 non-family passenger under 20.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath ohioPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Temporary permit (TIPIC)',
      summary: 'Apply at 15½+ with parental consent and pass the knowledge test.',
      details: [
        'Pass the BMV knowledge and vision screenings.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and a 6-month permit hold.',
      details: [
        'Complete Driver\'s Ed (24 hrs classroom, 8 hrs behind-the-wheel).',
        'Parent/guardian must sign a notarized 50-hour affidavit.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Pass the BMV driving and maneuverability tests at 16+.',
      details: [
        'Bring Driver\'s Ed certificate and notarized 50-hour affidavit.',
      ],
    ),
    LicenseStep(
      title: 'Probationary license',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'First 12 months: no driving 12:00 am–6:00 am and max 1 non-family passenger.',
        'After 12 months until 18: no driving 1:00 am–5:00 am without a parent.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath newJerseyPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 16+ through a driving school (or at 17+ at MVC).',
      details: [
        'Pass the MVC knowledge and vision tests.',
        'At 16, requires 6 hours of behind-the-wheel driving school instruction.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and 6+ months of practice.',
      details: [
        'Must be at least 17 before taking the road test.',
        'Supervisor must be 21+ with a NJ license held for 3+ years.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Pass the MVC road test at 17+ with your 50-hour certification.',
      details: [
        'Test vehicle must have a center-accessible parking brake or foot brake.',
      ],
    ),
    LicenseStep(
      title: 'Probationary license',
      summary: 'Restricted for 1 year; display red GDL decals on plates.',
      details: [
        'No driving 11:01 pm to 5:00 am.',
        'Max 1 non-household passenger unless accompanied by a parent/guardian.',
      ],
    ),
    LicenseStep(
      title: 'Basic (full) license',
      summary: 'Upgrade at MVC after 1 year of probationary driving (at 18+).',
    ),
  ],
);

const LicensePath northCarolinaPath = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: 'Level 1 Learner Permit',
      summary: 'Apply at 15+ after completing an approved Driver\'s Ed course.',
      details: [
        'Pass the DMV written, traffic signs, and vision tests.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '60 supervised hours (10 at night) and a 9-month permit hold.',
      details: [
        'First 6 months: drive between 5:00 am and 9:00 pm only.',
        'After 6 months: drive anytime with a qualified supervising driver.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Pass the DMV driving test at 16+ to earn Level 2.',
      details: [
        'Bring your signed 60-hour driving log.',
      ],
    ),
    LicenseStep(
      title: 'Level 2 Provisional',
      summary: 'Unsupervised driving with curfew and passenger limits.',
      details: [
        'No driving 9:00 pm to 5:00 am (unless work or volunteer service).',
        'Max 1 passenger under 21 (other than immediate family).',
      ],
    ),
    LicenseStep(
      title: 'Level 3 Full Provisional',
      summary: 'Eligible after 6 months violation-free + 12 extra hours (or at 18).',
    ),
  ],
);

const LicensePath virginiaPath = LicensePath(
  holdingMonths: 9,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 15½+ with parental consent and pass the knowledge exam.',
      details: [
        'Pass the two-part signs/knowledge exam and vision test.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '45 supervised hours (15 at night) and a 9-month permit hold.',
      details: [
        'Complete Driver\'s Ed (including 7 periods of behind-the-wheel training).',
        'Supervisor must be 21+ (or licensed family member 18+).',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Complete the behind-the-wheel test at 16 yrs 3 mos+.',
      details: [
        'Bring parent certification of 45 hours and Driver\'s Ed completion.',
      ],
    ),
    LicenseStep(
      title: 'Provisional license',
      summary: 'A restricted license for drivers under 18.',
      details: [
        'No driving 12:00 am to 4:00 am (with work/school exceptions).',
        'First year: max 1 non-family passenger under 21 (max 3 thereafter until 18).',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath newHampshirePath = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: 'Practice eligibility',
      summary: 'NH does not issue a learner\'s permit; practice starts at 15½+.',
      details: [
        'Must be accompanied by a licensed adult 25+ in the front passenger seat.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '40 supervised hours (10 at night) plus approved Driver\'s Ed.',
      details: [
        'Driver\'s Ed includes 30 hrs classroom, 10 hrs driving, 6 hrs observation.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Apply for a Youth Operator license at 16+ after Driver\'s Ed.',
      details: [
        'Pass DMV written, vision, and road tests; bring 40-hour log.',
      ],
    ),
    LicenseStep(
      title: 'Youth Operator License',
      summary: 'Restricted license for drivers under 21.',
      details: [
        'Under 18: no driving 1:00 am to 4:00 am.',
        'First 6 months: max 1 non-family passenger under 25 without an adult 25+.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Curfew/passenger limits end at 18; Youth Operator status ends at 21.',
    ),
  ],
);

const LicensePath connecticutPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 16+ with parental consent and pass the 25-question test.',
      details: [
        'Pass the DMV knowledge and vision exams.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '40 supervised hours (or 30 with commercial Driver\'s Ed) over 6 months.',
      details: [
        'Hold period is 4 months if enrolled in commercial/school Driver\'s Ed.',
        'Complete the 8-hour Safe Driving course (includes 2-hr parent session).',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book the DMV road test once hours, hold, and Safe Driving are met.',
      details: [
        'Bring signed practice log and Safe Driving certificate.',
      ],
    ),
    LicenseStep(
      title: 'Restricted license',
      summary: 'Strict passenger & curfew rules for 16–17 year olds.',
      details: [
        'No driving 11:00 pm to 5:00 am.',
        'First 6 months: parent/instructor only; months 6–12: immediate family only.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift automatically when the driver turns 18.',
    ),
  ],
);

const LicensePath rhodeIslandPath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: 'Limited Instructional Permit',
      summary: 'Apply at 16+ after completing the 33-hour Driver\'s Ed course.',
      details: [
        'Pass the DMV knowledge and vision tests.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '50 supervised hours (10 at night) and a 6-month permit hold.',
      details: [
        'Supervisor must be 21+ with a valid license held for 5+ years.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Pass the DMV road test at 16½+ with a notarized 50-hour log.',
      details: [
        'Driving log affidavit must be signed by parent/guardian and notarized.',
      ],
    ),
    LicenseStep(
      title: 'Limited Provisional License',
      summary: 'Restricted license for 12 months (or until 18).',
      details: [
        'No driving 1:00 am to 5:00 am (except work or volunteer fire/rescue).',
        'Max 1 non-family passenger under 21.',
      ],
    ),
    LicenseStep(
      title: 'Full Operator\'s License',
      summary: 'Eligible after 12 months violation-free (at 17½+) or at 18.',
    ),
  ],
);

const LicensePath mainePath = LicensePath(
  holdingMonths: 6,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 15+ after completing an approved Driver\'s Ed course.',
      details: [
        'Pass the BMV written and vision exams.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '70 supervised hours (10 at night) and a 6-month permit hold.',
      details: [
        'Supervisor must be 20+ with a valid license held for 2+ years.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book the BMV road test at 16+ once 70 hours and 6 months are met.',
      details: [
        'Bring your signed 70-hour driving log.',
      ],
    ),
    LicenseStep(
      title: 'Intermediate license',
      summary: 'Restricted for the first 270 days (or until 18).',
      details: [
        'No driving 12:00 am to 5:00 am.',
        'No non-family passengers under 20 unless accompanied by an adult 20+.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift after 270 days (or at 18).',
    ),
  ],
);

const LicensePath vermontPath = LicensePath(
  holdingMonths: 12,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at 15+ with parental consent and pass the written test.',
      details: [
        'Pass the DMV knowledge and vision exams.',
      ],
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: '40 supervised hours (10 at night) and a 12-month permit hold.',
      details: [
        'Complete an approved Driver\'s Ed course.',
        'Supervisor must be a parent/guardian, instructor, or licensed adult 25+.',
      ],
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Pass the DMV road test at 16+ after the 1-year hold.',
      details: [
        'Bring Driver\'s Ed certificate and signed 40-hour log.',
      ],
    ),
    LicenseStep(
      title: 'Junior Operator License',
      summary: 'Restricted license for drivers under 18.',
      details: [
        'First 3 months: drive alone or with parent/instructor only.',
        'Months 3–6: immediate family only; full passenger privileges after 6 months.',
      ],
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Converts at 18 (with clean driving record requirements).',
    ),
  ],
);

/// Used for states that don't have a state-specific path yet.
const LicensePath genericPath = LicensePath(
  holdingMonths: 0,
  steps: [
    LicenseStep(
      title: "Learner's permit",
      summary: 'Apply at your state DMV and pass the knowledge exam.',
    ),
    LicenseStep(
      title: 'Supervised practice',
      summary: 'Log the required hours with a licensed supervisor.',
    ),
    LicenseStep(
      title: 'Road test',
      summary: 'Book your state\'s driving test once you are eligible.',
    ),
    LicenseStep(
      title: 'Provisional license',
      summary: 'Most states issue a restricted license to drivers under 18.',
    ),
    LicenseStep(
      title: 'Full license',
      summary: 'Restrictions lift with age or time. Check your state rules.',
    ),
  ],
);

const Map<String, LicensePath> licensePaths = {
  'CA': californiaPath,
  'CT': connecticutPath,
  'FL': floridaPath,
  'IL': illinoisPath,
  'MA': massachusettsPath,
  'ME': mainePath,
  'NC': northCarolinaPath,
  'NH': newHampshirePath,
  'NJ': newJerseyPath,
  'NY': newYorkPath,
  'OH': ohioPath,
  'PA': pennsylvaniaPath,
  'RI': rhodeIslandPath,
  'TX': texasPath,
  'VT': vermontPath,
  'VA': virginiaPath,
};

LicensePath licensePathFor(String stateCode, {Locale? locale}) {
  switch (locale?.languageCode) {
    case 'es':
      return licensePathsEs[stateCode] ?? genericPathEs;
    case 'pt':
      return licensePathsPt[stateCode] ?? genericPathPt;
    case 'fr':
      return licensePathsFr[stateCode] ?? genericPathFr;
    default:
      return licensePaths[stateCode] ?? genericPath;
  }
}

bool hasStateSpecificPath(String stateCode) =>
    licensePaths.containsKey(stateCode);
