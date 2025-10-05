/*Create a console based todo list programUsers should be able to:
1. Add Task
2. View Task
3. Delete Task
4. Mark as Done
5. Exit

SAMPLE FLOW
To-Do List Manager
*/
import 'dart:io';

void main() {
  TaskManager toDoList = TaskManager();

  print("Task Manager Console App");
  while (true) {
    print(
      "To-Do List Menu \n 1. Add Task \n 2. View Tasks \n 3. Mark Task as Done \n 4. Delete Task\n 5. Exit",
    );
    String? userMenuSelection = stdin.readLineSync();
    switch (userMenuSelection) {
      // Add Task
      case "1":
        print("Enter the description of the task");
        String? taskDescription = stdin.readLineSync();
        if (taskDescription != null && taskDescription.isNotEmpty) {
          toDoList.addTask(taskDescription);
        } else {
          print("Task description cannot be empty");
        }

      // View Tasks
      case "2":
        toDoList.veiwTask();

      // Mark Task as Done
      case "3":
        print("Enter the ID of the task you want to mark as done");
        int? taskDoneID = int.tryParse(stdin.readLineSync()!);
        if (taskDoneID != null) {
          toDoList.markAsDone(taskDoneID);
        }

      // Delete Task
      case "4":
        print("Enter the ID of the task you want to delete");
        int? deleteTaskID = int.tryParse(stdin.readLineSync()!);
        if (deleteTaskID != null) {
          toDoList.deleteTask(deleteTaskID);
        }

      // Exit
      case "5":
        print("Goodbye!");
        return;
      default:
        print("Invalid Input. Enter a number between 1-5");
    }
  }
}

class Task {
  String taskDescription;
  int taskID;
  bool isDone;

  Task(this.taskDescription, this.taskID, {this.isDone = false});

  void markAsDone() {
    isDone = true;
  }

  // This stops the "instance of task" from printing out when task in tasks is printed
  @override
  String toString() {
    String taskStatus;
    if (isDone == false) {
      taskStatus = "[ ]";
    } else {
      taskStatus = "[x]";
    }
    return "$taskStatus $taskID - $taskDescription";
  }
}

class TaskManager {
  List tasks = [];
  int ID = 1;
  // Add Task
  void addTask(String taskDescription) {
    Task newTask = Task(taskDescription, ID);
    tasks.add(newTask);
    ID++;
    print("Task added successfully");
  }

  // View Task
  void veiwTask() {
    if (tasks.isEmpty) {
      print("There are no tasks in the To-Do List to display");
    } else {
      for (var task in tasks) {
        print(task);
      }
    }
  }

  // Delete Task
  void deleteTask(int ID) {
    for (var task in tasks) {
      if (ID == task.taskID) {
        tasks.remove(task);
        print("Task deleted successfully");
        return;
      }
    }
    print("Invalid ID");
  }

  // Mark as Done
  void markAsDone(int ID) {
    for (var task in tasks) {
      if (ID == task.taskID) {
        task.markAsDone();
        print("Task done!");
        return;
      }
    }
    print("Invalid ID");
  }
}
