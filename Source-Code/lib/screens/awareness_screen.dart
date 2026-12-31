import 'package:material_ui/material_ui.dart';

import '../models/disaster.dart';

class _DisasterTypeInfo {
  final DisasterCategory category;
  final String explanation;
  final String examples;

  const _DisasterTypeInfo({
    required this.category,
    required this.explanation,
    required this.examples,
  });
}

const List<_DisasterTypeInfo> _disasterTypes = [
  _DisasterTypeInfo(
    category: DisasterCategory.geological,
    explanation:
        'Originate from processes inside or on the Earth\'s crust, such as tectonic plate movement, magma pressure, or slope instability.',
    examples: 'Earthquakes, Volcanic Eruptions, Landslides',
  ),
  _DisasterTypeInfo(
    category: DisasterCategory.meteorological,
    explanation:
        'Caused by short-lived, severe atmospheric and weather events driven by temperature, pressure, and wind shear.',
    examples: 'Hurricanes / Cyclones, Tornadoes, Severe Thunderstorms',
  ),
  _DisasterTypeInfo(
    category: DisasterCategory.hydrological,
    explanation:
        'Triggered by the movement, distribution, or sudden displacement of large volumes of water.',
    examples: 'Floods, Flash Floods, Tsunamis',
  ),
  _DisasterTypeInfo(
    category: DisasterCategory.climatological,
    explanation:
        'Driven by long-term atmospheric patterns, prolonged heat, or extended precipitation deficits.',
    examples: 'Wildfires, Droughts, Extreme Heatwaves',
  ),
  _DisasterTypeInfo(
    category: DisasterCategory.biological,
    explanation:
        'Involve living organisms or infectious pathogens that spread across populations and strain public health.',
    examples: 'Pandemics, Epidemics, Biohazards',
  ),
];

class _ConceptExample {
  final String concept;
  final String simpleExample;

  const _ConceptExample({required this.concept, required this.simpleExample});
}

class _ManagementTerm {
  final String term;
  final String definition;

  const _ManagementTerm({required this.term, required this.definition});
}

const List<_ManagementTerm> _managementTerms = [
  _ManagementTerm(
    term: 'Mitigation',
    definition: 'Long-term actions that reduce or eliminate disaster risk before an event, such as seismic building codes and flood levees.',
  ),
  _ManagementTerm(
    term: 'Preparedness',
    definition: 'Planning, drills, and stocking 72-hour emergency kits so households can respond effectively.',
  ),
  _ManagementTerm(
    term: 'Response',
    definition: 'Immediate actions taken during or right after a disaster to save lives, evacuate, and provide first aid.',
  ),
  _ManagementTerm(
    term: 'Recovery',
    definition: 'Short- and long-term efforts to restore utilities, rebuild homes, and return communities to normal.',
  ),
  _ManagementTerm(
    term: 'Watch vs. Warning',
    definition: 'A Watch means conditions are favorable for a hazard (be ready). A Warning means it is imminent or occurring (act now).',
  ),
  _ManagementTerm(
    term: 'Evacuation vs. Shelter-in-Place',
    definition: 'Evacuation means leaving a danger zone; Shelter-in-Place means staying indoors in a safe room when going outside is more dangerous.',
  ),
];

const List<_ConceptExample> _conceptExamples = [
  _ConceptExample(
    concept: 'Magnitude vs. Intensity (Earthquakes)',
    simpleExample:
        'Think of a lightbulb: Magnitude is the bulb\'s wattage (total energy released), while Intensity is how bright it looks from where you are standing.',
  ),
  _ConceptExample(
    concept: 'Storm Surge (Hurricanes)',
    simpleExample:
        'Imagine blowing hard across a full bathtub—the wind pushes the water up and over one side of the tub onto the floor.',
  ),
  _ConceptExample(
    concept: 'Flash Flood',
    simpleExample:
        'Pouring a bucket of water onto dry garden soil lets it soak in, but pouring it onto a paved driveway makes it rush away immediately.',
  ),
  _ConceptExample(
    concept: 'Liquefaction',
    simpleExample:
        'Like tapping wet sand at the beach with your foot until it turns mushy and your foot sinks—shaking makes water-logged soil act like liquid.',
  ),
  _ConceptExample(
    concept: 'Ember Attack (Wildfires)',
    simpleExample:
        'Just like wind carrying glowing sparks from a campfire onto dry leaves yards away, wildfire embers can start new fires far ahead of the flames.',
  ),
];

class _MythFact {
  final String myth;
  final String fact;

  const _MythFact({required this.myth, required this.fact});
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

const List<_MythFact> _mythsAndFacts = [
  _MythFact(
    myth: 'Standing in a doorway is the safest place during an earthquake.',
    fact: 'Modern doorways are no stronger than other parts of a house. Drop, Cover, and Hold On under a sturdy table.',
  ),
  _MythFact(
    myth: 'You should open windows during a tornado to equalize pressure.',
    fact: 'Opening windows wastes critical time and lets in dangerous wind and debris. Seek shelter immediately.',
  ),
  _MythFact(
    myth: 'It is safe to drive through shallow floodwater if you have an SUV.',
    fact: 'Just 30 cm (12 inches) of rushing water can float most vehicles. Turn Around, Don\'t Drown.',
  ),
  _MythFact(
    myth: 'If the ocean suddenly pulls back, it is safe to walk on the exposed seafloor.',
    fact: 'A sudden, unusual ocean recession is a classic tsunami warning sign. Move to high ground immediately.',
  ),
];

const List<_QuizQuestion> _quizQuestions = [
  _QuizQuestion(
    question: 'What is the leading cause of hurricane-related fatalities?',
    options: ['High winds', 'Storm surge & flooding', 'Lightning'],
    correctIndex: 1,
    explanation: 'Storm surge—the abnormal rise of water pushed ashore by winds—is historically the deadliest hazard.',
  ),
  _QuizQuestion(
    question: 'What should you do first when an earthquake begins?',
    options: ['Run outside immediately', 'Drop, Cover, and Hold On', 'Stand in a doorway'],
    correctIndex: 1,
    explanation: 'Dropping to your hands and knees and covering your head/neck protects you from falling debris.',
  ),
  _QuizQuestion(
    question: 'How much moving water can knock an adult off their feet?',
    options: ['15 cm (6 inches)', '60 cm (2 feet)', '1.2 meters (4 feet)'],
    correctIndex: 0,
    explanation: 'Even 15 cm (6 inches) of fast-moving floodwater can sweep a person away.',
  ),
  _QuizQuestion(
    question: 'What is the difference between a Watch and a Warning?',
    options: [
      'A Watch means act now; a Warning means conditions are favorable',
      'A Watch means conditions are favorable; a Warning means act now',
      'They mean the exact same thing',
    ],
    correctIndex: 1,
    explanation: 'A Watch means be prepared; a Warning means the hazard is imminent or occurring.',
  ),
  _QuizQuestion(
    question: 'Which disaster management phase includes building levees and seismic codes?',
    options: ['Mitigation', 'Response', 'Recovery'],
    correctIndex: 0,
    explanation: 'Mitigation focuses on long-term actions that reduce or eliminate risk before a disaster.',
  ),
];

class AwarenessScreen extends StatefulWidget {
  const AwarenessScreen({super.key});

  @override
  State<AwarenessScreen> createState() => _AwarenessScreenState();
}

class _AwarenessScreenState extends State<AwarenessScreen> {
  final Map<int, int> _selectedAnswers = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Disaster Awareness', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          Card(
            color: theme.colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.school, color: theme.colorScheme.onPrimaryContainer),
                      const SizedBox(width: 8),
                      Text(
                        'Why Awareness Matters',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Understanding how disasters form, recognizing early warning signs, and knowing what NOT to do can save lives in the critical first minutes of an emergency.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Types of Disasters',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ..._disasterTypes.map((info) {
            final cat = info.category;
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: cat.color.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(cat.icon, color: cat.color, size: 20),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          '${cat.label} Disasters',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      info.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Examples: ${info.examples}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: cat.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          Text(
            'Key Disaster Management Terms',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ..._managementTerms.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.term,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.definition,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Concepts with Simple Examples',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ..._conceptExamples.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.lightbulb_outline, color: theme.colorScheme.primary, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.concept,
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.simpleExample,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Myth vs. Fact',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ..._mythsAndFacts.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.close, color: Color(0xFFDC2626), size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Myth: ${item.myth}',
                            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Fact: ${item.fact}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Key Concepts Quiz',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              if (_selectedAnswers.isNotEmpty)
                TextButton.icon(
                  onPressed: () => setState(() => _selectedAnswers.clear()),
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('Reset'),
                ),
            ],
          ),
          if (_selectedAnswers.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Score: ${_selectedAnswers.entries.where((e) => _quizQuestions[e.key].correctIndex == e.value).length} / ${_quizQuestions.length} answered',
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (_selectedAnswers.length == _quizQuestions.length) ...[
              const SizedBox(height: 8),
              Card(
                color: theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    _selectedAnswers.entries.where((e) => _quizQuestions[e.key].correctIndex == e.value).length >= 4
                        ? 'Great job! You have a strong grasp of key disaster safety concepts.'
                        : 'Quiz complete! Review the explanations below and tap Reset to try again.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
          const SizedBox(height: 8),
          ..._quizQuestions.asMap().entries.map((entry) {
            final qIndex = entry.key;
            final q = entry.value;
            final selected = _selectedAnswers[qIndex];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Q${qIndex + 1}. ${q.question}',
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    ...q.options.asMap().entries.map((opt) {
                      final oIndex = opt.key;
                      final isSelected = selected == oIndex;
                      final isCorrect = oIndex == q.correctIndex;
                      Color? tileColor;
                      if (selected != null) {
                        if (isCorrect) {
                          tileColor = const Color(0xFF16A34A).withValues(alpha: 0.14);
                        } else if (isSelected) {
                          tileColor = const Color(0xFFDC2626).withValues(alpha: 0.14);
                        }
                      }

                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: tileColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : theme.colorScheme.outlineVariant,
                          ),
                        ),
                        child: ListTile(
                          dense: true,
                          title: Text(opt.value),
                          onTap: () => setState(() => _selectedAnswers[qIndex] = oIndex),
                        ),
                      );
                    }),
                    if (selected != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        q.explanation,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
