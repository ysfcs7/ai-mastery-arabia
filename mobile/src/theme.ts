import { StyleSheet } from 'react-native';

export const colors = {
  bg: '#F7F8FA', card: '#FFFFFF', text: '#14213D', muted: '#5C6B80',
  primary: '#1B6EF3', primaryDark: '#1553BD', border: '#E1E5EB',
  success: '#1E8E4E', danger: '#C62828', warn: '#B26A00',
};

export const common = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.bg },
  content: { padding: 16, gap: 12 },
  card: { backgroundColor: colors.card, borderRadius: 14, padding: 16, borderWidth: 1, borderColor: colors.border },
  title: { fontSize: 20, fontWeight: '700', color: colors.text, writingDirection: 'rtl' },
  subtitle: { fontSize: 14, color: colors.muted, writingDirection: 'ltr' },
  body: { fontSize: 15, lineHeight: 24, color: colors.text, writingDirection: 'rtl' },
  muted: { fontSize: 13, color: colors.muted, writingDirection: 'rtl' },
  button: { backgroundColor: colors.primary, borderRadius: 12, paddingVertical: 14, paddingHorizontal: 18, alignItems: 'center' },
  buttonText: { color: '#fff', fontSize: 16, fontWeight: '700' },
  buttonOutline: { borderRadius: 12, paddingVertical: 13, paddingHorizontal: 18, alignItems: 'center', borderWidth: 1.5, borderColor: colors.primary },
  buttonOutlineText: { color: colors.primary, fontSize: 16, fontWeight: '700' },
  input: { backgroundColor: '#fff', borderWidth: 1, borderColor: colors.border, borderRadius: 12, padding: 12, fontSize: 16, color: colors.text },
  error: { color: colors.danger, fontSize: 14, writingDirection: 'rtl' },
  row: { flexDirection: 'row', alignItems: 'center', gap: 8 },
});
