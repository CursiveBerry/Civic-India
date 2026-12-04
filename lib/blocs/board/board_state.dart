// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:civic_indian/models/issue_model.dart';

enum BoardStatus { initial, loading, success, failure }

class BoardState extends Equatable {
  final BoardStatus status;
  final List<IssueModel> issues;
  final String? category;
  final String? error;

  const BoardState({
    this.status = BoardStatus.initial,
    required this.issues,
    this.category,
    this.error,
  });

  BoardState copyWith({
    BoardStatus? status,
    List<IssueModel>? issues,
    String? category,
    String? error,
  }) => BoardState(
    status: status ?? this.status,
    issues: issues ?? this.issues,
    category: category ?? this.category,
    error: error,
  );

  @override
  List<Object?> get props => [status, issues, category, error];
}
