import 'package:json_annotation/json_annotation.dart';

part 'education.g.dart';

/// Education synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Education {
  const Education({
    required this.title,
    required this.description,
    required this.categoryEdu,
    required this.startYear,
    this.endYear,
    this.isOngoing = false,
    this.skills = '',
    this.thumbnail,
    this.id,
    this.categoryEduDisplay = '',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);

  @JsonKey(includeToJson: false)
  final int? id;
  final String title;
  final String description;
  final String categoryEdu;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryEduDisplay;
  final int startYear;
  final int? endYear;
  @JsonKey(defaultValue: false)
  final bool isOngoing;
  @JsonKey(defaultValue: '')
  final String skills;
  final String? thumbnail;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  /// Daftar skill dari string "a, b, c".
  List<String> get skillList => skills
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  String get levelLabel =>
      categoryEduDisplay.isEmpty ? categoryEdu : categoryEduDisplay;

  String get periodLabel =>
      '$startYear - ${isOngoing ? 'Sekarang' : (endYear?.toString() ?? '-')}';

  Map<String, dynamic> toJson() => _$EducationToJson(this);
}
