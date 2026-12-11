/// One role in the Experience section.
class ExperienceModel {
  final String role;
  final String company;
  final String location;
  final String period;
  final List<String> bullets;

  const ExperienceModel({
    required this.role,
    required this.company,
    required this.location,
    required this.period,
    required this.bullets,
  });
}
