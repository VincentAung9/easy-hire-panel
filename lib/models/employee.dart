class Employee {
  final String employeeId;
  final String fullName;
  final int age;
  final String country;
  final String phoneNumber;
  final List<String> speakingLanguage;
  final String jobType;
  final String qcStatus;
  final String visaStatus;
  final List<String> documentsStatus;
  final bool isAvailable;
  final int appliedJobsCount;
  Employee({
    required this.age,
    required this.appliedJobsCount,
    required this.country,
    required this.documentsStatus,
    required this.employeeId,
    required this.fullName,
    required this.isAvailable,
    required this.jobType,
    required this.phoneNumber,
    required this.qcStatus,
    required this.speakingLanguage,
    required this.visaStatus,
  });
}
