/*2.You are designing a BankAccount class.
Add deposit(double amount) and withdraw(double amount) methods.
Ensure withdrawal cannot exceed the balance.
Test by creating an account and performing transactions.*/

void main() {
  var account1 = BankAccount(5000);
  print(account1.balance);
  print(account1.deposit(2000));
  print(account1.withdraw(6000));
}

class BankAccount {
  double balance;

  BankAccount(this.balance);

  double deposit(double depositAmount) {
    double newBalance = depositAmount + balance;
    return newBalance;
  }

  double withdraw(double withdrawAmount) {
    if (withdrawAmount > balance) {
      print("Insuficient Funds");

    }double newBalance = balance - withdrawAmount;
    return newBalance;
  }
}
