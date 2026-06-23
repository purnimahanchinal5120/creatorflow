import 'project_stage.dart';

class ProjectEntity {
  final String name;
  final String creatorName;
  final ProjectStage currentStage;

  const ProjectEntity({
    required this.name,
    required this.creatorName,
    required this.currentStage,
  });
}