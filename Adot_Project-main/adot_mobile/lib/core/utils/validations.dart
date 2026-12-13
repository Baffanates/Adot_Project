import 'package:easy_localization/easy_localization.dart';

String? validateFirstName(String? firstName) {
  if (firstName == null) {
    return "requiredField".tr();
  }
  if (firstName.isEmpty) {
    return "requiredField".tr();
  }
  if (firstName.length < 3 || firstName.length > 50) {
    return "firstNameLength".tr();
  }

  return null; // Indicates successful validation
}

String? validateLastName(String? lastName) {
  if (lastName == null) {
    return "requiredField".tr();
  }
  if (lastName.isEmpty) {
    return "requiredField".tr();
  }
  if (lastName.length < 3 || lastName.length > 50) {
    return "lastNameLength".tr();
  }
  return null; // Indicates successful validation
}

String? validateEmail(String? email) {
  if (email != null && email.isNotEmpty) {
    // Regular expression for a simple email validation
    final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
    if (!emailRegex.hasMatch(email)) {
      return "invalidEmailFormat".tr();
    }
  }
  return null; // Indicates successful validation or empty email
}

String? validateEmail2(String? email) {
  // Regular expression for a simple email validation
  final emailRegex = RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$');
  if (!emailRegex.hasMatch(email!)) {
    return "invalidEmailFormat".tr();
  }
  return null; // Indicates successful validation or empty email
}

String? validatePhoneNumber(String? phoneNumber) {
  if (phoneNumber == null) {
    return "requiredPhoneNumber".tr();
  }

  // Regular expression for Ethiopian phone number validation
  final ethiopianPhoneRegex = RegExp(r'^(?:\+2519\d{8}|09\d{8})$');
  if (!ethiopianPhoneRegex.hasMatch(phoneNumber)) {
    return "invalidPhoneNumber".tr();
  }

  return null; // Indicates successful validation
}

String? validatePassword(String? password) {
  if (password == null) {
    return "requiredPassword".tr();
  }
  // Password requirements
  // final hasUppercase = RegExp(r'[A-Z]').hasMatch(password);
  // final hasLowercase = RegExp(r'[a-z]').hasMatch(password);
  // final hasDigit = RegExp(r'[0-9]').hasMatch(password);
  // final hasSpecialChar = RegExp(r'[!@#\$%^&*_]').hasMatch(password);

  if (password.length < 4) {
    return "passwordLength".tr();
  }
  // if (!hasUppercase) {
  //   return "uppercaseLetter".tr();
  // }
  // if (!hasLowercase) {
  //   return "lowercaseLetter".tr();
  // }
  // if (!hasDigit) {
  //   return "numberInPassword".tr();
  // }
  // if (!hasSpecialChar) {
  //   return "specialCharInPassword".tr();
  // }
  return null; // Indicates successful validation
}

String? validateWeek(String? week) {
  if (week != null && week != '') {
    if (int.parse(week) > 13 || int.parse(week) < 1) {
      return 'invalidWeek'.tr();
    }
  }

  return null; // Indicates successful validation
}

String? validateAge(String? age) {
  if (age == null || age.isEmpty) {
    return null;
  }
  int ageint = int.parse(age);
  if (ageint < 18 || ageint > 50) {
    return 'ageValidation'.tr();
  }
  return null;
}

String? validateNumberOfChildren(String? number) {
  if (number == null || number.isEmpty) {
    return null;
  }
  int numberInt = int.parse(number);
  if (numberInt < 0 || numberInt > 70) {
    return 'childrenValidation'.tr();
  }
  return null;
}
