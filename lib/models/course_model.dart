class Coursemodel {
  int id;
  String courseOutline;
  String lecturerName;
  List<String> syllabus;
  Coursemodel({
    required this.id,
    required this.courseOutline,
    required this.lecturerName,
    required this.syllabus,
  });
}

class TopicModel {
  String? topicTitle;
}
