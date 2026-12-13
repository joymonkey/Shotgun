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

const Map<String, LicensePath> licensePaths = {'MA': massachusettsPath};

LicensePath licensePathFor(String stateCode) =>
    licensePaths[stateCode] ?? genericPath;

bool hasStateSpecificPath(String stateCode) =>
    licensePaths.containsKey(stateCode);
