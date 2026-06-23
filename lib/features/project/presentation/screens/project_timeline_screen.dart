import 'package:flutter/material.dart';

import '../../domain/entities/project_entity.dart';
import '../../domain/entities/project_stage.dart';

class ProjectTimelineScreen extends StatelessWidget {
  final ProjectEntity project;

  const ProjectTimelineScreen({
    super.key,
    required this.project,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Project Timeline",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// HEADER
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

                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.work,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          project.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          project.creatorName,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${project.currentStage.index + 1}/7",
                      style: const TextStyle(
                        color: Color(0xFF6C63FF),
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// PROGRESS CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(16),
                border: Border.all(
                  color:
                  Colors.deepPurple.shade100,
                ),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Project Progress",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  LinearProgressIndicator(
                    value:
                    (project.currentStage.index + 1) /
                        7,
                    minHeight: 10,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${project.currentStage.index + 1} of 7 stages completed",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: ListView(
                children: [

                  _timelineItem(
                    "Payment Successful",
                    ProjectStage.paymentSuccessful,
                  ),

                  _timelineItem(
                    "Project Assigned",
                    ProjectStage.projectAssigned,
                  ),

                  _timelineItem(
                    "Script Uploaded",
                    ProjectStage.scriptUploaded,
                  ),

                  _timelineItem(
                    "Script Approved",
                    ProjectStage.scriptApproved,
                  ),

                  _timelineItem(
                    "Raw Video Uploaded",
                    ProjectStage.rawVideoUploaded,
                  ),

                  _timelineItem(
                    "Raw Video Approved",
                    ProjectStage.rawVideoApproved,
                  ),

                  _timelineItem(
                    "Final Delivery",
                    ProjectStage.finalDelivery,
                    isLast: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timelineItem(
      String title,
      ProjectStage stage, {
        bool isLast = false,
      }) {
    final completed =
        stage.index <=
            project.currentStage.index;

    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [

        Column(
          children: [

            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: completed
                    ? Colors.green
                    : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: Icon(
                completed
                    ? Icons.check
                    : Icons.circle,
                size: 18,
                color: Colors.white,
              ),
            ),

            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: completed
                    ? Colors.green
                    : Colors.grey.shade300,
              ),
          ],
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Padding(
            padding:
            const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                    FontWeight.w600,
                    color: completed
                        ? Colors.black87
                        : Colors.grey.shade500,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  completed
                      ? "Completed Successfully"
                      : "Awaiting Completion",
                  style: TextStyle(
                    color: completed
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ],
    );
  }
}