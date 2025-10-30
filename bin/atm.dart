import 'dart:io';

void main() {
  int balance = 1000;
  print('Welcome to Simple ATM');
  print('Your starting balance is $balance\n');

  while (true) {
    print('Choose an option:');
    print('1. Check Balance');
    print('2. Withdraw');
    print('3. Deposit');
    print('4. Exit\n');

    stdout.write('Enter choice: ');
    String? input = stdin.readLineSync();
    int? choice = int.tryParse(input ?? '');

    if (choice == null) {
      print('Invalid choice\n');
      continue;
    }

    if (choice == 1) {
      print('Your current balance is $balance\n');
    } else if (choice == 2) {
      stdout.write('Enter amount to withdraw: ');
      String? amtInput = stdin.readLineSync();
      int? withdrawAmount = int.tryParse(amtInput ?? '');

      if (withdrawAmount == null || withdrawAmount <= 0) {
        print('Invalid amount\n');
      } else if (withdrawAmount > balance) {
        print('Insufficient balance! Your current balance is $balance\n');
      } else {
        balance -= withdrawAmount;
        print('Withdrawal successful! Your current balance is $balance\n');
      }
    } else if (choice == 3) {
      stdout.write('Enter amount to deposit: ');
      String? amtInput = stdin.readLineSync();
      int? depositAmount = int.tryParse(amtInput ?? '');

      if (depositAmount == null || depositAmount <= 0) {
        print('Invalid amount\n');
      } else {
        balance += depositAmount;
        print('Deposit successful! Your current balance is $balance\n');
      }
    } else if (choice == 4) {
      print('Thank you for using the ATM!');
    } else {
      print('Invalid choice\n');
    }
  }
}