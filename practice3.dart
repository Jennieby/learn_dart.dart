/*So here's the question. I actually wanted us to do it together but I guess we will work on it individually. Then we will compare the outcomes. It is an asynchronous function.
 
Write a Dart program that simulates checking bus arrival times.
Requirements:
Create an asynchronous function getBusArrival(String bus) that:
Waits 2 seconds (Future.delayed).
If the bus is "Bus 1", return "Arriving in 5 minutes".
If the bus is "Bus 2", return "Arriving in 10 minutes".
For any other bus, throw an exception "No schedule available for $bus".
In main():
Create a list of buses: ["Bus 1", "Bus 2", "Bus 3"].
Loop through each bus and call getBusArrival.
Print the result if found, otherwise print the error message.*/

void main() async {
  List<String> buses = ["Bus 1", "Bus 2", "Bus 3", "Bus 1", "Bus 0", "Bus 3"];

  for (String bus in buses) {
   print(bus = await getBusArrival(bus));
  }
}

Future<String> getBusArrival(String bus) async {
  await Future.delayed(Duration(seconds: 2));

  if (bus == "Bus 1") {
    return "Arriving in 5 minutes";
  } else if (bus == "Bus 2") {
    return "Arriving in 10 minutes";
  } else if (bus == "Bus 3") {
    return "no schedule for ${bus}";
  } else {
    return "No such bus exist";
  }
}
