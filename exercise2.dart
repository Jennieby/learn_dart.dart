// find the largest number in an array of numbers
void main() { 
  
  List<int> arrays= [1200, 1001, 1001,299,12234,1222];
  
  int largestNumber = arrays[0];
  
  for (var numbers in arrays){
    if (numbers > largestNumber){largestNumber=numbers;}
  }
  
  print(largestNumber);
}


