import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:study/controller/ui/students/students_list_controller.dart';
import 'package:study/helpers/theme/app_style.dart';
import 'package:study/helpers/utils/mixins/ui_mixin.dart';
import 'package:study/helpers/utils/utils.dart';
import 'package:study/helpers/widgets/my_breadcrumb.dart';
import 'package:study/helpers/widgets/my_breadcrumb_item.dart';
import 'package:study/helpers/widgets/my_container.dart';
import 'package:study/helpers/widgets/my_spacing.dart';
import 'package:study/helpers/widgets/my_text.dart';
import 'package:study/images.dart';
import 'package:study/models/employee.dart';
import 'package:study/models/student_list_model.dart';
import 'package:study/views/layouts/layout.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen>
    with SingleTickerProviderStateMixin, UIMixin {
  late StudentListController controller;

  @override
  void initState() {
    controller = Get.put(StudentListController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Layout(
      child: GetBuilder(
        init: controller,
        builder: (controller) {
          return Column(
            children: [
              Padding(
                padding: MySpacing.x(flexSpacing),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyText.titleMedium(
                      "Employee List",
                      fontSize: 18,
                      fontWeight: 600,
                    ),
                    MyBreadcrumb(
                      children: [
                        MyBreadcrumbItem(name: 'Admin'),
                        MyBreadcrumbItem(name: 'Employee List', active: true),
                      ],
                    ),
                  ],
                ),
              ),
              MySpacing.height(flexSpacing),
              Padding(
                padding: MySpacing.x(flexSpacing),
                child: Column(
                  children: [
                    if (controller.data != null)
                      PaginatedDataTable(
                        source: controller.data!,
                        columns: [
                          DataColumn(
                              label: MyText.bodyMedium('Employee',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Age', fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Phone No.',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Language',
                                  fontWeight: 600)),
                          DataColumn(
                              label:
                                  MyText.bodyMedium('Type', fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('QC Status',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Visa Status',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Document Status',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Available',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Applied Jobs',
                                  fontWeight: 600)),
                          DataColumn(
                              label:
                                  MyText.bodyMedium('Action', fontWeight: 600)),
                        ],
                        columnSpacing: 110,
                        horizontalMargin: 50,
                        rowsPerPage: 10,
                        dataRowMaxHeight: 60,
                      ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}

class MyData extends DataTableSource with UIMixin {
  List<Employee> studentData = [];

  MyData(this.studentData);

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => studentData.length;

  @override
  int get selectedRowCount => 0;

  @override
  DataRow getRow(int index) {
    Employee data = studentData[index];

    return DataRow(
      cells: [
        DataCell(Row(
          children: [
            MyContainer.rounded(
              paddingAll: 0,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              child: Image.network(
                Images.employees[index],
                height: 40,
              ),
            ),
            MySpacing.width(12),
            MyText.bodyMedium(
              data.fullName,
              fontWeight: 600,
            ),
          ],
        )),
        DataCell(MyText.bodyMedium(
          "${data.age}",
          fontWeight: 600,
        )),
        DataCell(MyText.bodyMedium(
          "${data.phoneNumber}",
          fontWeight: 600,
        )),
        DataCell(MyText.bodyMedium(
          "${data.speakingLanguage}".replaceAll("[", "").replaceAll("]", ""),
          fontWeight: 600,
        )),
        DataCell(MyText.bodyMedium(
          "${data.jobType}",
          fontWeight: 600,
        )),
        DataCell(Container(
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: data.qcStatus == "Pass"
                ? Colors.green
                : data.qcStatus == "Pending"
                    ? Colors.grey
                    : Colors.red,
          ),
          child: MyText.bodyMedium(
            "${data.qcStatus}",
            fontWeight: 600,
            color: Colors.white,
          ),
        )),
        DataCell(MyText.bodyMedium(
          "${data.visaStatus}",
          fontWeight: 600,
        )),
        DataCell(MyText.bodyMedium(
          "${data.documentsStatus}".replaceAll("[", "").replaceAll("]", ""),
          fontWeight: 600,
        )),
        DataCell(MyText.bodyMedium(
          "${data.isAvailable ? "Yes" : "No"}",
          fontWeight: 600,
        )),
        DataCell(Center(
          child: MyText.bodyMedium(
            "${data.appliedJobsCount}",
            fontWeight: 600,
          ),
        )),
        DataCell(Row(
          children: [
            InkWell(
              onTap: () => gotoEdit(),
              child: Icon(
                LucideIcons.edit,
                size: 20,
              ),
            ),
            MySpacing.width(8),
            InkWell(
              onTap: () => gotoDetail(data, index),
              child: Icon(
                LucideIcons.eye,
                size: 20,
              ),
            ),
            MySpacing.width(8),
            InkWell(
              onTap: () => gotoStudentAdd(),
              child: Icon(
                LucideIcons.plusCircle,
                size: 20,
              ),
            ),
          ],
        ))
      ],
    );
  }

  void gotoStudentAdd() {
    Get.toNamed('/admin/employees/add');
  }

  void gotoEdit() {
    Get.toNamed('/admin/employees/edit');
  }

  void gotoDetail(Employee employee, int index) {
    Get.toNamed('/admin/employees/detail', arguments: {
      "employee": employee,
      "index": index,
    });
  }
}
