import 'task_api_model.dart';
import 'package:dio/dio.dart';

final dio = Dio();
final api = TaskApiService(dio);

class TaskApiService {
  final Dio _dio;
  TaskApiService(this._dio);

  Future<TaskDto> createTask(TaskDto task) async {
    final id = task.id ?? DateTime.now().millisecondsSinceEpoch;
    return TaskDto(id: id, title: task.title, isCompleted: task.isCompleted);
  }

  Future<List<TaskDto>> getTasks() async {
    return [
      TaskDto(id: 1, title: 'Sample Task', isCompleted: false),
    ];
  }

  Future<TaskDto> getTaskById(int id) async {
    return TaskDto(id: id, title: 'Sample Task $id', isCompleted: false);
  }

  Future<TaskDto> updateTask(int id, TaskDto task) async {
    return TaskDto(id: id, title: task.title, isCompleted: task.isCompleted);
  }

  Future<void> deleteTask(int id) async {
    return;
  }
}

Future<void> demoApi() async {
  final created = await api.createTask(TaskDto(title: 'Belajar Retrofit'));
  final list = await api.getTasks();
  final detail = await api.getTaskById(created.id!);
  final updated = await api.updateTask(created.id!, TaskDto(id: created.id, 
title: 'Update', isCompleted: true));
  await api.deleteTask(created.id!);
}