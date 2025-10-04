class Job {
  final String title;
  final String company;
  final String location;
  final String salary;
  final String logoUrl;
  final bool isUrgent;
  String? backgroundUrl;
  final int hired;
  final int applied;

  Job({
    required this.title,
    required this.company,
    required this.location,
    required this.salary,
    required this.logoUrl,
    required this.hired,
    required this.applied,
    this.isUrgent = false,
    this.backgroundUrl,
  });
}

final List<Job> jobs = [
  Job(
    title: 'Caregiver',
    company: 'Easy Hire Co.ltd',
    location: 'Singapore',
    salary: '1,200',
    backgroundUrl: "assets/job/caregiver.jpg",
    logoUrl: "assets/job/easy_hire.png",
    isUrgent: true,
    hired: 12,
    applied: 20,
  ),
  Job(
    title: 'Nanny',
    company: 'Care Your Child Co.ltd',
    location: 'Malaysia',
    salary: '1,000',
    backgroundUrl: "assets/job/nanny.jpg",
    logoUrl: "assets/job/kid_care.webp",
    hired: 4,
    applied: 16,
  ),
  Job(
    title: 'Maid',
    company: 'Care Your Home Co.ltd',
    location: 'Singapore',
    salary: '800',
    backgroundUrl: "assets/job/maid.jpg",
    logoUrl: "assets/job/home_care.webp",
    hired: 68,
    applied: 30,
  ),
];
