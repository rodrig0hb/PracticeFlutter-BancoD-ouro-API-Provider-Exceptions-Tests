import '../models/account.dart';

double calculateTaxesByAccount ({
  required Account senderAccount, required double amount}) {
  if (amount < 5000){
    return 0;
  } 
  if(senderAccount.accountType != null) {
    if (senderAccount.accountType!.toUpperCase() == 'STANDARD' && amount >= 5000){
    return amount * 0.005;
  } else if (senderAccount.accountType!.toUpperCase() == 'GOLD' && amount >= 5000){
    return amount * 0.0033;
  } else if (senderAccount.accountType!.toUpperCase() == 'PLATINUM' && amount >= 5000){
    return amount * 0.0025;
  } else if (senderAccount.accountType!.toUpperCase() == 'BLACK' && amount >= 5000){
    return amount * 0.001;
  } else{
    return amount * 0.001;
  }
  }
  return amount;
}