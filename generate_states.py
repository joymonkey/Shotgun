import json

with open('states.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

out = """class StateRules {
  final String stateCode;
  final String stateName;
  final int totalHoursRequired;
  final int nightHoursRequired;
  final bool hasWeatherRequirement;
  final bool requiresParentCourse;
  final String notes;

  const StateRules({
    required this.stateCode,
    required this.stateName,
    required this.totalHoursRequired,
    required this.nightHoursRequired,
    required this.hasWeatherRequirement,
    required this.requiresParentCourse,
    required this.notes,
  });
}

"""

for k, v in data.items():
    state_code = v['stateCode']
    state_name = v['stateName'].replace("'", "\\'")
    notes = v['notes'].replace("'", "\\'")
    rule_name = f"{state_code.lower()}Rules"
    
    out += f"""const {rule_name} = StateRules(
  stateCode: '{state_code}',
  stateName: '{state_name}',
  totalHoursRequired: {v['totalHoursRequired']},
  nightHoursRequired: {v['nightHoursRequired']},
  hasWeatherRequirement: {'true' if v['hasWeatherRequirement'] else 'false'},
  requiresParentCourse: {'true' if v['hasParentClassRequirement'] else 'false'},
  notes: '{notes}',
);

"""

out += "const Map<String, StateRules> supportedStates = {\n"
for k in data.keys():
    rule_name = f"{k.lower()}Rules"
    out += f"  '{k}': {rule_name},\n"
out += "};\n"

with open('lib/config/state_rules.dart', 'w', encoding='utf-8') as f:
    f.write(out)
