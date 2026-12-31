/**
 * Official Scamora Theme Configuration
 * Domain: Legal Awareness & Scam Protection
 */

export const colors = {
  midnightBlack: '#05090D',
  deepNavy: '#061B2B',
  emeraldGreen: '#00C98B',
  electricBlue: '#087BC2',
  neonCyan: '#19D9F2',
  skyBlue: '#69CFFF',
  white: '#FFFFFF',
  warningYellow: '#FFD54F',
  dangerRed: '#FF647C',

  // Semantic aliases
  background: '#05090D',
  surface: '#061B2B',
  primary: '#00C98B',
  secondary: '#087BC2',
  accent: '#19D9F2',
  info: '#69CFFF',
  textPrimary: '#FFFFFF',
  textSecondary: '#69CFFF',
  warning: '#FFD54F',
  danger: '#FF647C',
};

export const typography = {
  fontFamily: {
    regular: 'System',
    medium: 'System',
    semiBold: 'System',
    bold: 'System',
    mono: 'monospace',
  },
  fontSize: {
    xs: 12,
    sm: 14,
    md: 16,
    lg: 18,
    xl: 22,
    xxl: 28,
    display: 34,
  },
  lineHeight: {
    xs: 16,
    sm: 20,
    md: 24,
    lg: 26,
    xl: 30,
    xxl: 36,
    display: 42,
  },
  fontWeight: {
    regular: '400',
    medium: '500',
    semiBold: '600',
    bold: '700',
  },
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
  xxl: 48,
};

export const borderRadius = {
  xs: 4,
  sm: 8,
  md: 12,
  lg: 16,
  xl: 24,
  pill: 9999,
};

export const shadows = {
  sm: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.25,
    shadowRadius: 4,
    elevation: 2,
  },
  md: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.35,
    shadowRadius: 8,
    elevation: 5,
  },
  lg: {
    shadowColor: '#000000',
    shadowOffset: { width: 0, height: 8 },
    shadowOpacity: 0.45,
    shadowRadius: 16,
    elevation: 10,
  },
  glowCyan: {
    shadowColor: '#19D9F2',
    shadowOffset: { width: 0, height: 0 },
    shadowOpacity: 0.35,
    shadowRadius: 12,
    elevation: 6,
  },
  glowEmerald: {
    shadowColor: '#00C98B',
    shadowOffset: { width: 0, height: 0 },
    shadowOpacity: 0.35,
    shadowRadius: 12,
    elevation: 6,
  },
};

export const theme = {
  colors,
  typography,
  spacing,
  borderRadius,
  shadows,
};

export default theme;
