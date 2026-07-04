class Validators {
  static String? validateRequired(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Ingrese un precio';
    }
    if (double.tryParse(value) == null) {
      return 'Ingrese un número válido';
    }
    return null;
  }
}
