class TrainingItem {
  final String title;
  final String description;
  final String? imagePath;

  TrainingItem({required this.title, required this.description, this.imagePath});
}

class TrainingModuleContent {
  final String title;
  final String description;
  final List<TrainingItem> items;

  TrainingModuleContent({required this.title, required this.description, required this.items});
}

final firstAidKitModule = TrainingModuleContent(
  title: 'How to Assemble A First-Aid Kit',
  description: 'A well-stocked first-aid kit is a handy tool to have in case of emergencies. This lesson will teach you how to assemble your own first-aid kit which you can keep in your home, work or in your car!',
  items: [
    TrainingItem(
      title: 'Absorbent Compress Dressings',
      description: 'Used to support the healing of heavy wounds.',
      imagePath: 'assets/images/Absorbent_Compress_Dressings.png',
    ),
    TrainingItem(
      title: 'Adhesive Bandages',
      description: 'Common bandages for minor cuts and scrapes.',
      imagePath: 'assets/images/Adhesive_Bandages.png',
    ),
    TrainingItem(
      title: 'Adhesive Cloth Tape',
      description: 'Used to secure wound dressings and bandages in place.',
      imagePath: 'assets/images/Adhesive_Tape.png',
    ),
    TrainingItem(
      title: 'Antibiotic Ointment',
      description: 'Helps prevent infections and promote healing in minor cuts and burns.',
      imagePath: 'assets/images/Antibiotic_Ointment_Packets.png',
    ),
    TrainingItem(
      title: 'Antiseptic Wipes',
      description: 'Used to clean wounds and prevent infection.',
      imagePath: 'assets/images/Antiseptic_Wipes.png',
    ),
    TrainingItem(
      title: 'Aspirin',
      description: 'A drug used to treat mild to moderate pain, inflammation or arthritis.',
      imagePath: 'assets/images/Packets_of_Aspirin.png',
    ),
    TrainingItem(
      title: 'Emergency Blanket',
      description: 'Reflects up to 90% of body heat back to the user to prevent hypothermia.',
      imagePath: 'assets/images/Emergency_Blanket.png',
    ),
    TrainingItem(
      title: 'Breathing Barrier',
      description: 'A safety device used in CPR that creates a protective layer between rescuer and victim.',
      imagePath: 'assets/images/Breathing_Barrier_(with_one-way_valve).png',
    ),
    TrainingItem(
      title: 'Instant Cold Compress',
      description: 'Shake and squeeze to activate. Used to reduce swelling and pain.',
      imagePath: 'assets/images/Instant_Cold_Compress.png',
    ),
    TrainingItem(
      title: 'Hydrocortisone Ointment',
      description: 'Treats skin conditions that cause swelling, redness, itching and rashes.',
      imagePath: 'assets/images/Hydrocortisone_Ointment.png',
    ),
    TrainingItem(
      title: 'Latex Gloves',
      description: 'Protects both the rescuer and the victim from fluid transmission and infection.',
      imagePath: 'assets/images/Latex_Gloves.png',
    ),
    TrainingItem(
      title: 'Gauze Roll',
      description: 'Absorbent bandage used to cover injuries and hold dressings in place.',
      imagePath: 'assets/images/Gauze_Roll+Roller_Bandage.png',
    ),
    TrainingItem(
      title: 'Sterile Gauze Pads',
      description: 'Used for cleaning wounds and as a sterile covering.',
      imagePath: 'assets/images/Gauze_Pads.png',
    ),
    TrainingItem(
      title: 'Oral Thermometer',
      description: 'Placed under the tongue to measure body temperature.',
      imagePath: 'assets/images/Oral_Thermometer.png',
    ),
    TrainingItem(
      title: 'Triangular Bandage',
      description: 'Can be used to create slings for arm injuries or support sprains.',
      imagePath: 'assets/images/Triangular_Bandage.png',
    ),
    TrainingItem(
      title: 'Tweezers',
      description: 'Used for removing splinters or debris from wounds.',
      imagePath: 'assets/images/Tweezers.png',
    ),
     TrainingItem(
      title: 'Emergency Instructions',
      description: 'Guide for basic first aid procedures.',
      imagePath: 'assets/images/Emergency_First-Aid_Instructions.png',
    ),
  ],
);
