
import 'package:flutter_appp/database/app_database.dart';
import 'package:flutter_appp/database/todo.dart';

abstract class AppRepository {
  List<Todo> getList();
}

class AppRepositoryImplementation extends AppRepository {
  final AppDatabase db;

  AppRepositoryImplementation({required this.db});

  @override
  List<Todo> getList() => db.getList();
}