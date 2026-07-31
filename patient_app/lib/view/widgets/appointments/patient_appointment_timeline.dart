import 'package:flutter/material.dart';
import '../../../services/appointment_service.dart';
import '../../../utils/functions_uses.dart';

class PatientAppointmentTimeline extends StatelessWidget {
  final String patientId;

  const PatientAppointmentTimeline({
    Key? key,
    required this.patientId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return StreamBuilder<List<AppointmentRecord>>(
      stream: AppointmentService.streamPatientAppointments(patientId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF16833D)),
          );
        }

        final appointments = snapshot.data ?? [];

        if (appointments.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFC2E96A)),
            ),
            child: Text(
              'No active appointments. Book a consultation below.',
              style: style_(fontSize: 13, color: Colors.grey.shade700),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live Consultations & Appointments',
              style: style_(
                fontSize: width * 0.042,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF005014),
              ),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: appointments.length,
              separatorBuilder: (ctx, i) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final apt = appointments[i];
                Color statusColor = const Color(0xFF16833D);
                if (apt.status == 'Pending') statusColor = Colors.orange.shade800;
                if (apt.status == 'Accepted') statusColor = const Color(0xFF16833D);
                if (apt.status == 'Rejected' || apt.status == 'Cancelled') {
                  statusColor = Colors.red.shade700;
                }

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: statusColor, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: statusColor.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: statusColor.withOpacity(0.15),
                        child: Icon(Icons.person, color: statusColor, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  apt.doctorName,
                                  style: style_(
                                    fontSize: width * 0.038,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF005014),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: statusColor.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    apt.status,
                                    style: style_(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: statusColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${apt.specialty} • ${apt.timeSlot}',
                              style: style_(
                                fontSize: width * 0.029,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey.shade700,
                              ),
                            ),
                            if (apt.estimatedWaitTime != null)
                              Text(
                                'Est. Wait Time: ${apt.estimatedWaitTime}',
                                style: style_(
                                  fontSize: width * 0.027,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF16833D),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
