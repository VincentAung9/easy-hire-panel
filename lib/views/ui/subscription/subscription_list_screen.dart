import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:study/constant.dart';
import 'package:study/controller/ui/subscription_controller.dart';
import 'package:study/helpers/theme/app_style.dart';
import 'package:study/helpers/utils/mixins/ui_mixin.dart';
import 'package:study/helpers/utils/utils.dart';
import 'package:study/helpers/widgets/my_breadcrumb.dart';
import 'package:study/helpers/widgets/my_breadcrumb_item.dart';
import 'package:study/helpers/widgets/my_container.dart';
import 'package:study/helpers/widgets/my_spacing.dart';
import 'package:study/helpers/widgets/my_text.dart';
import 'package:study/images.dart';
import 'package:study/models/employer_payment.dart';
import 'package:study/models/subscription_model.dart';
import 'package:study/views/layouts/layout.dart';

class SubscriptionListScreen extends StatefulWidget {
  const SubscriptionListScreen({super.key});

  @override
  State<SubscriptionListScreen> createState() => _SubscriptionListScreenState();
}

class _SubscriptionListScreenState extends State<SubscriptionListScreen>
    with SingleTickerProviderStateMixin, UIMixin {
  late SubscriptionController controller;

  @override
  void initState() {
    controller = Get.put(SubscriptionController());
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
                      "Employer Payments",
                      fontSize: 18,
                      fontWeight: 600,
                    ),
                    MyBreadcrumb(
                      children: [
                        MyBreadcrumbItem(name: 'Client'),
                        MyBreadcrumbItem(
                            name: 'Employer Payments', active: true),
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
                              label: MyText.bodyMedium('Employer',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Employee',
                                  fontWeight: 600)),
                          DataColumn(
                              label:
                                  MyText.bodyMedium('Fees', fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Payment Method',
                                  fontWeight: 600)),
                          DataColumn(
                              label: MyText.bodyMedium('Paid At',
                                  fontWeight: 600)),
                          DataColumn(
                              label:
                                  MyText.bodyMedium('Action', fontWeight: 600)),
                        ],
                        columnSpacing: 155,
                        horizontalMargin: 50,
                        rowsPerPage: 10,
                        dataRowMaxHeight: 60,
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class MyData extends DataTableSource with UIMixin {
  List<SubscriptionModel> subscription = [];

  MyData(this.subscription);

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => subscription.length;

  @override
  int get selectedRowCount => 0;

  @override
  DataRow getRow(int index) {
    SubscriptionModel data = subscription[index];

    return DataRow(
      cells: [
        DataCell(Row(
          children: [
            MyContainer.rounded(
              width: 40,
              height: 40,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              paddingAll: 0,
              child: Image.asset(
                  Images.avatars[index % Images.avatars.length + 2]),
            ),
            MySpacing.width(8),
            MyText.bodyMedium(
              data.teacherName,
              fontWeight: 600,
            ),
          ],
        )),
        DataCell(Row(
          children: [
            MyContainer.rounded(
              width: 40,
              height: 40,
              clipBehavior: Clip.antiAliasWithSaveLayer,
              paddingAll: 0,
              child: Image.network(Images.employees[index]),
            ),
            MySpacing.width(8),
            MyText.bodyMedium(
              Name.employees[index],
              fontWeight: 600,
            ),
          ],
        )),
        DataCell(
          MyText.bodyMedium(
            "SGD 300${index}",
            fontWeight: 600,
          ),
        ),
        DataCell(Center(
          child: Image.network(
            paymentMethodLogos[index],
            height: 26,
            width: 26,
          ),
        )),
        DataCell(MyText.bodyMedium(
          Utils.getDateStringFromDateTime(data.subscribedAt),
          fontWeight: 600,
        )),
        DataCell(
          InkWell(
            onTap: () => gotoDetailScreen(EmployerPayment(
              index: index,
              employer: data.teacherName,
              employee: Name.employees[index],
              fees: 3000 + index,
              employeeImage: Images.employees[index],
              employerImage: Images.avatars[index % Images.avatars.length + 2],
              paymentMethod: paymentMethods[index],
            )),
            borderRadius: BorderRadius.circular(100),
            child: MyContainer(
              padding: MySpacing.xy(12, 4),
              borderRadiusAll: 100,
              color: contentTheme.secondary.withAlpha(40),
              child: Row(
                children: [
                  MyText.bodyMedium(
                    "View",
                    color: contentTheme.secondary,
                    fontWeight: 600,
                  ),
                  MySpacing.width(8),
                  Icon(
                    LucideIcons.eye,
                    size: 20,
                    color: contentTheme.secondary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void gotoDetailScreen(EmployerPayment employerPayment) {
    Get.toNamed('/admin/employer_payments/detail', arguments: {
      "employerPayment": employerPayment,
    });
  }
}
