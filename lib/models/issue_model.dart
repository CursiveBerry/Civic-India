import 'package:civic_indian/models/enums.dart';
import 'package:equatable/equatable.dart' show Equatable;
import 'package:geopoint/geopoint.dart';

class IssueModel extends Equatable {
  final String id, title, description, category, cityId, address, reporterId;
  final GeoPoint location;
  final List<String> imageUrls;
  final Severity severity;
  final IssueStatus status;
  final String? aiSummary, petition, duplicateOf;
  final bool isAnonymous;
  final int upVoteCount, commentCount;
  final DateTime? createdAt, updatedAt;

  const IssueModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.cityId,
    required this.address,
    required this.reporterId,
    required this.location,
    this.imageUrls = const [],
    required this.severity,
    required this.status,
    this.aiSummary,
    this.petition,
    this.duplicateOf,
    this.isAnonymous = false,
    this.upVoteCount = 0,
    this.commentCount = 0,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    status,
    severity,
    upVoteCount,
    commentCount,
    petition,
    aiSummary,
    imageUrls,
    updatedAt,
  ];
}
