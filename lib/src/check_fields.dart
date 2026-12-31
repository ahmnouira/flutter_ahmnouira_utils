class AppErrorsFr {
  static const required = 'est obligatoire!';
}

String checkAuthFields(String? email, String? password) {
  String error = '';
  if (email == null || password == null) {
    error = 'Fields are required!';
  } else if (email.isEmpty) {
    error = 'Email required!';
  } else if (password.isEmpty) {
    error = 'Password required!';
  }

  return error;
}

String checkAuthFieldsFR(String? email, String? password) {
  String error = '';
  if (email == null || password == null) {
    error = 'Fields are required!';
  } else if (email.isEmpty) {
    error = 'Email ${AppErrorsFr.required}';
  } else if (password.isEmpty) {
    error = 'Mot de passe ${AppErrorsFr.required}';
  }

  return error;
}

String checkField(String key, String? field) {
  String error = '';
  if (field == null) {
    error = '$key required!';
  } else if (field.isEmpty) {
    error = '$key required!';
  }

  return error;
}

String checkFields(Map<String, String> fields) {
  String error = '';
  for (final field in fields.keys) {
    error = checkField(field, fields[field]);
    if (error.isNotEmpty) {
      break;
    }
  }

  return error;
}
