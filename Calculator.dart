// EVANGELISTA, ANGELIKA ISHI R.
// IT302
// SIMPLE CALCULATOR PROGRAM

void main() {
  // instead of using perimeter, gumamit na lang po ako ng list para sa mga operations

  List<String> operations = ["+", "-", "*", "/"];

  // since hindi ko pa po alam paano maginput, naghardcoded na lang ako
  // nagtry po ako magpaturo ke gpt kaso nagsusuggest siya ng dartio or darthtml. 
  // since hindi ko pa po alam paano gamitin 'yon, naghardcoded na lang ako for this activity
  
  double num1 = 13;
  double num2 = 0; 

  print("---Simple Calculator---\n");
  
  // nagbase po ako rito sa last activity natin nung thursday.

  for (String operation in operations) {
    double? result = calculateResult(num1, num2, operation);
    if (result == null) {
      print("$num1 $operation $num2 = Error (Cannot divide by zero)\n");
    } else {
      print("$num1 $operation $num2 = $result\n");
    }
  }
}

double? calculateResult(double num1, double num2, String operations) {
  double result;

  // i used if else dito tas nagthrow ako ng exception for division para maghandle ng zero error
  // tapos exception din if nag use ng other operation

  if (operations == "+") {
    result = num1 + num2;
  } 
  else if (operations == "-") {
    result = num1 - num2;
  } 
  else if (operations == "*") {
    result = num1 * num2;
  } 
  else if (operations == "/") {
    if (num2 == 0) {
      return null;
    }
    result = num1 / num2;
  } 
  else {
    throw Exception("Unknown operation: $operations");
  }

  return result;
}
