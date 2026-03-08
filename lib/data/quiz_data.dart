import '../models/quiz.dart';
import '../services/language_service.dart';

// Helper shorthand
String _t(String key) => LanguageService().tr(key);

// First Aid Kit Assembly Quizzes
List<Quiz> get firstAidQuizzes => [
  Quiz(
    id: 1,
    title: _t('quiz_title_first_aid_essentials'),
    description: _t('quiz_desc_first_aid_essentials'),
    category: 'first_aid',
    imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
    points: 50,
    difficulty: 'beginner',
    questions: [
      QuizQuestion(
        question: _t('qq_bandages_q'),
        imagePath: 'assets/images/Adhesive_Bandages.png',
        options: [_t('qq_bandages_a1'), _t('qq_bandages_a2'), _t('qq_bandages_a3'), _t('qq_bandages_a4')],
        correctAnswerIndex: 2,
        explanation: _t('qq_bandages_exp'),
      ),
      QuizQuestion(
        question: _t('qq_compress_q'),
        imagePath: 'assets/images/Absorbent_Compress_Dressings.png',
        options: [_t('qq_compress_a1'), _t('qq_compress_a2'), _t('qq_compress_a3'), _t('qq_compress_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_compress_exp'),
      ),
      QuizQuestion(
        question: _t('qq_tape_q'),
        imagePath: 'assets/images/Adhesive_Tape.png',
        options: [_t('qq_tape_a1'), _t('qq_tape_a2'), _t('qq_tape_a3'), _t('qq_tape_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_tape_exp'),
      ),
      QuizQuestion(
        question: _t('qq_allergy_q'),
        options: [_t('qq_allergy_a1'), _t('qq_allergy_a2'), _t('qq_allergy_a3'), _t('qq_allergy_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_allergy_exp'),
      ),
      QuizQuestion(
        question: _t('qq_inspect_q'),
        options: [_t('qq_inspect_a1'), _t('qq_inspect_a2'), _t('qq_inspect_a3'), _t('qq_inspect_a4')],
        correctAnswerIndex: 2,
        explanation: _t('qq_inspect_exp'),
      ),
    ],
  ),
  Quiz(
    id: 2,
    title: _t('quiz_title_first_aid_uses'),
    description: _t('quiz_desc_first_aid_uses'),
    category: 'first_aid',
    imagePath: 'assets/images/Antibiotic_Ointment_Packets.png',
    points: 75,
    difficulty: 'intermediate',
    questions: [
      QuizQuestion(
        question: 'What is Antibiotic Ointment used for?',
        imagePath: 'assets/images/Antibiotic_Ointment_Packets.png',
        options: [
          'To stop bleeding',
          'To help prevent infections and promote healing in minor cuts and burns',
          'To measure body temperature',
          'To treat allergic reactions',
        ],
        correctAnswerIndex: 1,
        explanation: 'Antibiotic ointment helps prevent infections and promote healing in minor cuts and burns.',
      ),
      QuizQuestion(
        question: 'What does an Emergency Blanket do?',
        imagePath: 'assets/images/Emergency_Blanket.png',
        options: [
          'Stops bleeding',
          'Reflects up to 90% of body heat back to prevent hypothermia',
          'Cleans wounds',
          'Measures vital signs',
        ],
        correctAnswerIndex: 1,
        explanation: 'An emergency blanket can reflect up to 90% of body heat back to the user, preventing hypothermia in survival situations.',
      ),
      QuizQuestion(
        question: 'What is a Breathing Barrier primarily used for?',
        imagePath: 'assets/images/Breathing_Barrier_(with_one-way_valve).png',
        options: [
          'To measure breathing rate',
          'To create a protective layer between rescuer and victim during CPR',
          'To treat asthma',
          'To clean wounds',
        ],
        correctAnswerIndex: 1,
        explanation: 'A breathing barrier is primarily used in CPR to create a protective layer between a rescuer and a victim during rescue breaths.',
      ),
      QuizQuestion(
        question: 'How do you activate an Instant Cold Compress?',
        imagePath: 'assets/images/Instant_Cold_Compress.png',
        options: [
          'Freeze it before use',
          'Shake the pack and squeeze firmly to break the inner pouch of water',
          'Add water to it',
          'Microwave it',
        ],
        correctAnswerIndex: 1,
        explanation: 'To use an instant cold compress, shake the pack and squeeze firmly to break the inner pouch of water inside.',
      ),
      QuizQuestion(
        question: 'What does Hydrocortisone Cream treat?',
        imagePath: 'assets/images/Hydrocortisone_Ointment.png',
        options: [
          'Bleeding wounds',
          'Skin conditions that cause swelling, redness, itching and rashes',
          'Burns',
          'Fractures',
        ],
        correctAnswerIndex: 1,
        explanation: 'Hydrocortisone cream treats skin conditions that cause swelling, redness, itching and rashes.',
      ),
      QuizQuestion(
        question: 'What is a Gauze Roll used for?',
        imagePath: 'assets/images/Gauze_Roll+Roller_Bandage.png',
        options: [
          'To measure body temperature',
          'To cover injuries, absorb fluids, and hold dressings in place',
          'To stop bleeding directly',
          'To treat burns',
        ],
        correctAnswerIndex: 1,
        explanation: 'A gauze roll is an absorbent bandage used for wound care to cover injuries, absorb fluids, and hold dressings in place.',
      ),
      QuizQuestion(
        question: 'What is an Oral Thermometer used for?',
        imagePath: 'assets/images/Oral_Thermometer.png',
        options: [
          'To measure body temperature',
          'To stop bleeding',
          'To treat wounds',
          'To clean injuries',
        ],
        correctAnswerIndex: 0,
        explanation: 'An oral thermometer is placed under the tongue to measure body temperature.',
      ),
      QuizQuestion(
        question: 'What can a Triangular Bandage be used for?',
        imagePath: 'assets/images/Triangular_Bandage.png',
        options: [
          'To measure temperature',
          'To create slings for arm injuries or support sprains',
          'To stop bleeding',
          'To treat burns',
        ],
        correctAnswerIndex: 1,
        explanation: 'Due to its larger size, a triangular bandage can be used to create slings for arm injuries or support sprains.',
      ),
    ],
  ),
  Quiz(
    id: 3,
    title: _t('quiz_title_first_aid_maintenance'),
    description: _t('quiz_desc_first_aid_maintenance'),
    category: 'first_aid',
    imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
    points: 60,
    difficulty: 'intermediate',
    questions: [
      QuizQuestion(
        question: 'What should be done with expired first-aid supplies?',
        options: ['Keep them as backups', 'Replace them immediately', 'Store them separately', 'Donate them'],
        correctAnswerIndex: 1,
        explanation: 'Expired first-aid supplies should be replaced immediately to ensure effectiveness when needed.',
      ),
      QuizQuestion(
        question: 'Where is an appropriate place to store a first-aid kit?',
        options: ['Locked in a drawer', 'In easily accessible locations', 'Near heat sources', 'Outside the home'],
        correctAnswerIndex: 1,
        explanation: 'First-aid kits should be kept in easily accessible locations where emergencies are most likely to occur.',
      ),
      QuizQuestion(
        question: 'Why is personalizing a first-aid kit important?',
        options: [
          'It makes the kit larger',
          'It reduces cost',
          'It ensures the kit meets specific health needs',
          'It replaces Red Cross recommendations',
        ],
        correctAnswerIndex: 2,
        explanation: 'Personalizing a first-aid kit ensures that you have the right supplies for your specific situation.',
      ),
      QuizQuestion(
        question: 'What should be done after using items from a first-aid kit?',
        options: ['Clean the kit only', 'Replace used items', 'Seal the kit', 'Move the kit to storage'],
        correctAnswerIndex: 1,
        explanation: 'After using items from a first-aid kit, you must ensure that all items are replenished to keep the kit ready.',
      ),
      QuizQuestion(
        question: 'True or False: First-aid kits should be kept out of reach of children.',
        options: ['True', 'False'],
        correctAnswerIndex: 0,
        explanation: 'True. While first-aid kits should be easily accessible for adults, they should be kept out of reach of children.',
      ),
    ],
  ),
];

// Risk Recognition Quizzes
List<Quiz> get riskRecognitionQuizzes => [
  Quiz(
    id: 4,
    title: _t('quiz_title_understanding_risk'),
    description: _t('quiz_desc_understanding_risk'),
    category: 'safety',
    imagePath: 'assets/images/Emergency_Blanket.png',
    points: 75,
    difficulty: 'intermediate',
    questions: [
      QuizQuestion(
        question: _t('qq_hazard_q'),
        options: [_t('qq_hazard_a1'), _t('qq_hazard_a2'), _t('qq_hazard_a3'), _t('qq_hazard_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_hazard_exp'),
      ),
      QuizQuestion(
        question: 'What are static risks?',
        options: [
          'Risks that change over time',
          'Location-based risks that remain constant',
          'Risks that only occur at night',
          'Risks related to movement',
        ],
        correctAnswerIndex: 1,
        explanation: 'Static risks are location-based risks that remain relatively constant, such as living in a flood-prone area.',
      ),
      QuizQuestion(
        question: 'What are dynamic risks?',
        options: [
          'Risks that never change',
          'Time-based, evolving risks that change as the situation develops',
          'Risks only in buildings',
          'Risks related to static electricity',
        ],
        correctAnswerIndex: 1,
        explanation: 'Dynamic risks are time-based, evolving risks that change as the disaster situation develops.',
      ),
      QuizQuestion(
        question: 'Which of the following is an environmental hazard?',
        options: ['Misinformation', 'Water, debris, unstable ground', 'Building collapse', 'Crowding'],
        correctAnswerIndex: 1,
        explanation: 'Environmental hazards include water, debris, unstable ground, and other natural elements that pose danger.',
      ),
      QuizQuestion(
        question: 'What should you scan first in any environment for situational awareness?',
        options: ['Other people', 'Exit routes and potential hazards', 'Your phone', 'The weather'],
        correctAnswerIndex: 1,
        explanation: 'For situational awareness, you should first scan for exit routes and potential hazards in your immediate environment.',
      ),
    ],
  ),
  Quiz(
    id: 5,
    title: _t('quiz_title_vulnerability'),
    description: _t('quiz_desc_vulnerability'),
    category: 'safety',
    imagePath: 'assets/images/Emergency_Blanket.png',
    points: 60,
    difficulty: 'intermediate',
    questions: [
      QuizQuestion(
        question: 'Which groups are considered high-risk during disasters?',
        options: [
          'Only adults',
          'Elderly, children, disabled, and pregnant women',
          'Only children',
          'Only the elderly',
        ],
        correctAnswerIndex: 1,
        explanation: 'High-risk groups include the elderly, children, disabled individuals, and pregnant women.',
      ),
      QuizQuestion(
        question: _t('qq_personal_safety_q'),
        options: [_t('qq_personal_safety_a1'), _t('qq_personal_safety_a2'), _t('qq_personal_safety_a3'), _t('qq_personal_safety_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_personal_safety_exp'),
      ),
      QuizQuestion(
        question: 'What factors should be considered when prioritizing risks?',
        options: [
          'Only the likelihood of danger',
          'Likelihood vs Impact',
          'Only the impact',
          'The time of day',
        ],
        correctAnswerIndex: 1,
        explanation: 'Risk prioritization should consider both the likelihood of the risk occurring and its potential impact on safety.',
      ),
      QuizQuestion(
        question: 'What should you be aware of regarding vulnerable groups?',
        options: [
          'Only their age',
          'Power supply access, food access, and mobility needs',
          'Only their medical conditions',
          'Their income level',
        ],
        correctAnswerIndex: 1,
        explanation: 'When identifying vulnerable groups, be aware of their access to power supply, food access, and mobility needs.',
      ),
    ],
  ),
];

// Psychological First Aid Quizzes
List<Quiz> get psychologicalFirstAidQuizzes => [
  Quiz(
    id: 6,
    title: _t('quiz_title_pfa_basics'),
    description: _t('quiz_desc_pfa_basics'),
    category: 'communication',
    imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
    points: 80,
    difficulty: 'advanced',
    questions: [
      QuizQuestion(
        question: _t('qq_pfa_q'),
        options: [_t('qq_pfa_a1'), _t('qq_pfa_a2'), _t('qq_pfa_a3'), _t('qq_pfa_a4')],
        correctAnswerIndex: 1,
        explanation: _t('qq_pfa_exp'),
      ),
      QuizQuestion(
        question: 'What should you say to someone in distress?',
        options: [
          '"Everything will be fine"',
          '"You are not alone, help is nearby"',
          '"Don\'t worry about it"',
          '"It could be worse"',
        ],
        correctAnswerIndex: 1,
        explanation: 'Instead of saying "everything will be fine," say "you are not alone, help is nearby" which is more realistic and supportive.',
      ),
      QuizQuestion(
        question: 'What is a grounding technique for self-stabilization?',
        options: [
          'Running away',
          'Name 5 things you see, 3 you hear (grounding through senses)',
          'Closing your eyes',
          'Holding your breath',
        ],
        correctAnswerIndex: 1,
        explanation: 'Grounding through senses (naming 5 things you see, 3 you hear) helps bring focus to the present moment and reduce panic.',
      ),
      QuizQuestion(
        question: 'What mindset helps avoid catastrophic thinking?',
        options: [
          '"What if everything goes wrong"',
          '"What can I do right now"',
          '"This is hopeless"',
          '"I can\'t handle this"',
        ],
        correctAnswerIndex: 1,
        explanation: 'Focusing on "what can I do right now" helps avoid catastrophic thinking and provides actionable steps.',
      ),
      QuizQuestion(
        question: 'How can you help slow down a panicking group?',
        options: [
          'Panic with them',
          'Redirect attention to simple tasks and speak calmly',
          'Ignore them',
          'Yell at them to stop',
        ],
        correctAnswerIndex: 1,
        explanation: 'To slow down a panicking group, redirect their attention to simple tasks and speak calmly to help them focus.',
      ),
    ],
  ),
];

// Health, Hygiene & Disease Prevention Quizzes
List<Quiz> get healthHygieneQuizzes => [
  Quiz(
    id: 7,
    title: _t('quiz_title_disease_prevention'),
    description: _t('quiz_desc_disease_prevention'),
    category: 'safety',
    imagePath: 'assets/images/Antiseptic_Wipes.png',
    points: 85,
    difficulty: 'advanced',
    questions: [
      QuizQuestion(
        question: 'Why do diseases spread more easily after disasters?',
        options: [
          'Only because of contaminated water',
          'Water contamination, overcrowding, poor sanitation, and disrupted healthcare access',
          'Only because of poor sanitation',
          'Only because of overcrowding',
        ],
        correctAnswerIndex: 1,
        explanation: 'Diseases spread more easily after disasters due to multiple factors: water contamination, overcrowding, poor sanitation, and disrupted healthcare access.',
      ),
      QuizQuestion(
        question: 'What are common post-disaster diseases?',
        options: [
          'Only respiratory infections',
          'Diarrhoeal diseases, skin infections, respiratory infections, and vector-borne diseases',
          'Only skin infections',
          'Only vector-borne diseases',
        ],
        correctAnswerIndex: 1,
        explanation: 'Common post-disaster diseases include diarrhoeal diseases, skin infections, respiratory infections, and vector-borne diseases.',
      ),
      QuizQuestion(
        question: 'What is important for safe water after a disaster?',
        options: [
          'Drinking directly from any source',
          'Water boiling and treatment basics',
          'Only filtering',
          'Only adding salt',
        ],
        correctAnswerIndex: 1,
        explanation: 'After a disaster, water should be boiled and treated to ensure it is safe for consumption.',
      ),
      QuizQuestion(
        question: 'What helps with infection control at the community level?',
        options: [
          'Only mask usage',
          'Isolation awareness, mask usage, crowd spacing, and cleaning shared spaces',
          'Only crowd spacing',
          'Only cleaning',
        ],
        correctAnswerIndex: 1,
        explanation: 'Infection control at the community level includes isolation awareness, mask usage, crowd spacing, and cleaning shared spaces.',
      ),
      QuizQuestion(
        question: 'What should you do during scene safety assessment?',
        options: [
          'Rush in immediately',
          'Assess when to approach vs retreat, avoid secondary injuries',
          'Ignore the scene',
          'Wait for others',
        ],
        correctAnswerIndex: 1,
        explanation: 'During scene safety assessment, you should assess when to approach vs retreat and avoid secondary injuries to yourself.',
      ),
    ],
  ),
  Quiz(
    id: 8,
    title: _t('quiz_title_disaster_injuries'),
    description: _t('quiz_desc_disaster_injuries'),
    category: 'first_aid',
    imagePath: 'assets/images/Gauze_Pads.png',
    points: 70,
    difficulty: 'intermediate',
    questions: [
      QuizQuestion(
        question: 'What are common disaster-related injuries?',
        options: [
          'Only cuts',
          'Cuts, wounds, fractures, drowning risks, crush injuries, heat exhaustion, and hypothermia',
          'Only fractures',
          'Only drowning',
        ],
        correctAnswerIndex: 1,
        explanation: 'Common disaster-related injuries include cuts, wounds, fractures, drowning risks, crush injuries, heat exhaustion, and hypothermia.',
      ),
      QuizQuestion(
        question: 'What should you recognize about food spoilage when power is lost?',
        options: [
          'Food is always safe',
          'Food spoilage recognition and safe food handling',
          'Only refrigerated food spoils',
          'Food never spoils',
        ],
        correctAnswerIndex: 1,
        explanation: 'When power is lost, you need to recognize food spoilage and practice safe food handling to prevent illness.',
      ),
    ],
  ),
];

// Evacuation & Shelter Skills Quizzes
List<Quiz> get evacuationQuizzes => [
  Quiz(
    id: 9,
    title: _t('quiz_title_emergency_planning'),
    description: _t('quiz_desc_emergency_planning'),
    category: 'safety',
    imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
    points: 65,
    difficulty: 'beginner',
    questions: [
      QuizQuestion(
        question: 'Where should you have emergency plans?',
        options: ['Only at home', 'At work, home, and outside', 'Only at work', 'Only outside'],
        correctAnswerIndex: 1,
        explanation: 'You should have emergency plans for different locations: at work, at home, and when outside.',
      ),
      QuizQuestion(
        question: 'What should an emergency plan include?',
        options: [
          'Only evacuation routes',
          'Evacuation routes, meeting points, emergency contacts, and supplies',
          'Only emergency contacts',
          'Only supplies',
        ],
        correctAnswerIndex: 1,
        explanation: 'An emergency plan should include evacuation routes, meeting points, emergency contacts, and necessary supplies.',
      ),
    ],
  ),
];

// Combine all quizzes
List<Quiz> get allQuizzes => [
  ...firstAidQuizzes,
  ...riskRecognitionQuizzes,
  ...psychologicalFirstAidQuizzes,
  ...healthHygieneQuizzes,
  ...evacuationQuizzes,
];

// Get quizzes by category
List<Quiz> getQuizzesByCategory(String category) {
  return allQuizzes.where((q) => q.category == category).toList();
}

// Get quizzes by difficulty
List<Quiz> getQuizzesByDifficulty(String difficulty) {
  return allQuizzes.where((q) => q.difficulty == difficulty).toList();
}
