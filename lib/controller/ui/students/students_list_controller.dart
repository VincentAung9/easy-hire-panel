import 'package:flutter/material.dart';
import 'package:study/controller/my_controller.dart';
import 'package:study/models/employee.dart';
import 'package:study/models/student_list_model.dart';
import 'package:study/views/ui/students/student_list_screen.dart';

class StudentListController extends MyController {
  List<Employee> studentData = [];

  DataTableSource? data;

  final List<Map<String, dynamic>> myanmarMaidList = [
    {
      'employeeId': 'EMP001',
      'fullName': 'Ma Htay Win', // Name changed
      'age': 28,
      'country': 'Myanmar',
      'phoneNumber': '+95912345678',
      'speakingLanguage': ['Burmese', 'Basic English'],
      'jobType': 'Maid',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Ready to Apply',
      'documentsStatus': ['Passport Verified', 'Medical Cleared'],
      'isAvailable': true,
      'appliedJobsCount': 5
    },
    {
      'employeeId': 'EMP004',
      'fullName': 'Khin Maung Aye',
      'age': 41,
      'country': 'Myanmar',
      'phoneNumber': '+959345678901',
      'speakingLanguage': ['Burmese', 'Chinese'],
      'jobType': 'Caregiver',
      'qcStatus': 'Fail - Needs Correction', // Updated QC Status
      'visaStatus': 'Not Started',
      'documentsStatus': ['Incomplete Biodata'],
      'isAvailable': true,
      'appliedJobsCount': 2
    },
    {
      'employeeId': 'EMP009',
      'fullName': 'Cho Cho Lwin',
      'age': 24,
      'country': 'Myanmar',
      'phoneNumber': '+959901234567',
      'speakingLanguage': ['Burmese', 'English'],
      'jobType': 'Maid',
      'qcStatus': 'Pending', // Updated QC Status
      'visaStatus': 'Not Started',
      'documentsStatus': ['Passport Verified'],
      'isAvailable': true,
      'appliedJobsCount': 1
    },
    {
      'employeeId': 'EMP011',
      'fullName': 'Thet Htar Thuzar',
      'age': 30,
      'country': 'Myanmar',
      'phoneNumber': '+95911223344',
      'speakingLanguage': ['Burmese', 'Basic Mandarin'],
      'jobType': 'Nanny',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Approved',
      'documentsStatus': ['All Verified'],
      'isAvailable': false,
      'appliedJobsCount': 7
    },
    {
      'employeeId': 'EMP012',
      'fullName': 'Myat Lay Nwe',
      'age': 33,
      'country': 'Myanmar',
      'phoneNumber': '+95922334455',
      'speakingLanguage': ['Burmese', 'Basic English'],
      'jobType': 'Maid',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Ready to Apply',
      'documentsStatus': ['Medical Pending'],
      'isAvailable': true,
      'appliedJobsCount': 3
    },
    {
      'employeeId': 'EMP013',
      'fullName': 'Zaw Zaw Aung',
      'age': 26,
      'country': 'Myanmar',
      'phoneNumber': '+95933445566',
      'speakingLanguage': ['Burmese'],
      'jobType': 'Caregiver',
      'qcStatus': 'Pending', // Updated QC Status
      'visaStatus': 'Not Started',
      'documentsStatus': ['Incomplete Biodata'],
      'isAvailable': true,
      'appliedJobsCount': 0
    },
    {
      'employeeId': 'EMP014',
      'fullName': 'Hnin Yu Shwe',
      'age': 37,
      'country': 'Myanmar',
      'phoneNumber': '+95944556677',
      'speakingLanguage': ['Burmese', 'English', 'Thai'],
      'jobType': 'Maid',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Ready to Apply',
      'documentsStatus': ['All Verified'],
      'isAvailable': true,
      'appliedJobsCount': 12
    },
    {
      'employeeId': 'EMP015',
      'fullName': 'Min Min Latt',
      'age': 29,
      'country': 'Myanmar',
      'phoneNumber': '+95955667788',
      'speakingLanguage': ['Burmese', 'Basic Chinese'],
      'jobType': 'Nanny',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Pending Approval',
      'documentsStatus': ['Passport Verified'],
      'isAvailable': true,
      'appliedJobsCount': 4
    },
    {
      'employeeId': 'EMP016',
      'fullName': 'Ei Phyu Aung',
      'age': 25,
      'country': 'Myanmar',
      'phoneNumber': '+95966778899',
      'speakingLanguage': ['Burmese'],
      'jobType': 'Maid',
      'qcStatus': 'Fail - Needs Correction', // Updated QC Status
      'visaStatus': 'Not Started',
      'documentsStatus': ['Passport Verified', 'QC Check Failed'],
      'isAvailable': true,
      'appliedJobsCount': 1
    },
    {
      'employeeId': 'EMP017',
      'fullName': 'Kyaw Zin Win',
      'age': 43,
      'country': 'Myanmar',
      'phoneNumber': '+95977889900',
      'speakingLanguage': ['Burmese', 'Basic English'],
      'jobType': 'Caregiver',
      'qcStatus': 'Pass', // Updated QC Status
      'visaStatus': 'Approved',
      'documentsStatus': ['All Verified'],
      'isAvailable': false,
      'appliedJobsCount': 9
    }
  ];

  @override
  void onInit() {
    studentData = myanmarMaidList
        .map((e) => Employee(
            age: e['age'],
            appliedJobsCount: e["appliedJobsCount"],
            country: e["country"],
            documentsStatus: e["documentsStatus"],
            employeeId: e["employeeId"],
            fullName: e["fullName"],
            isAvailable: e["isAvailable"],
            jobType: e["jobType"],
            phoneNumber: e["phoneNumber"],
            qcStatus: e["qcStatus"],
            speakingLanguage: e["speakingLanguage"],
            visaStatus: e["visaStatus"]))
        .toList();
    data = MyData(studentData);
    update();
    super.onInit();
  }

  @override
  void onThemeChanged() {
    data = MyData(studentData);
    update();
  }
}
