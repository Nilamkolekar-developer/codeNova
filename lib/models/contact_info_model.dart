class OfficeHourModel {
  final String day;
  final String time;
  final bool isClosed;

  const OfficeHourModel({
    required this.day,
    required this.time,
    this.isClosed = false,
  });
}

class SocialModel {
  final String title;
  final String url;

  const SocialModel({required this.title, required this.url});
}

/// Extra details for the Contact page and the footer. Change them here.
/// Email and phone number are in utils/app_constants.dart.
class ContactInfoData {
  static const String label = 'Contact us';

  // Three cards on the banner
  static const String emailNote = 'Write to us any time';
  static const String callNote = 'During office hours';
  static const String meetTitle = 'Meet online';
  static const String meetValue = 'Ask for a video call';
  static const String meetNote = 'Talk to us from anywhere';
  static const String meetMessage =
      'Hello CodeNova, I want to fix a time for an online meeting.';

  // Cards next to the form
  static const String whatsAppNote = 'Quick way to reach us';
  static const String careerTitle = 'Jobs and internships';
  static const String careerNote = 'Send your resume by email';
  static const String careerSubject = 'Resume for job or internship';
  static const String careerBody =
      'Hello CodeNova,\n\nMy resume is attached.\n\nName:\nPhone:\nSkills:\n';

  static const String hoursTitle = 'Office hours';

  // TODO: sample times. Put your real office hours.
  static const List<OfficeHourModel> hours = [
    OfficeHourModel(day: 'Monday - Friday', time: '10:00 AM - 6:30 PM'),
    OfficeHourModel(day: 'Saturday', time: 'Closed', isClosed: true),
    OfficeHourModel(day: 'Sunday', time: 'Closed', isClosed: true),
  ];

  /// Add your pages here and the buttons show in the footer. Example:
  /// SocialModel(title: 'LinkedIn', url: 'https://www.linkedin.com/company/x'),
  static const List<SocialModel> socials = [];

  // Footer headings
  static const String footerServices = 'Our services';
  static const String footerContact = 'Get in touch';
}