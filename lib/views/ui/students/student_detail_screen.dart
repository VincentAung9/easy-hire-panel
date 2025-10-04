import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:study/controller/ui/students/students_detail_controller.dart';
import 'package:study/helpers/theme/app_style.dart';
import 'package:study/helpers/utils/mixins/ui_mixin.dart';
import 'package:study/helpers/widgets/my_breadcrumb.dart';
import 'package:study/helpers/widgets/my_breadcrumb_item.dart';
import 'package:study/helpers/widgets/my_container.dart';
import 'package:study/helpers/widgets/my_flex.dart';
import 'package:study/helpers/widgets/my_flex_item.dart';
import 'package:study/helpers/widgets/my_progress_bar.dart';
import 'package:study/helpers/widgets/my_spacing.dart';
import 'package:study/helpers/widgets/my_text.dart';
import 'package:study/images.dart';
import 'package:study/models/employee.dart';
import 'package:study/views/layouts/layout.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class StudentDetailScreen extends StatefulWidget {
  const StudentDetailScreen({super.key});

  @override
  State<StudentDetailScreen> createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen>
    with SingleTickerProviderStateMixin, UIMixin {
  late StudentDetailController controller;

  @override
  void initState() {
    controller = Get.put(StudentDetailController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    try {
      final employee = Get.arguments["employee"] as Employee;
      final index = Get.arguments["index"] as int;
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
                        "Employee Detail",
                        fontSize: 18,
                        fontWeight: 600,
                      ),
                      MyBreadcrumb(
                        children: [
                          MyBreadcrumbItem(name: 'Admin'),
                          MyBreadcrumbItem(
                              name: 'Employee Detail', active: true),
                        ],
                      ),
                    ],
                  ),
                ),
                MySpacing.height(flexSpacing),
                Padding(
                  padding: MySpacing.x(flexSpacing / 2),
                  child: MyFlex(
                    children: [
                      MyFlexItem(
                          sizes: 'lg-3',
                          child: Column(
                            children: [
                              buildPersonalDetail(
                                employee,
                                index,
                              ),
                              /* MyFlexItem(
                                  sizes: 'lg-3', child:  */
                              buildSkills(employee), //),
                              /* MyFlexItem(
                                  sizes: 'lg-3',
                                  child: */
                              buildAppliedJobs(employee) //),
                            ],
                          )),
                      MyFlexItem(sizes: 'lg-9', child: buildAboutMe()),

                      /* MyFlexItem(sizes: 'lg-3', child: buildInterest()),
                      MyFlexItem(sizes: 'lg-6', child: buildSubjectChart()) */
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    } catch (e) {
      return Layout(
        child: GetBuilder(
          init: controller,
          builder: (controller) {
            return Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText.titleMedium(
                    "Employee Not Found",
                    fontSize: 18,
                    fontWeight: 600,
                  ),
                ],
              ),
            );
          },
        ),
      );
    }
  }

  Widget buildSubjectChart() {
    return MyContainer(
      borderRadiusAll: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge(
            "Score Chart :",
            fontWeight: 600,
          ),
          MySpacing.height(12),
          SfCartesianChart(
            primaryXAxis: CategoryAxis(),
            tooltipBehavior: controller.chart,
            axes: <ChartAxis>[
              NumericAxis(
                numberFormat: NumberFormat.compact(),
                majorGridLines: const MajorGridLines(width: 0),
                opposedPosition: true,
                name: 'yAxis1',
                interval: 1000,
                minimum: 0,
                maximum: 7000,
              )
            ],
            series: [
              ColumnSeries<ChartSampleData, String>(
                color: contentTheme.primary,
                animationDuration: 2000,
                spacing: 0.5,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(12),
                    topLeft: Radius.circular(12)),
                dataSource: controller.chartData,
                xValueMapper: (ChartSampleData data, _) => data.x,
                yValueMapper: (ChartSampleData data, _) => data.y,
                name: 'Unit Sold',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildInterest() {
    Widget buildInterestProgressBar(
        double progress, String title, String value, Color color) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText.bodyLarge(title, fontWeight: 600),
              MyText.bodyLarge(value, fontWeight: 600),
            ],
          ),
          MySpacing.height(12),
          MyProgressBar(
              width: 600,
              progress: progress,
              height: 8,
              radius: 4,
              inactiveColor: theme.dividerColor,
              activeColor: color),
        ],
      );
    }

    return MyContainer(
      borderRadiusAll: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge("Interested In :", fontWeight: 600),
          MySpacing.height(16),
          buildInterestProgressBar(0.4, 'Study', "60%", colorScheme.primary),
          MySpacing.height(20),
          buildInterestProgressBar(0.3, 'Cricket', "50%", contentTheme.info),
          MySpacing.height(20),
          buildInterestProgressBar(0.2, 'Music', "40%", contentTheme.warning),
          MySpacing.height(20),
          buildInterestProgressBar(
              0.49, 'Running', "65%", contentTheme.success),
          MySpacing.height(20),
          buildInterestProgressBar(
              0.41, 'Driving', "65%", contentTheme.secondary),
        ],
      ),
    );
  }

  Widget buildAboutMe() {
    Widget buildEducation(String date, String information) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyMedium(date, fontWeight: 600),
          MyText.bodyMedium(information, fontWeight: 600, xMuted: true),
        ],
      );
    }

    return MyContainer(
      borderRadiusAll: 8,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge("Documents :", fontWeight: 600),
          MySpacing.height(16),
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                spacing: 10,
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/128/2815/2815429.png",
                    height: 26,
                    width: 26,
                  ),
                  MyText.bodyLarge("CV", fontWeight: 600),
                  const Expanded(child: SizedBox()),
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24,
                  ),
                  Icon(
                    Icons.download,
                    size: 24,
                  )
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                spacing: 10,
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/128/765/765934.png",
                    height: 26,
                    width: 26,
                  ),
                  MyText.bodyLarge("Passport", fontWeight: 600),
                  const Expanded(child: SizedBox()),
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24,
                  ),
                  Icon(
                    Icons.download,
                    size: 24,
                  )
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                spacing: 10,
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/128/2815/2815429.png",
                    height: 26,
                    width: 26,
                  ),
                  MyText.bodyLarge("Work Permit", fontWeight: 600),
                  const Expanded(child: SizedBox()),
                  Icon(
                    Icons.warning,
                    color: Colors.red,
                    size: 24,
                  ),
                  Icon(
                    Icons.download,
                    size: 24,
                    color: Colors.grey.shade300,
                  )
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                spacing: 10,
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/128/3135/3135763.png",
                    height: 26,
                    width: 26,
                  ),
                  MyText.bodyLarge("Certificate", fontWeight: 600),
                  const Expanded(child: SizedBox()),
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 24,
                  ),
                  Icon(
                    Icons.download,
                    size: 24,
                    color: Colors.black,
                  )
                ],
              ),
            ),
          ),
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                spacing: 10,
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/128/3188/3188047.png",
                    height: 26,
                    width: 26,
                  ),
                  MyText.bodyLarge("Employment Contract", fontWeight: 600),
                  const Expanded(child: SizedBox()),
                  Icon(
                    Icons.warning,
                    color: Colors.red,
                    size: 24,
                  ),
                  Icon(
                    Icons.download,
                    size: 24,
                    color: Colors.grey.shade300,
                  )
                ],
              ),
            ),
          ),
          // --- Start of added License Photo Card ---
          Card(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      MyText.bodyLarge("License Photo : ", fontWeight: 600),
                      const Expanded(child: SizedBox()),
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 24,
                      ),
                      Icon(
                        Icons.download,
                        size: 24,
                        color: Colors.black,
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Image.asset(
                      // Icon for License/ID Card - example: ID card icon
                      "assets/license_photo.jpg",
                      height: 260,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: MyContainer(
                borderRadiusAll: 8,
                child: Row(
                    spacing: 20,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText.bodyLarge("Progress :", fontWeight: 600),
                      MyText.bodyLarge("Quality Checked", fontWeight: 600),
                      const Expanded(child: SizedBox()),
                      Icon(
                        Icons.check_circle,
                        size: 24,
                        color: Colors.green,
                      ),
                    ])),
          )
        ],
      ),
    );
  }

  Widget buildAppliedJobs(Employee employee) {
    return MyContainer(
      margin: EdgeInsets.only(top: 10),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge("Applied Jobs : ${employee.appliedJobsCount}",
              fontWeight: 600),
        ],
      ),
    );
  }

  Widget buildSkills(Employee employee) {
    Widget buildSkillsProgressBar(
        double progress, String title, String value, Color color) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyText.bodyLarge(title, fontWeight: 600),
              MyText.bodyLarge(value, fontWeight: 600),
            ],
          ),
          MySpacing.height(12),
          MyProgressBar(
              width: 600,
              progress: progress,
              height: 8,
              radius: 4,
              inactiveColor: theme.dividerColor,
              activeColor: color),
        ],
      );
    }

    return MyContainer(
      borderRadiusAll: 8,
      margin: EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge("Languages :", fontWeight: 600),
          MySpacing.height(16),
          ...employee.speakingLanguage.map((sl) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child:
                  buildSkillsProgressBar(0.4, sl, '80%', contentTheme.primary),
            );
          })
        ],
      ),
    );
  }

  Widget buildPersonalDetail(Employee employee, int index) {
    Widget buildDetail(IconData icon, String title, String subTitle) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 16,
            color: contentTheme.primary,
          ),
          MySpacing.width(8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText.bodyMedium(title, fontWeight: 600),
              MyText.bodyMedium(subTitle, fontWeight: 600, xMuted: true),
            ],
          ),
        ],
      );
    }

    return MyContainer(
      borderRadiusAll: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText.bodyLarge(
            "Employee Detail :",
            fontWeight: 600,
          ),
          MySpacing.height(12),
          Center(
            child: MyContainer.roundBordered(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              paddingAll: 0,
              height: 100,
              child: Image.network(
                Images.employees[index],
                fit: BoxFit.cover,
              ),
            ),
          ),
          Center(child: MyText.bodyLarge(employee.fullName, fontWeight: 600)),
          Center(
              child: MyText.bodyLarge(
            employee.jobType,
            fontWeight: 600,
            color: Color(0xFFFF914D),
          )),
          MySpacing.height(16),
          buildDetail(LucideIcons.phoneCall, 'Mobile', employee.phoneNumber),
          MySpacing.height(16),
          buildDetail(LucideIcons.users2, 'Gender', "Female"),
          MySpacing.height(16),
          buildDetail(LucideIcons.calendar, 'Age', employee.age.toString()),
          MySpacing.height(16),
          buildDetail(
              LucideIcons.mapPin, 'Address', "480, Eastern Avenue, New York"),
        ],
      ),
    );
  }
}
