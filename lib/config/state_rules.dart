import 'dart:ui' show Locale;
import 'state_rules_es.dart';
import 'state_rules_fr.dart';
import 'state_rules_pt.dart';

class StateRules {
  final String stateCode;
  final String stateName;
  final int totalHoursRequired;
  final int nightHoursRequired;
  final bool hasWeatherRequirement;
  final bool requiresParentCourse;
  final bool requiresPerDriveInitials;
  final String notes;

  const StateRules({
    required this.stateCode,
    required this.stateName,
    required this.totalHoursRequired,
    required this.nightHoursRequired,
    required this.hasWeatherRequirement,
    required this.requiresParentCourse,
    this.requiresPerDriveInitials = false,
    required this.notes,
  });

  /// Suggested minimum night-driving coaching goal even when a state does not
  /// legally mandate a separate night-hour quota.
  int get recommendedNightHours =>
      nightHoursRequired > 0 ? nightHoursRequired : 6;

  /// Official .gov motor vehicle agency link (or official USA.gov state directory).
  String get officialAgencyUrl =>
      officialStateDmvUrls[stateCode] ??
      'https://www.usa.gov/state-motor-vehicle-services';

  /// Returns localized state notes for [locale], defaulting to English [notes].
  String localizedNotes(Locale locale) {
    switch (locale.languageCode) {
      case 'es':
        return stateNotesEs[stateCode] ?? notes;
      case 'pt':
        return stateNotesPt[stateCode] ?? notes;
      case 'fr':
        return stateNotesFr[stateCode] ?? notes;
      default:
        return notes;
    }
  }
}

const alRules = StateRules(
  stateCode: 'AL',
  stateName: 'Alabama',
  totalHoursRequired: 50,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Night hours recommended; 50-hour requirement can be waived with completion of approved Driver’s Ed.',
);

const akRules = StateRules(
  stateCode: 'AK',
  stateName: 'Alaska',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: true,
  requiresParentCourse: false,
  notes: '10 hours must include night or inclement weather driving.',
);

const azRules = StateRules(
  stateCode: 'AZ',
  stateName: 'Arizona',
  totalHoursRequired: 30,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Practice hours can be waived if completing a certified Driver\'s Ed program.',
);

const arRules = StateRules(
  stateCode: 'AR',
  stateName: 'Arkansas',
  totalHoursRequired: 0,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'No state-mandated minimum practice hours logged, though six-month permit hold is required.',
);

const caRules = StateRules(
  stateCode: 'CA',
  stateName: 'California',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Requires 6 hours of professional behind-the-wheel training in addition to parent hours.',
);

const coRules = StateRules(
  stateCode: 'CO',
  stateName: 'Colorado',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Requires 50 hours regardless of driver education status.',
);

const ctRules = StateRules(
  stateCode: 'CT',
  stateName: 'Connecticut',
  totalHoursRequired: 40,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '40 hours with home training, or 30 hours if enrolled in commercial driver instruction.',
);

const deRules = StateRules(
  stateCode: 'DE',
  stateName: 'Delaware',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Must complete 50 hours, supervised by a parent or sponsor.',
);

const dcRules = StateRules(
  stateCode: 'DC',
  stateName: 'District of Columbia',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Night hours strictly required prior to advancing to provisional license.',
);

const flRules = StateRules(
  stateCode: 'FL',
  stateName: 'Florida',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '12-month minimum permit hold required for teens under 18.',
);

const gaRules = StateRules(
  stateCode: 'GA',
  stateName: 'Georgia',
  totalHoursRequired: 40,
  nightHoursRequired: 6,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Known as Joshua’s Law requirement; 6 hours at night required.',
);

const hiRules = StateRules(
  stateCode: 'HI',
  stateName: 'Hawaii',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Requires behind-the-wheel completion certificate alongside logged hours.',
);

const idRules = StateRules(
  stateCode: 'ID',
  stateName: 'Idaho',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Must hold permit for 6 months minimum.',
);

const ilRules = StateRules(
  stateCode: 'IL',
  stateName: 'Illinois',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '50 hours required; permit must be held for 9 months minimum.',
);

const inRules = StateRules(
  stateCode: 'IN',
  stateName: 'Indiana',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '50 hours total required; 10 must be at night.',
);

const iaRules = StateRules(
  stateCode: 'IA',
  stateName: 'Iowa',
  totalHoursRequired: 20,
  nightHoursRequired: 2,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '20 total hours required (2 at night).',
);

const ksRules = StateRules(
  stateCode: 'KS',
  stateName: 'Kansas',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '25 hours required prior to restricted license at 15; 50 total for full privileges.',
);

const kyRules = StateRules(
  stateCode: 'KY',
  stateName: 'Kentucky',
  totalHoursRequired: 60,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Requires 60 supervised hours prior to road test.',
);

const laRules = StateRules(
  stateCode: 'LA',
  stateName: 'Louisiana',
  totalHoursRequired: 50,
  nightHoursRequired: 15,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'High night hour requirement (15 hours).',
);

const meRules = StateRules(
  stateCode: 'ME',
  stateName: 'Maine',
  totalHoursRequired: 70,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'One of the highest total hour requirements in the US (70 hours).',
);

const mdRules = StateRules(
  stateCode: 'MD',
  stateName: 'Maryland',
  totalHoursRequired: 60,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Requires official Rookie Driver practice log submission.',
);

const maRules = StateRules(
  stateCode: 'MA',
  stateName: 'Massachusetts',
  totalHoursRequired: 40,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: true,
  notes:
      '40 supervised hours in addition to certified Driver\'s Ed (reduced to 30 hours only if completing an extra RMV-approved Driver Skills Development Program). Mandatory 2-hour parent class and 6-month clean permit hold required. Night practice (6+ hrs) strongly recommended.',
);

const miRules = StateRules(
  stateCode: 'MI',
  stateName: 'Michigan',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Completed in two segments alongside driver education.',
);

const mnRules = StateRules(
  stateCode: 'MN',
  stateName: 'Minnesota',
  totalHoursRequired: 50,
  nightHoursRequired: 15,
  hasWeatherRequirement: false,
  requiresParentCourse: true,
  notes: 'Requirement reduced from 50 to 40 hours if parent/guardian attends an approved supplemental parent class.',
);

const msRules = StateRules(
  stateCode: 'MS',
  stateName: 'Mississippi',
  totalHoursRequired: 50,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '50 hours required; no specific night hours mandated by law.',
);

const moRules = StateRules(
  stateCode: 'MO',
  stateName: 'Missouri',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Must hold permit for 182 days minimum.',
);

const mtRules = StateRules(
  stateCode: 'MT',
  stateName: 'Montana',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: true,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Must be logged across varied weather and road conditions.',
);

const neRules = StateRules(
  stateCode: 'NE',
  stateName: 'Nebraska',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Can be waived if student completes approved driver education course.',
);

const nvRules = StateRules(
  stateCode: 'NV',
  stateName: 'Nevada',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Requires 50 supervised hours (10 at night) or 100 hours if Driver\'s Ed is unavailable.',
);

const nhRules = StateRules(
  stateCode: 'NH',
  stateName: 'New Hampshire',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Supervised practice required under parent/licensed adult supervision.',
);

const njRules = StateRules(
  stateCode: 'NJ',
  stateName: 'New Jersey',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Updated law mandates 50 hours (10 at night) for permit holders.',
);

const nmRules = StateRules(
  stateCode: 'NM',
  stateName: 'New Mexico',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Must log 10 night hours prior to provisional stage.',
);

const nyRules = StateRules(
  stateCode: 'NY',
  stateName: 'New York',
  totalHoursRequired: 50,
  nightHoursRequired: 15,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '15 night hours required; requires parent/guardian signature on form MV-262.',
);

const ncRules = StateRules(
  stateCode: 'NC',
  stateName: 'North Carolina',
  totalHoursRequired: 60,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '60 hours total required during Level 1 Limited Learner Permit phase.',
);

const ndRules = StateRules(
  stateCode: 'ND',
  stateName: 'North Dakota',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: true,
  requiresParentCourse: false,
  notes: 'Includes requirement for practice in bad weather conditions.',
);

const ohRules = StateRules(
  stateCode: 'OH',
  stateName: 'Ohio',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Requires notarized statement of 50 hours from parent/guardian.',
);

const okRules = StateRules(
  stateCode: 'OK',
  stateName: 'Oklahoma',
  totalHoursRequired: 55,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '55 total hours required (10 at night).',
);

const orRules = StateRules(
  stateCode: 'OR',
  stateName: 'Oregon',
  totalHoursRequired: 50,
  nightHoursRequired: 0,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '50 hours required if taking approved Driver\'s Ed; 100 hours required without Driver\'s Ed.',
);

const paRules = StateRules(
  stateCode: 'PA',
  stateName: 'Pennsylvania',
  totalHoursRequired: 65,
  nightHoursRequired: 10,
  hasWeatherRequirement: true,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Requires 65 total hours, including 10 night hours and 5 explicit inclement weather hours.',
);

const riRules = StateRules(
  stateCode: 'RI',
  stateName: 'Rhode Island',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Must log 50 supervised hours prior to limited provisional license.',
);

const scRules = StateRules(
  stateCode: 'SC',
  stateName: 'South Carolina',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '40 total hours required (10 at night).',
);

const sdRules = StateRules(
  stateCode: 'SD',
  stateName: 'South Dakota',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: true,
  requiresParentCourse: false,
  notes: 'Includes requirement for inclement weather driving experience.',
);

const tnRules = StateRules(
  stateCode: 'TN',
  stateName: 'Tennessee',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: 'Form SF-1256 parent certification required.',
);

const txRules = StateRules(
  stateCode: 'TX',
  stateName: 'Texas',
  totalHoursRequired: 30,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '30 hours of parent-taught practice in addition to 14 hours of behind-the-wheel instruction.',
);

const utRules = StateRules(
  stateCode: 'UT',
  stateName: 'Utah',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '40 total hours required (10 at night).',
);

const vtRules = StateRules(
  stateCode: 'VT',
  stateName: 'Vermont',
  totalHoursRequired: 40,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: 'Must hold permit for 1 year minimum.',
);

const vaRules = StateRules(
  stateCode: 'VA',
  stateName: 'Virginia',
  totalHoursRequired: 45,
  nightHoursRequired: 15,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '45 total hours (15 at night).',
);

const waRules = StateRules(
  stateCode: 'WA',
  stateName: 'Washington',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '50 total hours required; must hold permit for 6 months.',
);

const wvRules = StateRules(
  stateCode: 'WV',
  stateName: 'West Virginia',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '50 hours required (10 at night) unless waived by certified school program.',
);

const wiRules = StateRules(
  stateCode: 'WI',
  stateName: 'Wisconsin',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  requiresPerDriveInitials: true,
  notes: '50 total hours required (10 at night).',
);

const wyRules = StateRules(
  stateCode: 'WY',
  stateName: 'Wyoming',
  totalHoursRequired: 50,
  nightHoursRequired: 10,
  hasWeatherRequirement: false,
  requiresParentCourse: false,
  notes: '50 total hours required (10 at night).',
);

const Map<String, StateRules> supportedStates = {
  'AL': alRules,
  'AK': akRules,
  'AZ': azRules,
  'AR': arRules,
  'CA': caRules,
  'CO': coRules,
  'CT': ctRules,
  'DE': deRules,
  'DC': dcRules,
  'FL': flRules,
  'GA': gaRules,
  'HI': hiRules,
  'ID': idRules,
  'IL': ilRules,
  'IN': inRules,
  'IA': iaRules,
  'KS': ksRules,
  'KY': kyRules,
  'LA': laRules,
  'ME': meRules,
  'MD': mdRules,
  'MA': maRules,
  'MI': miRules,
  'MN': mnRules,
  'MS': msRules,
  'MO': moRules,
  'MT': mtRules,
  'NE': neRules,
  'NV': nvRules,
  'NH': nhRules,
  'NJ': njRules,
  'NM': nmRules,
  'NY': nyRules,
  'NC': ncRules,
  'ND': ndRules,
  'OH': ohRules,
  'OK': okRules,
  'OR': orRules,
  'PA': paRules,
  'RI': riRules,
  'SC': scRules,
  'SD': sdRules,
  'TN': tnRules,
  'TX': txRules,
  'UT': utRules,
  'VT': vtRules,
  'VA': vaRules,
  'WA': waRules,
  'WV': wvRules,
  'WI': wiRules,
  'WY': wyRules,
};

const Map<String, String> officialStateDmvUrls = {
  'MA': 'https://www.mass.gov/orgs/massachusetts-registry-of-motor-vehicles',
  'CA': 'https://www.dmv.ca.gov',
  'CT': 'https://portal.ct.gov/dmv',
  'CO': 'https://dmv.colorado.gov',
  'FL': 'https://www.flhsmv.gov',
  'MD': 'https://mva.maryland.gov',
  'ME': 'https://www.maine.gov/sos/bmv',
  'NH': 'https://www.dmv.nh.gov',
  'NJ': 'https://www.nj.gov/mvc',
  'NY': 'https://dmv.ny.gov',
  'OR': 'https://www.oregon.gov/odot/dmv',
  'PA': 'https://www.dmv.pa.gov',
  'RI': 'https://dmv.ri.gov',
  'TX': 'https://www.txdmv.gov',
  'VA': 'https://www.dmv.virginia.gov',
  'VT': 'https://dmv.vermont.gov',
  'WA': 'https://dol.wa.gov',
};
