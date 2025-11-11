// String? validator(String? value, bool isEmail, {bool isConfirm = false}) {
//   // ✅ Empty Check
//   if (value == null || value.isEmpty) {
//     isEmail
//         ? emailError.value = "Email cannot be empty"
//         : isConfirm
//         ? confPassError.value = "Confirm Password cannot be empty"
//         : passError.value = "Password cannot be empty";
//     return '';
//   }
//
//   // ✅ Confirm Password Check
//   if (isConfirm) {
//     return value != passC.text
//         ? (confPassError.value = "Password does not match")
//         : (confPassError.value = "");
//   }
//
//   // ✅ Regex Match
//   final regex = isEmail ? StaticString.emailRegex : StaticString.passRegex;
//
//   if (!regex.hasMatch(value)) {
//     isEmail
//         ? emailError.value = "Enter a valid email"
//         : passError.value =
//     "Password must contain A-Z, a-z, 0-9 & min 6 chars";
//     return '';
//   }
//
//   // ✅ Clear Error
//   isEmail ? emailError.value = "" : passError.value = "";
//
//   return null;
// }
