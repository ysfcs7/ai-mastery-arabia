import React from 'react';
import { ActivityIndicator, Pressable, Text, View } from 'react-native';
import { colors, common } from './theme';

export function Loading() {
  return (
    <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center', padding: 24 }}>
      <ActivityIndicator size="large" color={colors.primary} />
    </View>
  );
}

export function ErrorBox({ message, onRetry }: { message: string; onRetry?: () => void }) {
  return (
    <View style={[common.card, { margin: 16, gap: 12 }]}>
      <Text style={common.error}>{message}</Text>
      {onRetry ? <Button title="إعادة المحاولة" variant="outline" onPress={onRetry} /> : null}
    </View>
  );
}

export function Button({ title, onPress, variant = 'solid', disabled = false }: {
  title: string; onPress: () => void; variant?: 'solid' | 'outline'; disabled?: boolean;
}) {
  const outline = variant === 'outline';
  return (
    <Pressable
      accessibilityRole="button"
      onPress={onPress}
      disabled={disabled}
      style={[outline ? common.buttonOutline : common.button, disabled && { opacity: 0.5 }]}
    >
      <Text style={outline ? common.buttonOutlineText : common.buttonText}>{title}</Text>
    </Pressable>
  );
}

const levelLabels: Record<string, string> = {
  beginner: 'مبتدئ (Beginner)',
  intermediate: 'متوسط (Intermediate)',
  advanced: 'متقدم (Advanced)',
};
export const levelLabel = (level: string): string => levelLabels[level] ?? level;
