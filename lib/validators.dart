String? validateEmail(String? value) {
  if (value == null || !value.contains('@')) {
    return 'Ingrese un correo válido';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.length < 6) {
    return 'La contraseña debe tener al menos 6 caracteres';
  }
  return null;
}