import 'package:clinic_system/core/constants/app_sizes.dart';
import 'package:clinic_system/core/extensions/context_extensions.dart';
import 'package:clinic_system/features/dashboard/presentation/widgets/appointment_card.dart';
import 'package:flutter/widgets.dart';

class AppointmentsSection extends StatelessWidget {
  const AppointmentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> appointments = [
      {
        'patientName': 'Ahmed Ali',
        'time': '10:00 AM',
        'doctorName': 'Dr. Sara',
        'status': context.tr.confirmed,
      },
      {
        'patientName': 'Mona Adel',
        'time': '11:30 AM',
        'doctorName': 'Dr. Omar',
        'status': context.tr.pending,
      },
      {
        'patientName': 'Youssef Mohamed',
        'time': '01:00 PM',
        'doctorName': 'Dr. Hany',
        'status': context.tr.cancelled,
      },
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr.todayAppointments, style: context.textTheme.titleLarge),
        const SizedBox(height: AppSizes.spacingMedium),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: appointments.length,
          separatorBuilder: (_, _) =>
              const SizedBox(height: AppSizes.spacingMedium),
          itemBuilder: (context, index) {
            final appointment = appointments[index];

            return AppointmentCard(
              patientName: appointment['patientName']!,
              time: appointment['time']!,
              doctorName: appointment['doctorName']!,
              status: appointment['status']!,
            );
          },
        ),
      ],
    );
  }
}
