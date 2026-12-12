import 'package:flutter/material.dart';

class TuitionGuidanceSheet extends StatelessWidget {
  const TuitionGuidanceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: ListView(
        children: [
          const Text(
            'Tuition Guidance for Parents',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 20, color: Colors.amberAccent),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Notice: These tuition guidelines and drills are designed as coaching aids for supervising parents and guardians. They are not intended to replace certified instruction from professional driving schools.',
                    style: TextStyle(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _GuidanceStage(
            title: 'Stage 1: Control & Spatial Awareness (Empty Parking Lot)',
            goal: 'Muscle memory for pedals and steering without traffic stress.',
            drills: [
              'Creep and Stop: Smooth braking without the "jerk" at the final stop.',
              'Precision Parking: Pulling squarely into spaces, both nose-in and backing out.',
              'Hand-over-Hand Turns: Smooth wheel return without letting it slip back through the fingers.',
            ],
          ),
          _GuidanceStage(
            title: 'Stage 2: Low-Speed Traffic & Right-of-Way (Quiet Suburbs)',
            goal: 'Scanning, signaling, and understanding intersections.',
            drills: [
              '4-Way Stops: "Who arrived first? Who is on the right?"',
              'Unprotected Lefts: Judging oncoming vehicle speed and distance.',
              'Speed Maintenance: Keeping a steady speed without staring continuously at the speedometer.',
            ],
          ),
          _GuidanceStage(
            title: 'Stage 3: Multi-Lane & Complex Environments (Business Districts)',
            goal: 'Managing higher density, lane changes, and pedestrian hazards.',
            drills: [
              'Blind Spot Verification: Signal -> Check mirrors -> Shoulder check -> Smooth transition.',
              'Traffic Signal Timing: Anticipating stale green lights and managing stopping distances.',
              'Rotaries / Roundabouts: Yielding on entry, choosing the correct lane early, signaling when exiting.',
            ],
          ),
          _GuidanceStage(
            title: 'Stage 4: High-Speed & Night Driving (Highways & Variable Conditions)',
            goal: 'High-speed merging, maintaining safe follow distances, night glare management.',
            drills: [
              'Highway Merge: Matching highway speed on the ramp before joining traffic.',
              '3-to-4 Second Rule: Benchmarking distance behind lead vehicles.',
              'Night & Weather Drills: Handling headlight glare, low visibility, and emergency stopping.',
            ],
          ),
          _GuidanceStage(
            title: 'Best Practice Advice',
            goal: 'General tips for effective coaching.',
            drills: [
              'Directional Language: Give directions early ("At the next stop sign, turn right").',
              'Emergency Command: Agree on a non-negotiable stop word beforehand (e.g., "FREEZE").',
              'Debrief, Don\'t Lecture: Save detailed critiques for when parked. Keep feedback short in traffic.',
            ],
          ),
        ],
      ),
    );
  }
}

class _GuidanceStage extends StatelessWidget {
  final String title;
  final String goal;
  final List<String> drills;

  const _GuidanceStage({
    required this.title,
    required this.goal,
    required this.drills,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
          ),
          const SizedBox(height: 8),
          Text(
            'Goal: $goal',
            style: const TextStyle(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 8),
          ...drills.map((drill) => Padding(
                padding: const EdgeInsets.only(top: 4.0, left: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                    Expanded(child: Text(drill)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
