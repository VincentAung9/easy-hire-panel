import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:study/app_constant.dart';
import 'package:study/controller/ui/students/students_add_contorller.dart';
import 'package:study/helpers/theme/app_style.dart';
import 'package:study/helpers/utils/mixins/ui_mixin.dart';
import 'package:study/helpers/widgets/my_breadcrumb.dart';
import 'package:study/helpers/widgets/my_breadcrumb_item.dart';
import 'package:study/helpers/widgets/my_button.dart';
import 'package:study/helpers/widgets/my_container.dart';
import 'package:study/helpers/widgets/my_flex.dart';
import 'package:study/helpers/widgets/my_flex_item.dart';
import 'package:study/helpers/widgets/my_spacing.dart';
import 'package:study/helpers/widgets/my_text.dart';
import 'package:study/helpers/widgets/my_text_style.dart';
import 'package:study/views/layouts/layout.dart';

class StudentEditScreen extends StatefulWidget {
  const StudentEditScreen({super.key});

  @override
  State<StudentEditScreen> createState() => _StudentEditScreenState();
}

class _StudentEditScreenState extends State<StudentEditScreen>
    with SingleTickerProviderStateMixin, UIMixin {
  late StudentAddController controller;

  @override
  void initState() {
    controller = Get.put(StudentAddController());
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
                      "Add Employee",
                      fontSize: 18,
                      fontWeight: 600,
                    ),
                    MyBreadcrumb(
                      children: [
                        MyBreadcrumbItem(name: 'Admin'),
                        MyBreadcrumbItem(name: 'Add Employee', active: true),
                      ],
                    ),
                  ],
                ),
              ),
              MySpacing.height(flexSpacing),
              Padding(
                padding: MySpacing.x(flexSpacing),
                child: MyContainer(
                  borderRadiusAll: 8,
                  paddingAll: 0,
                  child: Padding(
                    padding: MySpacing.fromLTRB(16, 14, 16, 14),
                    child: MyFlex(
                      contentPadding: false,
                      children: [
                        MyFlexItem(
                            sizes: 'lg-6',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                buildTextField('Full Name', 'Enter First Name'),
                                MySpacing.height(20),
                                buildTextField(
                                    'Phone Number', 'Enter Phone Number'),
                                MySpacing.height(20),
                                buildTextField('Age', 'Enter Age'),
                                MySpacing.height(20),
                                buildTextField('Address', 'Enter Address'),
                                MySpacing.height(20),
                                MyText.labelMedium(
                                  'Gender',
                                ),
                                MySpacing.height(8),
                                DropdownButtonFormField<Gender>(
                                  dropdownColor: colorScheme.surface,
                                  menuMaxHeight: 200,
                                  isDense: true,
                                  items: Gender.values
                                      .map(
                                        (category) => DropdownMenuItem<Gender>(
                                          value: category,
                                          child: MyText.labelMedium(
                                            category.name.capitalize!,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  icon: Icon(
                                    LucideIcons.chevronDown,
                                    size: 20,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Select Gender",
                                    hintStyle:
                                        MyTextStyle.bodySmall(xMuted: true),
                                    border: outlineInputBorder,
                                    enabledBorder: outlineInputBorder,
                                    focusedBorder: focusedInputBorder,
                                    contentPadding: MySpacing.all(14),
                                    isCollapsed: true,
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                  ),
                                  onChanged: controller.basicValidator
                                      .onChanged<Object?>(
                                    'Gender',
                                  ),
                                ),
                                MySpacing.height(20),
                                MyText.labelMedium(
                                  'License Photo',
                                ),
                                MySpacing.height(8),
                                Container(
                                  height: 160,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.grey.shade400,
                                      ),
                                      borderRadius: BorderRadius.circular(10)),
                                  width: double.infinity,
                                  padding: EdgeInsets.all(20),
                                  child: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: Image.network(
                                      "https://cdn-icons-png.flaticon.com/128/12312/12312282.png",
                                      width: 20,
                                      height: 20,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ],
                            )),
                        MyFlexItem(
                            sizes: 'lg-6',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyText.labelMedium(
                                  "Job Type",
                                ),
                                MySpacing.height(8),
                                DropdownButtonFormField<JobType>(
                                  dropdownColor: colorScheme.surface,
                                  menuMaxHeight: 200,
                                  isDense: true,
                                  items: JobType.values
                                      .map(
                                        (category) => DropdownMenuItem<JobType>(
                                          value: category,
                                          child: MyText.labelMedium(
                                            category.name.capitalize!,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  icon: Icon(
                                    LucideIcons.chevronDown,
                                    size: 20,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Select Job Type",
                                    hintStyle:
                                        MyTextStyle.bodySmall(xMuted: true),
                                    border: outlineInputBorder,
                                    enabledBorder: outlineInputBorder,
                                    focusedBorder: focusedInputBorder,
                                    contentPadding: MySpacing.all(14),
                                    isCollapsed: true,
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                  ),
                                  onChanged: controller.basicValidator
                                      .onChanged<Object?>(
                                    'Religion',
                                  ),
                                ),
                                MySpacing.height(16),
                                MyText.labelMedium(
                                  'Language',
                                ),
                                MySpacing.height(8),
                                DropdownButtonFormField<Religion>(
                                  dropdownColor: colorScheme.surface,
                                  menuMaxHeight: 200,
                                  isDense: true,
                                  items: Religion.values
                                      .map(
                                        (category) =>
                                            DropdownMenuItem<Religion>(
                                          value: category,
                                          child: MyText.labelMedium(
                                            category.name.capitalize!,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  icon: Icon(
                                    LucideIcons.chevronDown,
                                    size: 20,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Select Language",
                                    hintStyle:
                                        MyTextStyle.bodySmall(xMuted: true),
                                    border: outlineInputBorder,
                                    enabledBorder: outlineInputBorder,
                                    focusedBorder: focusedInputBorder,
                                    contentPadding: MySpacing.all(14),
                                    isCollapsed: true,
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                  ),
                                  onChanged: controller.basicValidator
                                      .onChanged<Object?>(
                                    'Religion',
                                  ),
                                ),
                                MySpacing.height(20),
                                MyText.labelMedium(
                                  'Progress',
                                ),
                                MySpacing.height(8),
                                DropdownButtonFormField<Section>(
                                  dropdownColor: colorScheme.surface,
                                  menuMaxHeight: 200,
                                  isDense: true,
                                  items: Section.values
                                      .map(
                                        (category) => DropdownMenuItem<Section>(
                                          value: category,
                                          child: MyText.labelMedium(
                                            category.name.capitalize!,
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  icon: Icon(
                                    LucideIcons.chevronDown,
                                    size: 20,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: "Select Progress",
                                    hintStyle:
                                        MyTextStyle.bodySmall(xMuted: true),
                                    border: outlineInputBorder,
                                    enabledBorder: outlineInputBorder,
                                    focusedBorder: focusedInputBorder,
                                    contentPadding: MySpacing.all(14),
                                    isCollapsed: true,
                                    floatingLabelBehavior:
                                        FloatingLabelBehavior.never,
                                  ),
                                  onChanged: controller.basicValidator
                                      .onChanged<Object?>(
                                    'Section',
                                  ),
                                ),
                                MySpacing.height(20),
                                Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyText.bodyLarge("Documents :",
                                        fontWeight: 600),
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
                                            MyText.bodyLarge("CV",
                                                fontWeight: 600),
                                            const Expanded(child: SizedBox()),
                                            Icon(
                                              Icons.upload_file,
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
                                            MyText.bodyLarge("Passport",
                                                fontWeight: 600),
                                            const Expanded(child: SizedBox()),
                                            Icon(
                                              Icons.upload_file,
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
                                            MyText.bodyLarge("Work Permit",
                                                fontWeight: 600),
                                            const Expanded(child: SizedBox()),
                                            Icon(
                                              Icons.upload_file,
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
                                              "https://cdn-icons-png.flaticon.com/128/3135/3135763.png",
                                              height: 26,
                                              width: 26,
                                            ),
                                            MyText.bodyLarge("Certificate",
                                                fontWeight: 600),
                                            const Expanded(child: SizedBox()),
                                            Icon(
                                              Icons.upload_file,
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
                                            MyText.bodyLarge(
                                                "Employment Contract",
                                                fontWeight: 600),
                                            const Expanded(child: SizedBox()),
                                            Icon(
                                              Icons.upload_file,
                                              size: 24,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                MySpacing.height(20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    MyButton(
                                      onPressed: () {},
                                      elevation: 0,
                                      padding: MySpacing.xy(20, 16),
                                      backgroundColor: contentTheme.primary,
                                      borderRadiusAll:
                                          AppStyle.buttonRadius.medium,
                                      child: MyText.bodySmall(
                                        'Save',
                                        color: contentTheme.onPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget buildTextField(
    String fieldTitle,
    String hintText,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText.labelMedium(
          fieldTitle,
        ),
        MySpacing.height(8),
        TextFormField(
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: MyTextStyle.bodySmall(xMuted: true),
            border: outlineInputBorder,
            contentPadding: MySpacing.all(16),
            isCollapsed: true,
            floatingLabelBehavior: FloatingLabelBehavior.never,
          ),
        ),
      ],
    );
  }
}
