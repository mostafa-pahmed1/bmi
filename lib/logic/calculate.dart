class Calculate {
  final String gender;
  final double height;
  final double weight;
  final double age;

  Calculate({
    required this.gender,
    required this.height,
    required this.weight,
    required this.age,
  });

  static double calculateBMI(double height, double weight) {
    return weight / ((height / 100) * (height / 100));
  }

  static String getResult(double height, double weight) {
    double bmi = calculateBMI(height, weight);

    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi < 25) {
      return 'Normal';
    } else if (bmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  static String getInterpretation(double height, double weight) {
    double bmi = calculateBMI(height, weight);

    if (bmi < 18.5) {
      return 'You have a lower than normal body weight.';
    } else if (bmi < 25) {
      return 'You have a normal body weight.';
    } else if (bmi < 30) {
      return 'You have a higher than normal body weight.';
    } else {
      return 'You have obesity. Try to exercise more.';
    }
  }
}
