import 'package:flutter/material.dart';

import '../../domain/entities/project_entity.dart';
import '../../domain/entities/project_stage.dart';
import 'project_timeline_screen.dart';

class OngoingProjectsScreen extends StatelessWidget {
  const OngoingProjectsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final projects = [
      ProjectEntity(
        name: "Summer Campaign",
        creatorName: "Alex Johnson",
        currentStage: ProjectStage.scriptApproved,
      ),

      ProjectEntity(
        name: "Product Launch",
        creatorName: "Emma Wilson",
        currentStage: ProjectStage.projectAssigned,
      ),

      ProjectEntity(
        name: "Fitness Brand Promo",
        creatorName: "Michael Lee",
        currentStage: ProjectStage.finalDelivery,
      ),
    ];

    final completedProjects = projects
        .where(
          (e) =>
      e.currentStage ==
          ProjectStage.finalDelivery,
    )
        .length;

    final activeProjects =
        projects.length -
            completedProjects;

    return Scaffold(
      backgroundColor:
      const Color(0xFFF8F9FD),

      appBar: AppBar(
        title:
        const Text("My Projects"),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),

        child: Column(
          children: [

            Container(
              padding:
              const EdgeInsets.all(20),

              decoration: BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    Color(0xFF6C63FF),
                    Color(0xFF8B5CF6),
                  ],
                ),

                borderRadius:
                BorderRadius.circular(
                    20),
              ),

              child: Row(
                mainAxisAlignment:
                MainAxisAlignment
                    .spaceAround,

                children: [

                  Column(
                    children: [
                      Text(
                        "$activeProjects",
                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Active",
                        style:
                        TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ],
                  ),

                  Column(
                    children: [
                      Text(
                        "$completedProjects",
                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                          fontSize: 24,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Completed",
                        style:
                        TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: ListView.builder(
                itemCount:
                projects.length,

                itemBuilder:
                    (context, index) {

                  final project =
                  projects[index];

                  return _projectCard(
                    context,
                    project,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectCard(
      BuildContext context,
      ProjectEntity project,
      ) {

    final progress =
        project.currentStage.index + 1;

    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 16,
      ),

      padding:
      const EdgeInsets.all(18),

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
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            project.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            project.creatorName,
            style: TextStyle(
              color:
              Colors.grey.shade700,
            ),
          ),

          const SizedBox(height: 16),

          LinearProgressIndicator(
            value: progress / 7,
            borderRadius:
            BorderRadius.circular(
                20),
          ),

          const SizedBox(height: 8),

          Text(
            "$progress of 7 stages completed",
          ),

          const SizedBox(height: 16),

          Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color:
              Colors.green.shade50,

              borderRadius:
              BorderRadius.circular(
                  20),
            ),

            child: Text(
              _getStatusText(
                project.currentStage,
              ),
              style: TextStyle(
                color:
                Colors.green.shade700,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.deepPurple,
                foregroundColor:
                Colors.white,
              ),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ProjectTimelineScreen(
                          project: project,
                        ),
                  ),
                );
              },

              child: const Text(
                "View Timeline",
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText(
      ProjectStage stage,
      ) {
    switch (stage) {

      case ProjectStage
          .paymentSuccessful:
        return "Payment Successful";

      case ProjectStage
          .projectAssigned:
        return "Project Assigned";

      case ProjectStage
          .scriptUploaded:
        return "Script Uploaded";

      case ProjectStage
          .scriptApproved:
        return "Script Approved";

      case ProjectStage
          .rawVideoUploaded:
        return "Raw Video Uploaded";

      case ProjectStage
          .rawVideoApproved:
        return "Raw Video Approved";

      case ProjectStage
          .finalDelivery:
        return "Final Delivery";
    }
  }
}