import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class LiveQueueWidget extends StatelessWidget {
  final Function(String patientId)? onPatientTap;

  const LiveQueueWidget({Key? key, this.onPatientTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffA1D8FF), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff005AC4).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Live Firestore Appointment Queue",
                style: TextStyle(
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff005AC4),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xffB2E4FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Realtime Stream',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff005AC4),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('appointments')
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xff005AC4)),
                );
              }

              final docs = snapshot.data?.docs ?? [];

              if (docs.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Center(
                    child: Text('No active appointment requests in queue.',
                        style: TextStyle(color: Colors.black54)),
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: docs.length,
                separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                itemBuilder: (ctx, i) {
                  final data = docs[i].data() as Map<String, dynamic>;
                  final docId = docs[i].id;
                  final patientName = data['patientName'] ?? 'Patient';
                  final patientId = data['patientId'] ?? 'PADHE35100';
                  final timeSlot = data['timeSlot'] ?? '10:30 AM';
                  final type = data['consultationType'] ?? 'Physical';
                  final status = data['status'] ?? 'Pending';
                  final symptoms = data['symptoms'] ?? 'General Consultation';

                  final isEmergency = type == 'Emergency';

                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isEmergency
                          ? const Color(0xffFFF0F0)
                          : const Color(0xffF8FCFF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isEmergency
                            ? Colors.red.shade400
                            : const Color(0xffB2E4FF),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: isEmergency
                                  ? Colors.red.shade100
                                  : const Color(0xffB2E4FF),
                              child: Icon(
                                isEmergency
                                    ? Icons.warning_amber_rounded
                                    : Icons.person,
                                color: isEmergency
                                    ? Colors.red.shade800
                                    : const Color(0xff005AC4),
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        patientName,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xff005AC4),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: status == 'Accepted'
                                              ? Colors.green.shade700
                                              : status == 'Pending'
                                                  ? Colors.orange.shade800
                                                  : Colors.red.shade700,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          status,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'ID: $patientId • $type ($timeSlot)',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                  Text(
                                    symptoms,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey.shade600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (status == 'Pending') ...[
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red.shade700,
                                  side: BorderSide(color: Colors.red.shade400),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                ),
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('appointments')
                                      .doc(docId)
                                      .update({'status': 'Rejected'});
                                },
                                child: const Text('Reject',
                                    style: TextStyle(fontSize: 11)),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff005AC4),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 4),
                                ),
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('appointments')
                                      .doc(docId)
                                      .update({
                                    'status': 'Accepted',
                                    'estimatedWaitTime': '15 mins',
                                  });
                                  onPatientTap?.call(patientId);
                                },
                                child: const Text('Accept & Consult',
                                    style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
