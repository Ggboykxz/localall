class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'L\'email est obligatoire';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Veuillez entrer un email valide';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le mot de passe est obligatoire';
    }
    if (value.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le nom est obligatoire';
    }
    if (value.length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le téléphone est obligatoire';
    }
    final phoneRegex = RegExp(r'^\+241[0-9]{9}$');
    if (!phoneRegex.hasMatch(value) && !value.startsWith('0')) {
      return 'Veuillez entrer un numéro valide (ex: +241 XX XXX XX XX)';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le prix est obligatoire';
    }
    final price = double.tryParse(value);
    if (price == null || price <= 0) {
      return 'Veuillez entrer un prix valide';
    }
    return null;
  }

  static String? validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }
    final number = double.tryParse(value);
    if (number == null || number < 0) {
      return 'Veuillez entrer un nombre valide';
    }
    return null;
  }
}