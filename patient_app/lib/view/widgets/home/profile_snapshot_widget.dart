import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/profile/pradhumnew_myprofile.dart';

class ProfileSnapshotWidget extends StatelessWidget {
  const ProfileSnapshotWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE8FAE7),
            Color(0xFFD7F3B8),
            Color(0xFFF7FFEE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFF16833D), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFF16833D),
                    child: const Icon(Icons.person, color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => Text(
                          data.patient_name.value.isNotEmpty
                              ? data.patient_name.value
                              : 'Valued Patient',
                          style: style_(
                            fontSize: width * 0.042,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                      ),
                      Obx(
                        () => Text(
                          'ID: ${data.patient_ID.value.isNotEmpty ? data.patient_ID.value : 'PADHE35100'}',
                          style: style_(
                            fontSize: width * 0.03,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF16833D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.edit_note_rounded,
                    color: Color(0xFF005014), size: 28),
                onPressed: () {
                  Get.to(() => MyProfilePage());
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),
          // Grid metrics
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => _buildInfoPill('Blood', data.patient_blood_group.value.isNotEmpty ? data.patient_blood_group.value : 'B+', width)),
              Obx(() => _buildInfoPill('Age', data.patient_age.value.isNotEmpty ? '${data.patient_age.value} yrs' : '65 yrs', width)),
              Obx(() => _buildInfoPill('Height', data.patientHeight.value, width)),
              Obx(() => _buildInfoPill('Weight', data.patientWeight.value, width)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(() => _buildInfoDetail('BMI', data.patientBmi.value, width)),
              Obx(() => _buildInfoDetail('Insurance', data.patientInsurance.value, width)),
            ],
          ),
          const SizedBox(height: 10),
          Obx(
            () => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Conditions: ${data.patientMedicalConditions.value}',
                style: style_(
                  fontSize: width * 0.029,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF005014),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoPill(String label, String value, double width) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFC2E96A)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: style_(
              fontSize: width * 0.025,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: style_(
              fontSize: width * 0.03,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoDetail(String label, String value, double width) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Text(
              '$label: ',
              style: style_(
                fontSize: width * 0.027,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            Expanded(
              child: Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style_(
                  fontSize: width * 0.029,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
