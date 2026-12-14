part of 'board_bloc.dart';

final IssueRepository _repo;
final String cityId, uid;

Future<void> _load(BoardStarted e, Emitter<BoardState> emit)async {
  emit(BoardState.copyWith(status: BoardStatus.loading));
  await emit.forEach<List<IssueModel>>( _repo.watchIssues(cityId, category: BoardState.s), onData: onData)
}