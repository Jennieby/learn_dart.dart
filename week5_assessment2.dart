 
import 'dart:io';
// To-Do List Application
void main() {
  ToDoManager manager = ToDoManager(nextID: 1, tasks: []);
  while (true) {
    print('To-Do List App');
    print("1. Add Task");
    print("2. View Tasks");
    print("3. Mark Task as Done");
    print("4. Delete Task");
    print("5. Exit");
    String? userChoice = stdin.readLineSync();
    switch (userChoice) {
      case "1":
        print("Enter task description:");
        String? description = stdin.readLineSync();
        if (description != null && description.isNotEmpty) {
          manager.addTask(description);
        } else {
          print("Description cannot be empty.");
        }
      break;
      case "2":
        manager.viewTasks();
      break;
      case "3":
        print('Enter the ID of the task to mark as done:');
        int? id = int.tryParse(stdin.readLineSync()!);
        if(id != null){
          manager.markTaskAsDone(id);
        }
      break;
      case "4":
        print('Enter the ID of the task to delete:');
        int? id = int.tryParse(stdin.readLineSync()!);
        if(id != null){
          manager.deleteTask(id);
        }
      break;
      case "5":
        print("Goodbye! Have a productive day!");
        return; 
      default:
        print("Invalid input. Please enter a number between 1 and 5.");
    }
  }
}
// Task Class
class Task {
  // Fields
  int id ;
  String description;
  bool isDone;
  DateTime createdAt;
  DateTime? completedAt;
  // Constructor
  Task(this.id, this.description)
    :this.isDone = false, this.createdAt = DateTime.now();
  // Mark As Done Method
  void markAsDone(){
    isDone = true;
    completedAt = DateTime.now();
  }
  @override
  // Display task details as string Method
  String toString() {
    String status;
    if (isDone) {
      status = "[x]";
    } else {
      status = "[ ]";
    }
    return status + id.toString() + " - " + description;
  }
}
// ToDoManager Class
class ToDoManager {
  int nextID;
  List<Task> tasks;
  ToDoManager({required this.nextID, required this.tasks});
  // Add Task Method
  void addTask(String description){
    Task newTask = Task(nextID, description);
    newTask.isDone = false;
    tasks.add(newTask);
    nextID = nextID + 1;
    print("Task added successfully!");
  }
  // View Tasks Method
  void viewTasks(){
    if(tasks.isEmpty){
      print('No task available');
    } else{
      for (var task in tasks) {
        print(task.toString());
      }
    }
  }
  // Mark Task as Done Method
  void markTaskAsDone(int id) {
    for (var task in tasks) {
      if (task.id == id) {
        if (task.isDone) {
          print('Task already done.');
        } else {
          task.markAsDone();
          print('Task marked as done!');
        }
        return; 
      }
    }
    print('Task not found.');
  }
  // Delete Task Method
  void deleteTask(int id){
    for (var task in tasks) {
    if (task.id == id) {
      tasks.remove(task); 
      print("Task deleted successfully!");
      return;
    }
    }
    print("Invalid ID. No task found.");
  }
}
 