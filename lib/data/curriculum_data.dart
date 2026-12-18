import 'dart:ui' show Locale;
import '../models/curriculum.dart';
import 'curriculum_data_es.dart';
import 'curriculum_data_fr.dart';
import 'curriculum_data_pt.dart';

class EducationalAttribution {
  final String title;
  final String developer;
  final String focus;

  const EducationalAttribution({
    required this.title,
    required this.developer,
    required this.focus,
  });
}

class CurriculumData {
  static const List<EducationalAttribution> attributions = [
    EducationalAttribution(
      title: "The Parent's Supervised Driving Program",
      developer: "Safe Roads Alliance in collaboration with state licensing authorities (e.g., Massachusetts RMV, California DMV, and participating state DOTs).",
      focus: "13 core behind-the-wheel driving skills, environmental progression, and structured parent coaching guidelines.",
    ),
    EducationalAttribution(
      title: "The 45-Hour Parent/Teen Driving Guide",
      developer: "Virginia Department of Education (VDOE) and the Virginia Department of Motor Vehicles.",
      focus: "Detailed behind-the-wheel competency-based checklists, target hours, and progressive skill mastery benchmarks.",
    ),
    EducationalAttribution(
      title: "Novice Teen Driver Education and Training Administrative Standards (NTDETAS)",
      developer: "Association of National Stakeholders in Traffic Safety Education (ANSTSE) and the American Driver and Traffic Safety Education Association (ADTSEA).",
      focus: "National driver education standards, IPDE visual scanning models, and hazard recognition protocols.",
    ),
  ];

  static const List<CurriculumPhase> phases = [
    // -------------------------------------------------------------
    // PHASE 1
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_1',
      phaseNumber: 1,
      title: 'Cockpit & Low-Speed Fundamentals',
      environment: 'Empty parking lot or wide open school lot (0–15 mph)',
      targetHoursMin: 3,
      targetHoursMax: 5,
      milestoneBadgeName: 'Cockpit Master',
      milestoneBadgeDescription: 'Mastered cockpit ergonomics, pedal modulation, steering control, and stall parking in low-speed environments.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_1_1',
          lessonNumber: '1.1',
          title: 'Cockpit Ergonomics & Mirror Geometry',
          shortTitle: 'Cockpit & Mirrors',
          parentCoachingCue: 'Have the teen adjust everything without your help. Make sure they can press the brake all the way down without extending their leg completely.',
          tasks: [
            CurriculumTask(
              id: 'task_1_1_1',
              title: 'Seat & Headrest Position',
              description: 'Adjust hips back against seat, slight knee bend at full brake depression, 10–12 inches distance between chest and steering wheel airbag.',
            ),
            CurriculumTask(
              id: 'task_1_1_2',
              title: 'Blind-Spot Mirror Setup',
              description: 'Adjust side mirrors outward until the car body is just out of view, reducing possible blind spots.',
            ),
            CurriculumTask(
              id: 'task_1_1_3',
              title: 'Instrument Cluster & Secondary Controls',
              description: 'Independently locate wipers, defrosters, hazard flashers, high beams, and parking brake without looking away from the windshield for more than 1 second.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Requires parent assistance or manual adjustment of seating/mirrors.',
            level2Description: 'Adjusts seat and mirrors independently; locates basic controls on request.',
            level3Description: 'Performs full cockpit setup fluently before key is turned or ignition button pressed.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_1_2',
          lessonNumber: '1.2',
          title: 'Pedal Modulation & Precision Stopping',
          shortTitle: 'Pedals & Stopping',
          parentCoachingCue: 'Watch their right foot. Their heel should stay anchored on the floor between the gas and brake, pivoting back and forth.',
          tasks: [
            CurriculumTask(
              id: 'task_1_2_1',
              title: 'Pivot-Foot Anchor',
              description: 'Heel anchored to floorboard in front of brake pedal, pivoting to the throttle without lifting the heel off the floor.',
            ),
            CurriculumTask(
              id: 'task_1_2_2',
              title: 'Progressive Braking',
              description: 'Apply 70% pressure up front, easing off slightly right before the vehicle comes to a complete halt to eliminate the head-bob rebound.',
            ),
            CurriculumTask(
              id: 'task_1_2_3',
              title: 'Target Stopping',
              description: 'Stop smoothly with the front bumper aligned over a designated painted parking stall line or marker cone.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Lifts entire leg to brake; jerky, sudden stops.',
            level2Description: 'Pivots foot on heel; stops smoothly near target line.',
            level3Description: 'Consistently executes smooth, rebound-free stops precisely on target line.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_1_3',
          lessonNumber: '1.3',
          title: 'Steering Geometry & Low-Speed Tracking',
          shortTitle: 'Steering & Tracking',
          parentCoachingCue: 'Remind them to keep their chin up. They should look toward where they want the car to go, not at the hood or front bumper.',
          tasks: [
            CurriculumTask(
              id: 'task_1_3_1',
              title: 'Hand Positioning & Steering Technique',
              description: 'Maintain 9-and-3 or 8-and-4 grip; practice push-pull (shuffle) steering and controlled hand-over-hand without letting hands cross the center hub during straightaways.',
            ),
            CurriculumTask(
              id: 'task_1_3_2',
              title: 'Visual Target Tracking',
              description: 'Keep chin up and look 50+ feet ahead through turns rather than down at the pavement directly in front of the vehicle.',
            ),
            CurriculumTask(
              id: 'task_1_3_3',
              title: 'Straight-Line & Pivot Backing',
              description: 'Back up 100 feet straight with left hand at 12 o’clock while looking over the right shoulder; execute 90° pivot turns into open parking bays while backing.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Crosses arms awkwardly; looks down at the hood; weaves while backing.',
            level2Description: 'Smooth hand transitions; maintains target sightline; backs straight with minimal corrections.',
            level3Description: 'Flawless hand placement and visual tracking; confident low-speed directional control.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_1_4',
          lessonNumber: '1.4',
          title: 'Stall Parking & Vehicle Orientation',
          shortTitle: 'Stall Parking',
          parentCoachingCue: 'Teach them to use side mirrors to check distance from parking lines once the vehicle is inside the space.',
          tasks: [
            CurriculumTask(
              id: 'task_1_4_1',
              title: 'Perpendicular (90°) Pull-In',
              description: 'Square off approach, judge reference points (e.g., driver mirror aligned with first stall line before turning), center car between stall lines.',
            ),
            CurriculumTask(
              id: 'task_1_4_2',
              title: 'Angled Stall Parking',
              description: 'Approach at 45°, center vehicle within stall markers on first attempt without crossing lines.',
            ),
            CurriculumTask(
              id: 'task_1_4_3',
              title: 'Securing the Vehicle',
              description: 'Shift to Park -> Engage emergency brake -> Turn off engine -> Unbuckle.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Parked crooked or over stall lines; forgets parking brake setup.',
            level2Description: 'Centered in space with minor corrections; completes shutdown sequence correctly.',
            level3Description: 'Pulls cleanly into center of space on first attempt; automatically secures vehicle.',
          ),
        ),
      ],
    ),

    // -------------------------------------------------------------
    // PHASE 2
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_2',
      phaseNumber: 2,
      title: 'Residential Navigation & Low-Stress Roads',
      environment: '20–25 mph residential subdivisions with light cross-traffic',
      targetHoursMin: 6,
      targetHoursMax: 8,
      milestoneBadgeName: 'Neighborhood Navigator',
      milestoneBadgeDescription: 'Demonstrated lane centering, 12-15s visual scanning, 4-way stop right-of-way, turnarounds, and hill parking.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_2_1',
          lessonNumber: '2.1',
          title: 'Lane Positioning & Visual Lead Time',
          shortTitle: 'Lane & Visual Lead',
          parentCoachingCue: "Ask your driver what color the third car down the street is. This forces them to look 12–15 seconds ahead instead of staring at the road right in front of them.",
          tasks: [
            CurriculumTask(
              id: 'task_2_1_1',
              title: 'Lane Centering (LP1)',
              description: 'Align center of vehicle using road crown and sightlines, avoiding curb hugging or drifting toward the center line.',
            ),
            CurriculumTask(
              id: 'task_2_1_2',
              title: '12–15 Second Visual Scanning',
              description: 'Look 1 to 2 blocks ahead for rolling balls, open car doors, backing vehicles, pedestrians, and delivery vans.',
            ),
            CurriculumTask(
              id: 'task_2_1_3',
              title: 'Speed Management',
              description: 'Maintain a steady 20–25 mph without constant speedometer glances or foot hunting on the gas pedal.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Hugs curbs or center line; speed fluctuates by >5 mph; looks only 2 seconds ahead.',
            level2Description: 'Maintains centered position and stable speed; identifies forward hazards early.',
            level3Description: 'Smooth, centered driving with continuous high visual lead time.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_2_2',
          lessonNumber: '2.2',
          title: 'Intersections & Right-of-Way',
          shortTitle: 'Intersections & RoW',
          parentCoachingCue: "Prompt the driver: 'Look left, center, right, and left again before entering any crossing, even if we have the green light or no stop sign.'",
          tasks: [
            CurriculumTask(
              id: 'task_2_2_1',
              title: 'Left-Center-Right-Left Scan',
              description: 'Demonstrate active head movement at every crossing before entering the intersection.',
            ),
            CurriculumTask(
              id: 'task_2_2_2',
              title: '4-Way Stop Right-of-Way',
              description: 'Correctly identify arrival order and yield to the right when vehicles arrive simultaneously.',
            ),
            CurriculumTask(
              id: 'task_2_2_3',
              title: 'Uncontrolled T-Intersections',
              description: 'Recognize right-of-way priority when entering from terminating streets onto through streets.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Hesitant at 4-way stops; misses scanning left/right; requires parent prompts on priority.',
            level2Description: 'Scans intersections consistently; correctly identifies right-of-way order.',
            level3Description: 'Anticipates intersection hazards; executes prompt, correct right-of-way decisions.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_2_3',
          lessonNumber: '2.3',
          title: 'Turnarounds in Confined Spaces',
          shortTitle: '3-Point Turns',
          parentCoachingCue: 'In a 3-point turn, emphasize checking all 360 degrees around the car before shifting into reverse.',
          tasks: [
            CurriculumTask(
              id: 'task_2_3_1',
              title: '3-Point Turn (K-Turn)',
              description: 'Full 360° check -> signal left -> pull across -> 360° check -> hard right reverse -> drive forward safely.',
            ),
            CurriculumTask(
              id: 'task_2_3_2',
              title: '2-Point Driveway Turn',
              description: 'Back into a driveway on the right vs. pull forward into a driveway on the left to turn around safely.',
            ),
            CurriculumTask(
              id: 'task_2_3_3',
              title: 'Cul-de-sac & Dead-End Turnarounds',
              description: 'Navigate circular turnarounds while managing parked vehicles and narrow clearances.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Forgets 360° visual check before reversing; touches curb during turn.',
            level2Description: 'Completes turnaround safely; stays off curbs; checks traffic between shifts.',
            level3Description: 'Fluid, well-timed turnaround with comprehensive spatial awareness.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_2_4',
          lessonNumber: '2.4',
          title: 'Curb Parking & Grade Management',
          shortTitle: 'Hill & Curb Parking',
          parentCoachingCue: 'Remember UCLA — Uphill Curb = Left Always. For every other hill case (downhill, or uphill without a curb), turn wheels right toward the shoulder.',
          tasks: [
            CurriculumTask(
              id: 'task_2_4_1',
              title: 'Uphill Parking with Curb',
              description: 'Turn wheels hard left (away from curb), roll back gently until tire touches curb face, set parking brake.',
            ),
            CurriculumTask(
              id: 'task_2_4_2',
              title: 'Downhill or Uphill Without Curb',
              description: 'Turn wheels hard right (toward curb or shoulder) so the car rolls off the road if brakes fail; set parking brake.',
            ),
            CurriculumTask(
              id: 'task_2_4_3',
              title: 'Grade Securing Sequence',
              description: 'Shift to Neutral -> Set parking brake to load vehicle weight -> Shift to Park.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Confused on wheel direction; relies on transmission park pawl to hold car on hill.',
            level2Description: 'Turns wheels in correct direction; sets parking brake properly on slopes.',
            level3Description: 'Automatically executes hill-parking protocol based on incline and curb presence.',
          ),
        ),
      ],
    ),

    // -------------------------------------------------------------
    // PHASE 3
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_3',
      phaseNumber: 3,
      title: 'Multi-Lane Arterials & Commercial Strips',
      environment: '30–45 mph multi-lane roads, commercial corridors, traffic signals',
      targetHoursMin: 8,
      targetHoursMax: 10,
      milestoneBadgeName: 'Traffic Confident',
      milestoneBadgeDescription: 'Fluently executed SMOG lane shifts, multi-phase intersections, center turn lanes, and parallel parking.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_3_1',
          lessonNumber: '3.1',
          title: 'Lane Changing & the SMOG Protocol',
          shortTitle: 'Lane Shifts (SMOG)',
          parentCoachingCue: "Signal first, then check mirrors, then look over the shoulder. Don't turn the steering wheel while turning your head!",
          tasks: [
            CurriculumTask(
              id: 'task_3_1_1',
              title: 'SMOG Protocol Execution',
              description: 'Signal -> Mirror (rearview) -> Outside mirror -> Glance over shoulder (blind spot check).',
            ),
            CurriculumTask(
              id: 'task_3_1_2',
              title: 'Speed Maintenance During Shifts',
              description: 'Maintain steady cruising speed without braking or dropping speed during lateral movement.',
            ),
            CurriculumTask(
              id: 'task_3_1_3',
              title: 'Signal Deactivation',
              description: 'Cancel turn signal within 3 seconds of fully entering the target lane.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Brakes while changing lanes; drifts while checking blind spot; forgets shoulder check.',
            level2Description: 'Follows SMOG sequence reliably; maintains speed through lane shift.',
            level3Description: 'Smooth, seamless lane changes with full situational awareness.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_3_2',
          lessonNumber: '3.2',
          title: 'Complex Traffic Signals & Turning Rules',
          shortTitle: 'Signals & Turns',
          parentCoachingCue: "On an unprotected left turn, keep your wheels straight while waiting in the intersection. If hit from behind, straight wheels keep you from being pushed into oncoming traffic.",
          tasks: [
            CurriculumTask(
              id: 'task_3_2_1',
              title: 'Protected vs. Unprotected Lefts',
              description: 'Distinguish green arrow vs. solid green ball; yield to oncoming traffic and crosswalk pedestrians appropriately.',
            ),
            CurriculumTask(
              id: 'task_3_2_2',
              title: 'Flashing Yellow Arrow & S-Approach',
              description: 'Creep into intersection cautiously with wheels straight; execute turn when gap is clear.',
            ),
            CurriculumTask(
              id: 'task_3_2_3',
              title: 'Right-Turn-on-Red Protocol',
              description: 'Come to full stop behind stop line -> scan pedestrian crosswalk -> creep out for sightline -> yield to oncoming traffic and U-turns.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Turns wheels while waiting in intersection; turns on red without stopping first.',
            level2Description: 'Keeps wheels straight when yielding; verifies clear paths on turns.',
            level3Description: 'Anticipates light timing; judges oncoming gap distance accurately.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_3_3',
          lessonNumber: '3.3',
          title: 'Two-Way Left Turn Lanes (TWLTL)',
          shortTitle: '2-Way Left Turn Lanes',
          parentCoachingCue: 'The center turn lane is a transition zone, not a driving lane. Don’t travel in it for more than 100–150 feet.',
          tasks: [
            CurriculumTask(
              id: 'task_3_3_1',
              title: 'Entering Shared Center Lane',
              description: 'Signal and enter lane 100–150 feet before turn; adjust speed smoothly.',
            ),
            CurriculumTask(
              id: 'task_3_3_2',
              title: 'Managing Conflict',
              description: 'Scan for oncoming vehicles entering the same shared median lane.',
            ),
            CurriculumTask(
              id: 'task_3_3_3',
              title: 'Side-Street Merge Out',
              description: 'Use TWLTL as an acceleration/yield buffer when turning left out of plazas or driveways.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Enters TWLTL too early (>200 ft); drives in shared lane like a travel lane.',
            level2Description: 'Uses center lane correctly for turns; scans for oncoming median traffic.',
            level3Description: 'Smoothly merges into and out of TWLTL in dense traffic environments.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_3_4',
          lessonNumber: '3.4',
          title: 'Parallel Parking Mastery',
          shortTitle: 'Parallel Parking',
          parentCoachingCue: 'Line up rear bumpers parallel to the front vehicle, about 2 to 3 feet away, before cutting the wheel hard right.',
          tasks: [
            CurriculumTask(
              id: 'task_3_4_1',
              title: 'Setup & Alignment',
              description: 'Pull up parallel 2–3 feet alongside front car with rear bumpers aligned; signal intent.',
            ),
            CurriculumTask(
              id: 'task_3_4_2',
              title: '45-Degree Angle Entry',
              description: "Reverse at a 45° angle until your front bumper clears the car ahead, then straighten and cut hard left.",
            ),
            CurriculumTask(
              id: 'task_3_4_3',
              title: 'Curb Centering',
              description: 'Straighten wheel -> cut hard left -> center car 6–12 inches from curb within 3 shifts (Reverse-Forward-Reverse).',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Hits curb hard or rests >18 inches away; requires multiple attempts.',
            level2Description: 'Parks within 12 inches of curb; requires minor readjustment.',
            level3Description: 'Executes clean single-attempt parallel park within 6–12 inches of curb.',
          ),
        ),
      ],
    ),

    // -------------------------------------------------------------
    // PHASE 4
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_4',
      phaseNumber: 4,
      title: 'Rotaries, Complex Corridors & Urban Density',
      environment: 'Multi-lane modern roundabouts, traditional rotaries, one-way downtown grids',
      targetHoursMin: 6,
      targetHoursMax: 8,
      milestoneBadgeName: 'Urban Specialist',
      milestoneBadgeDescription: 'Confidently mastered multi-lane rotaries/roundabouts, bike & pedestrian scanning, and restricted parkway bridges.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_4_1',
          lessonNumber: '4.1',
          title: 'Modern Roundabouts & Multi-Lane Rotaries',
          shortTitle: 'Rotaries & Circles',
          parentCoachingCue: 'Select your lane before you enter the roundabout. Never change lanes while inside the circle!',
          tasks: [
            CurriculumTask(
              id: 'task_4_1_1',
              title: 'Entry Yield Discipline',
              description: 'Yield to circulating traffic on the left; do not stop inside the circle once entered.',
            ),
            CurriculumTask(
              id: 'task_4_1_2',
              title: 'Lane Selection',
              description: 'Select right lane for first/second exit; select left/inside lane for third exit or 360° turnaround.',
            ),
            CurriculumTask(
              id: 'task_4_1_3',
              title: 'Exit Signaling',
              description: 'Signal right as soon as passing the exit prior to the intended exit ramp.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Stops inside roundabout; changes lanes mid-circle; misses exit signal.',
            level2Description: 'Selects correct entry lane; yields properly; signals before exit.',
            level3Description: 'Navigates multi-lane rotaries fluidly without hesitation.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_4_2',
          lessonNumber: '4.2',
          title: 'Urban Hazard Management, Bikes & Pedestrians',
          shortTitle: 'Urban & Pedestrians',
          parentCoachingCue: "Watch out for the 'Dooring Zone' next to parked cars. Leave at least 3 feet of space in case a door opens suddenly.",
          tasks: [
            CurriculumTask(
              id: 'task_4_2_1',
              title: 'Bicycle Lane Scans',
              description: 'Check right side mirror and blind spot before turning right across designated bike lanes.',
            ),
            CurriculumTask(
              id: 'task_4_2_2',
              title: 'Dooring Zone Clearance',
              description: 'Maintain 3–4 feet clearance from parked cars along narrow city streets.',
            ),
            CurriculumTask(
              id: 'task_4_2_3',
              title: 'Pedestrian & Transit Awareness',
              description: 'Scan mid-block crosswalks, bus discharge zones, and pedestrian visual obstructions.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Drives too close to parked cars; turns right across bike lanes without checking shoulder.',
            level2Description: 'Leaves buffer space; scans for bikes and pedestrians proactively.',
            level3Description: 'Constantly scans urban hazards; adapts speed smoothly for pedestrians/cyclists.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_4_3',
          lessonNumber: '4.3',
          title: 'Parkway Infrastructure & One-Way Grids',
          shortTitle: 'Parkways & 1-Way',
          parentCoachingCue: 'Pay close attention to overhead clearance signs on historic parkways and bridges. Know your vehicle’s height.',
          tasks: [
            CurriculumTask(
              id: 'task_4_3_1',
              title: 'Low-Clearance & Narrow-Lane Awareness',
              description: 'Read warning signs on historic parkways and low bridges (e.g., 10-foot arches); maintain lane center in narrow lanes.',
            ),
            CurriculumTask(
              id: 'task_4_3_2',
              title: 'One-Way Street Grids',
              description: 'Identify one-way entry markers, wrong-way signs, and execute left/right turns from correct lanes into target lanes.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Misses low clearance signs; turns into wrong lanes on one-way streets.',
            level2Description: 'Identifies one-way signs; stays centered in narrow parkway lanes.',
            level3Description: 'Confidently navigates dense city grids and restricted parkway bridges.',
          ),
        ),
      ],
    ),

    // -------------------------------------------------------------
    // PHASE 5
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_5',
      phaseNumber: 5,
      title: 'High-Speed Expressways & Highway Merging',
      environment: 'Divided state routes, highways, and Interstate expressways (55–65+ mph)',
      targetHoursMin: 8,
      targetHoursMax: 10,
      milestoneBadgeName: 'Highway Ready',
      milestoneBadgeDescription: 'Mastered expressway acceleration ramps, high-speed spacing cushions, Move-Over compliance, and deceleration timing.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_5_1',
          lessonNumber: '5.1',
          title: 'On-Ramp Acceleration & Merging Geometry',
          shortTitle: 'Highway Merging',
          parentCoachingCue: "The on-ramp is for matching highway speed. Don't wait until you reach the highway to step on the gas!",
          tasks: [
            CurriculumTask(
              id: 'task_5_1_1',
              title: 'Ramp Assessment',
              description: 'Evaluate curve advisory speed -> scan highway traffic flow from ramp apex.',
            ),
            CurriculumTask(
              id: 'task_5_1_2',
              title: 'Speed Matching',
              description: 'Accelerate forcefully on acceleration lane to match mainline flow (55–65 mph).',
            ),
            CurriculumTask(
              id: 'task_5_1_3',
              title: 'Gap Selection & Entry',
              description: 'Identify merging pocket behind or ahead of target vehicles without causing highway traffic to brake.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Merges at 40 mph into 65 mph traffic; hesitates or stops at end of ramp.',
            level2Description: 'Matches mainline traffic speed on ramp; merges smoothly into gap.',
            level3Description: 'Judges merging gaps effortlessly; adjusts ramp speed dynamically.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_5_2',
          lessonNumber: '5.2',
          title: 'Highway Spacing & Passing Discipline',
          shortTitle: 'Highway Spacing',
          parentCoachingCue: "At 65 mph, pick a sign on the side of the road. When the car ahead passes it, count 'One-Mississippi, Two-Mississippi, Three-Mississippi, Four-Mississippi.' You shouldn't reach the sign before 3–4 seconds.",
          tasks: [
            CurriculumTask(
              id: 'task_5_2_1',
              title: '3-to-4 Second Following Distance',
              description: 'Pick stationary landmark to maintain safe following distance at 65 mph.',
            ),
            CurriculumTask(
              id: 'task_5_2_2',
              title: 'Blind Spot Avoidance (No-Zone)',
              description: 'Avoid pacing alongside tractor-trailers or lingering in passenger car blind spots.',
            ),
            CurriculumTask(
              id: 'task_5_2_3',
              title: 'Passing Discipline',
              description: 'Signal -> execute SMOG -> accelerate -> confirm entire front of passed vehicle is visible in rearview mirror before merging back into right lane.',
            ),
            CurriculumTask(
              id: 'task_5_2_4',
              title: 'Move-Over Law Compliance',
              description: 'Shift one lane left or slow down when approaching emergency/utility vehicles on the shoulder.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Tailgates (<2 seconds); lingers in truck blind spots; cuts back too close after passing.',
            level2Description: 'Maintains 3–4 second cushion; completes passing maneuver safely; complies with Move-Over laws.',
            level3Description: 'Excellent highway pacing, lane selection, and proactive space management.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_5_3',
          lessonNumber: '5.3',
          title: 'Deceleration Lanes & High-Speed Exits',
          shortTitle: 'Exits & Off-Ramps',
          parentCoachingCue: "Keep your highway speed until your car is completely inside the deceleration lane. Don't slow down on the main highway!",
          tasks: [
            CurriculumTask(
              id: 'task_5_3_1',
              title: 'Exit Ramp Timing',
              description: 'Maintain cruising speed until fully inside deceleration ramp before applying brakes.',
            ),
            CurriculumTask(
              id: 'task_5_3_2',
              title: 'Ramp Speed Management',
              description: 'Manage deceleration on tight cloverleaf and hairpin off-ramps.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Brakes on main highway before entering exit ramp; enters ramp curve too fast.',
            level2Description: 'Brakes only after entering deceleration lane; slows appropriately for ramp curve.',
            level3Description: 'Flawless exit timing and ramp speed control.',
          ),
        ),
      ],
    ),

    // -------------------------------------------------------------
    // PHASE 6
    // -------------------------------------------------------------
    CurriculumPhase(
      id: 'phase_6',
      phaseNumber: 6,
      title: 'Adverse Weather, Night & Emergency Response',
      environment: 'Night drives, wet/inclement weather, controlled skid practice',
      targetHoursMin: 6,
      targetHoursMax: 8,
      milestoneBadgeName: 'Test Ready / All-Weather Driver',
      milestoneBadgeDescription: 'Mastered high/low beam glare management, hydroplaning mitigation, ABS threshold emergency stops, and shoulder recoveries.',
      lessons: [
        CurriculumLesson(
          id: 'lesson_6_1',
          lessonNumber: '6.1',
          title: 'Night Driving & Headlight/Glare Management',
          shortTitle: 'Night & Headlights',
          parentCoachingCue: 'If an oncoming car has high beams on, look down toward the white line on the right side of your lane so you aren’t blinded.',
          tasks: [
            CurriculumTask(
              id: 'task_6_1_1',
              title: 'High/Low Beam Control',
              description: 'Dim high beams within 500 feet of oncoming vehicles or 200 feet when following behind another vehicle.',
            ),
            CurriculumTask(
              id: 'task_6_1_2',
              title: 'Sightline Distance',
              description: 'Maintain a speed that allows stopping within the distance illuminated by low beams (~200–300 feet).',
            ),
            CurriculumTask(
              id: 'task_6_1_3',
              title: 'Glare Management',
              description: 'Direct gaze toward the right-hand fog line when blinded by oncoming high beams.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Forgets to lower high beams; stares directly into oncoming headlights.',
            level2Description: 'Toggles high/low beams correctly; uses right fog line during glare.',
            level3Description: 'Confident night navigation with optimal beam management and speed control.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_6_2',
          lessonNumber: '6.2',
          title: 'Wet Weather, Standing Water & Hydroplaning',
          shortTitle: 'Rain & Wet Weather',
          parentCoachingCue: "If the car starts to hydroplane, take your foot off the gas gently. Don't slam on the brakes or jerk the steering wheel!",
          tasks: [
            CurriculumTask(
              id: 'task_6_2_1',
              title: 'Tire Track Following',
              description: 'Drive in the tire tracks left by preceding vehicles to maximize rubber-on-asphalt traction during rain.',
            ),
            CurriculumTask(
              id: 'task_6_2_2',
              title: 'Hydroplaning Recovery',
              description: 'Smoothly release accelerator without braking; steer straight until tires regain pavement grip.',
            ),
            CurriculumTask(
              id: 'task_6_2_3',
              title: 'Distance Cushion Expansion',
              description: 'Expand following distance from 3 seconds to 5–6 seconds on wet or slick pavement.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Drives at dry-pavement speeds in rain; slams brakes on puddles/standing water.',
            level2Description: 'Increases following distance in rain; handles puddles smoothly without sudden braking.',
            level3Description: 'Proactively adjusts speed and positioning for wet conditions and visibility.',
          ),
        ),
        CurriculumLesson(
          id: 'lesson_6_3',
          lessonNumber: '6.3',
          title: 'Emergency Response & Off-Road Recovery',
          shortTitle: 'Emergency & ABS',
          parentCoachingCue: "If two wheels drop off onto the dirt shoulder, don't jerk the wheel back! Ease off the gas, keep the wheel straight, slow down, and then steer back onto the road gently.",
          tasks: [
            CurriculumTask(
              id: 'task_6_3_1',
              title: 'ABS Emergency Stopping (Stomp, Stay, Steer)',
              description: 'Apply firm, continuous brake pressure to activate Anti-Lock Braking System (ABS) pulse while steering around obstacles.',
            ),
            CurriculumTask(
              id: 'task_6_3_2',
              title: 'Off-Road Shoulder Recovery',
              description: 'Ease off throttle when right tires drop off shoulder; stabilize steering straddling shoulder; steer back onto road smoothly at reduced speed.',
            ),
          ],
          rubric: CurriculumRubric(
            level1Description: 'Panics or jerks wheel when wheels touch dirt shoulder; pumps ABS brakes instead of holding firm pressure.',
            level2Description: 'Applies firm ABS pressure; safely recovers from shoulder drop-off without overcorrecting.',
            level3Description: 'Calm, controlled response during emergency braking and traction loss scenarios.',
          ),
        ),
      ],
    ),
  ];

  // Locale-aware accessors
  static List<CurriculumPhase> phasesForLocale(Locale? locale) {
    switch (locale?.languageCode) {
      case 'es':
        return curriculumPhasesEs;
      case 'pt':
        return curriculumPhasesPt;
      case 'fr':
        return curriculumPhasesFr;
      default:
        return phases;
    }
  }

  static List<EducationalAttribution> attributionsForLocale(Locale? locale) {
    switch (locale?.languageCode) {
      case 'es':
        return curriculumAttributionsEs;
      case 'pt':
        return curriculumAttributionsPt;
      case 'fr':
        return curriculumAttributionsFr;
      default:
        return attributions;
    }
  }

  static List<CurriculumTask> allTasksForLocale(Locale? locale) =>
      phasesForLocale(locale).expand((p) => p.allTasks).toList();

  // Helper Lookups
  static List<CurriculumTask> get allTasks =>
      phases.expand((p) => p.allTasks).toList();

  static int get totalTaskCount => allTasks.length;

  static CurriculumPhase? getPhaseById(String phaseId, {Locale? locale}) {
    try {
      return phasesForLocale(locale).firstWhere((p) => p.id == phaseId);
    } catch (_) {
      return null;
    }
  }

  static CurriculumLesson? getLessonById(String lessonId, {Locale? locale}) {
    for (final phase in phasesForLocale(locale)) {
      for (final lesson in phase.lessons) {
        if (lesson.id == lessonId) return lesson;
      }
    }
    return null;
  }

  static CurriculumTask? getTaskById(String taskId, {Locale? locale}) {
    for (final phase in phasesForLocale(locale)) {
      for (final lesson in phase.lessons) {
        for (final task in lesson.tasks) {
          if (task.id == taskId) return task;
        }
      }
    }
    return null;
  }

  static CurriculumPhase? getPhaseForTask(String taskId, {Locale? locale}) {
    for (final phase in phasesForLocale(locale)) {
      for (final lesson in phase.lessons) {
        for (final task in lesson.tasks) {
          if (task.id == taskId) return phase;
        }
      }
    }
    return null;
  }

  static CurriculumLesson? getLessonForTask(String taskId, {Locale? locale}) {
    for (final phase in phasesForLocale(locale)) {
      for (final lesson in phase.lessons) {
        for (final task in lesson.tasks) {
          if (task.id == taskId) return lesson;
        }
      }
    }
    return null;
  }
}
