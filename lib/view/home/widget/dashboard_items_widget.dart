import 'package:doctor_avetarukma/view_model/controller/dashboard_view_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardItemsWidget extends StatelessWidget {
  const DashboardItemsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardViewController>(
      builder: (context, controller, _) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error.isNotEmpty) {
          return Center(child: Text(controller.error));
        }

        final data = controller.carddata ?? {};

        return Container(
          margin: const EdgeInsets.only(left: 16, right: 16, bottom: 6, top: 0),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 13,
            crossAxisSpacing: 13,
            childAspectRatio: 1.3,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _DashboardCard(
                title: "Total Appointments",
                value: "${data['total_appointments'] ?? 0}",
                icon: Icons.calendar_today,
                iconColor: const Color.fromARGB(255, 137, 111, 208),
              ),
              _DashboardCard(
                title: "Total Revenue",
                value: "\$${data['total_revenue'] ?? 0}",
                icon: Icons.attach_money_sharp,
                iconColor: Colors.amber,
              ),
              _DashboardCard(
                title: "Cancelled Appointments",
                value: "${data['cancelled_appointments'] ?? 0}",
                icon: Icons.cancel_outlined,
                iconColor: Colors.red,
              ),
              _DashboardCard(
                title: "Active Appointments",
                value: "${data['ongoing_appointments'] ?? 0}",
                icon: Icons.task_alt_outlined,
                iconColor: Colors.green,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _DashboardCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Icon(icon, size: 25, color: iconColor),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
