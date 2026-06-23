import 'package:flutter/material.dart';

import '../../../creators/domain/entities/creator_entity.dart';
import '../../../project/presentation/screens/ongoing_projects_screen.dart';

class ProjectSummaryScreen extends StatelessWidget {
  final CreatorEntity creator;
  final String campaignName;
  final String brandName;
  final String service;
  final String budget;

  const ProjectSummaryScreen({
    super.key,
    required this.creator,
    required this.campaignName,
    required this.brandName,
    required this.service,
    required this.budget,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Project Summary"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF6C63FF),
                    Color(0xFF8B5CF6),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [

                  CircleAvatar(
                    radius: 32,
                    backgroundImage:
                    NetworkImage(
                      creator.imageUrl,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          creator.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          creator.category,
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Booking Summary",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(20),
                border: Border.all(
                  color:
                  Colors.deepPurple.shade100,
                ),
              ),
              child: Column(
                children: [

                  _summaryRow(
                    Icons.campaign,
                    "Campaign",
                    campaignName,
                  ),

                  const Divider(height: 1),

                  _summaryRow(
                    Icons.business,
                    "Brand",
                    brandName,
                  ),

                  const Divider(height: 1),

                  _summaryRow(
                    Icons.video_call,
                    "Service",
                    service,
                  ),

                  const Divider(height: 1),

                  _summaryRow(
                    Icons.currency_rupee,
                    "Budget",
                    "₹$budget",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius:
                BorderRadius.circular(16),
                border: Border.all(
                  color:
                  Colors.green.shade200,
                ),
              ),
              child: Row(
                children: [

                  Icon(
                    Icons.check_circle,
                    color:
                    Colors.green.shade700,
                  ),

                  const SizedBox(width: 12),

                  const Expanded(
                    child: Text(
                      "Your campaign request is ready to be submitted to the creator.",
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  Colors.deepPurple,
                  foregroundColor:
                  Colors.white,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                        16),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const OngoingProjectsScreen(),
                    ),
                  );
                },

                child: const Text(
                  "Confirm Booking",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.deepPurple,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade700,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}