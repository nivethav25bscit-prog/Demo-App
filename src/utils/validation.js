/**
 * Scamora Form Validation Utilities
 * Validates name, email, password, and matching confirm password.
 */

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export function validateName(name) {
  const trimmed = typeof name === 'string' ? name.trim() : '';
  if (!trimmed) {
    return 'Please enter your full name.';
  }
  if (trimmed.length < 2) {
    return 'Name must be at least 2 characters long.';
  }
  return null;
}

export function validateEmail(email) {
  const trimmed = typeof email === 'string' ? email.trim() : '';
  if (!trimmed) {
    return 'Please enter your email address.';
  }
  if (!EMAIL_REGEX.test(trimmed)) {
    return 'Please enter a valid email address (e.g. name@example.com).';
  }
  return null;
}

export function validatePassword(password) {
  const value = typeof password === 'string' ? password : '';
  if (!value) {
    return 'Please enter your password.';
  }
  if (value.length < 6) {
    return 'Password must be at least 6 characters long.';
  }
  if (!/[A-Za-z]/.test(value) || !/\d/.test(value)) {
    return 'Password must include at least one letter and one number.';
  }
  return null;
}

export function validateConfirmPassword(password, confirmPassword) {
  const confirm = typeof confirmPassword === 'string' ? confirmPassword : '';
  if (!confirm) {
    return 'Please confirm your password.';
  }
  if (confirm !== password) {
    return 'Passwords do not match.';
  }
  return null;
}

export function validateLoginForm({ email, password }) {
  const errors = {
    email: validateEmail(email),
    password: validatePassword(password),
  };

  const isValid = !errors.email && !errors.password;
  return { isValid, errors };
}

export function validateRegisterForm({
  name,
  email,
  password,
  confirmPassword,
  acceptedTerms = true,
}) {
  const errors = {
    name: validateName(name),
    email: validateEmail(email),
    password: validatePassword(password),
    confirmPassword: validateConfirmPassword(password, confirmPassword),
    terms: acceptedTerms
      ? null
      : 'Please accept the Terms and Conditions to continue.',
  };

  const isValid =
    !errors.name &&
    !errors.email &&
    !errors.password &&
    !errors.confirmPassword &&
    !errors.terms;

  return { isValid, errors };
}

export default {
  validateName,
  validateEmail,
  validatePassword,
  validateConfirmPassword,
  validateLoginForm,
  validateRegisterForm,
};
