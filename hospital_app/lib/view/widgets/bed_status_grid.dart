import 'package:flutter/material.dart';
import '../../models/hospital_models.dart';
import '../../services/bed_management_service.dart';

class BedStatusGrid extends StatelessWidget {
  const BedStatusGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return StreamBuilder<List<BedModel>>(
      stream: BedManagementService.streamBeds(),
      builder: (context, snapshot) {
        final beds = snapshot.data ?? [];

        int availableCount =
            beds.where((b) => b.status == 'Available').length;
        int occupiedCount =
            beds.where((b) => b.status == 'Occupied').length;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xff0EA5E9), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0A2540).withOpacity(0.06),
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
                    'Hospital Bed Management',
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff0A2540),
                    ),
                  ),
                  Row(
                    children: [
                      _buildCountBadge('$availableCount Free', const Color(0xff10B981)),
                      const SizedBox(width: 6),
                      _buildCountBadge('$occupiedCount Occupied', Colors.red.shade700),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.8,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: beds.length,
                itemBuilder: (ctx, i) {
                  final bed = beds[i];
                  Color bg = const Color(0xffD1FAE5);
                  Color fg = const Color(0xff047857);

                  if (bed.status == 'Occupied') {
                    bg = const Color(0xffFEE2E2);
                    fg = Colors.red.shade900;
                  } else if (bed.status == 'Cleaning') {
                    bg = const Color(0xffFEF3C7);
                    fg = Colors.amber.shade900;
                  }

                  return Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: fg.withOpacity(0.4)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          bed.bedNumber,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: fg,
                          ),
                        ),
                        Text(
                          bed.status,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: fg,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCountBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
