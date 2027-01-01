abstract class TaskEvent {}

class TaskCreateEvent extends TaskEvent {
  final String title;
  final String description;

  TaskCreateEvent({required this.title, required this.description});
}

class TaskLoadedEvent extends TaskEvent {
  TaskLoadedEvent();
}
