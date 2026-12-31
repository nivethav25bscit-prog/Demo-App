import React, { createContext, useCallback, useContext, useEffect, useState } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { validateLoginForm, validateRegisterForm } from '../utils/validation';

const USERS_STORAGE_KEY = '@scamora/users';
const SESSION_STORAGE_KEY = '@scamora/session';

export const AuthContext = createContext(null);

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null);
  const [isLoading, setIsLoading] = useState(true);
  const [authError, setAuthError] = useState(null);

  useEffect(() => {
    let isMounted = true;

    async function restoreSession() {
      try {
        const storedSession = await AsyncStorage.getItem(SESSION_STORAGE_KEY);
        if (isMounted && storedSession) {
          setUser(JSON.parse(storedSession));
        }
      } catch (error) {
        if (isMounted) {
          setAuthError('Unable to restore local session.');
        }
      } finally {
        if (isMounted) {
          setIsLoading(false);
        }
      }
    }

    restoreSession();
    return () => {
      isMounted = false;
    };
  }, []);

  const readUsers = useCallback(async () => {
    const raw = await AsyncStorage.getItem(USERS_STORAGE_KEY);
    if (!raw) {
      return [];
    }
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed : [];
  }, []);

  const register = useCallback(
    async ({ name, email, password, confirmPassword, acceptedTerms = true }) => {
      setAuthError(null);

      const { isValid, errors } = validateRegisterForm({
        name,
        email,
        password,
        confirmPassword: confirmPassword ?? password,
        acceptedTerms,
      });

      if (!isValid) {
        const firstError =
          errors.name ||
          errors.email ||
          errors.password ||
          errors.confirmPassword ||
          errors.terms ||
          'Please check your registration details.';
        setAuthError(firstError);
        return { success: false, error: firstError };
      }

      try {
        const normalizedEmail = email.trim().toLowerCase();
        const users = await readUsers();

        const duplicate = users.some(
          (existing) => existing.email.toLowerCase() === normalizedEmail
        );
        if (duplicate) {
          const message = 'An account with this email already exists.';
          setAuthError(message);
          return { success: false, error: message };
        }

        const newUser = {
          id: `user_${Date.now()}`,
          name: name.trim(),
          email: normalizedEmail,
          password,
          createdAt: new Date().toISOString(),
        };

        const updatedUsers = [...users, newUser];
        await AsyncStorage.setItem(USERS_STORAGE_KEY, JSON.stringify(updatedUsers));

        const sessionUser = {
          id: newUser.id,
          name: newUser.name,
          email: newUser.email,
        };
        await AsyncStorage.setItem(SESSION_STORAGE_KEY, JSON.stringify(sessionUser));
        setUser(sessionUser);

        return { success: true, user: sessionUser };
      } catch (error) {
        const message = 'Registration failed. Please try again.';
        setAuthError(message);
        return { success: false, error: message };
      }
    },
    [readUsers]
  );

  const login = useCallback(
    async ({ email, password }) => {
      setAuthError(null);

      const { isValid, errors } = validateLoginForm({ email, password });
      if (!isValid) {
        const firstError =
          errors.email || errors.password || 'Please check your login details.';
        setAuthError(firstError);
        return { success: false, error: firstError };
      }

      try {
        const normalizedEmail = email.trim().toLowerCase();
        const users = await readUsers();
        const matched = users.find(
          (existing) => existing.email.toLowerCase() === normalizedEmail
        );

        if (!matched) {
          const message = 'No account found for this email address.';
          setAuthError(message);
          return { success: false, error: message };
        }

        if (matched.password !== password) {
          const message = 'Incorrect password. Please try again.';
          setAuthError(message);
          return { success: false, error: message };
        }

        const sessionUser = {
          id: matched.id,
          name: matched.name,
          email: matched.email,
        };
        await AsyncStorage.setItem(SESSION_STORAGE_KEY, JSON.stringify(sessionUser));
        setUser(sessionUser);

        return { success: true, user: sessionUser };
      } catch (error) {
        const message = 'Login failed. Please try again.';
        setAuthError(message);
        return { success: false, error: message };
      }
    },
    [readUsers]
  );

  const logout = useCallback(async () => {
    setAuthError(null);
    try {
      await AsyncStorage.removeItem(SESSION_STORAGE_KEY);
      setUser(null);
      return { success: true };
    } catch (error) {
      const message = 'Failed to log out cleanly.';
      setAuthError(message);
      return { success: false, error: message };
    }
  }, []);

  return (
    <AuthContext.Provider
      value={{
        user,
        isLoading,
        authError,
        isAuthenticated: Boolean(user),
        register,
        login,
        logout,
        clearError: () => setAuthError(null),
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
}

export default AuthContext;
