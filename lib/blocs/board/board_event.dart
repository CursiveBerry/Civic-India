sealed class BoardEvent {}

class BoardStarted extends BoardEvent {
  final String cityId;
  BoardStarted(this.cityId);
}

class BoardCategoryChanged extends BoardEvent {
  final String? category;
  BoardCategoryChanged(this.category);
}
