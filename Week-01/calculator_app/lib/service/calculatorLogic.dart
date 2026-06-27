class CalculatorLogic {
  String _expression = "";

  String get expression => _expression;


  void addInput(String value) {
    if (_expression.isEmpty) {
    
      if (_isOperator(value) && value != "-") return;
    }

  
    if (_isOperator(value)) {
      if (_expression.isNotEmpty &&
          _isOperator(_expression[_expression.length - 1])) {
        _expression = _expression.substring(0, _expression.length - 1);
      }
    }

    
    if (value == ".") {
      if (_canAddDecimal() == false) return;
    }

    _expression += value;
  }

  
  void clear() {
    _expression = "";
  }

  void backspace() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
    }
  }

  String calculate() {
    try {
      if (_expression.isEmpty) return "0";

      String exp = _expression;

      
      if (_isOperator(exp[exp.length - 1])) {
        exp = exp.substring(0, exp.length - 1);
      }

      exp = exp.replaceAll('×', '*');
      exp = exp.replaceAll('÷', '/');

      double result = _evaluate(exp);

      _expression = result.toString();

      // remove .0 if whole number
      if (_expression.endsWith(".0")) {
        _expression = _expression.replaceAll(".0", "");
      }

      return _expression;
    } catch (e) {
      _expression = "";
      return "Error";
    }
  }

  // CHECK OPERATORS
  
  bool _isOperator(String c) {
    return c == "+" || c == "-" || c == "*" || c == "/";
  }

  // DECIMAL CONTROL
 
  bool _canAddDecimal() {
    int i = _expression.length - 1;

    while (i >= 0 && !_isOperator(_expression[i])) {
      if (_expression[i] == ".") return false;
      i--;
    }
    return true;
  }

 
  // EVALUATION ENGINE
 
  double _evaluate(String exp) {
    List<String> tokens = [];
    String buffer = "";

    for (int i = 0; i < exp.length; i++) {
      String c = exp[i];

      if ("0123456789.".contains(c)) {
        buffer += c;
      } else {
        if (buffer.isNotEmpty) {
          tokens.add(buffer);
          buffer = "";
        }
        tokens.add(c);
      }
    }

    if (buffer.isNotEmpty) tokens.add(buffer);

    // MULTIPLY / DIVIDE 
    for (int i = 0; i < tokens.length; i++) {
      if (tokens[i] == "*" || tokens[i] == "/") {
        double left = double.parse(tokens[i - 1]);
        double right = double.parse(tokens[i + 1]);

        double res = tokens[i] == "*" ? left * right : left / right;

        tokens[i - 1] = res.toString();
        tokens.removeAt(i);
        tokens.removeAt(i);
        i--;
      }
    }

    // ADD / SUBTRACT
    double result = double.parse(tokens[0]);

    for (int i = 1; i < tokens.length; i += 2) {
      String op = tokens[i];
      double num = double.parse(tokens[i + 1]);

      if (op == "+") {
        result += num;
      } else if (op == "-") {
        result -= num;
      }
    }

    return result;
  }
}
