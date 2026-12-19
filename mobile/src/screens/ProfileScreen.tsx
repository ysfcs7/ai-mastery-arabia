import React, { useEffect } from 'react';
import { ScrollView, Text, View } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { useAuth } from '../auth';
import { Button, ErrorBox } from '../components';
import { useApi } from '../hooks';
import { colors, common } from '../theme';
import type { ProgressItem, RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'Profile'>;
type Cert = { verification_code: string; issued_at: string; slug: string; title_ar: string; title_en: string };

export default function ProfileScreen({ navigation }: Props) {
  const { user, logout } = useAuth();
  const progress = useApi<ProgressItem[]>(user ? '/me/progress' : null);
  const certs = useApi<Cert[]>(user ? '/certificates' : null);

  useEffect(() => navigation.addListener('focus', () => {
    if (user) { void progress.reload(); void certs.reload(); }
  }), [navigation, user, progress.reload, certs.reload]);

  if (!user) {
    return (
      <View style={[common.screen, common.content]}>
        <Text style={common.title}>أنت تتصفح كزائر</Text>
        <Text style={common.body}>كل الدروس متاحة دون حساب. أنشئ حساباً مجانياً لحفظ تقدمك والحصول على شهادة إتمام.</Text>
        <Button title="تسجيل الدخول" onPress={() => navigation.navigate('Login')} />
        <Button title="إنشاء حساب" variant="outline" onPress={() => navigation.navigate('Register')} />
      </View>
    );
  }

  return (
    <ScrollView style={common.screen} contentContainerStyle={common.content}>
      <View style={common.card}>
        <Text style={common.title}>{user.display_name}</Text>
        <Text style={common.subtitle}>{user.email}</Text>
      </View>

      <Text style={common.title}>تقدمي</Text>
      {progress.error ? <ErrorBox message={progress.error} onRetry={progress.reload} /> : null}
      {(progress.data ?? []).length === 0 && !progress.loading ? <Text style={common.muted}>لم تبدأ أي دورة بعد.</Text> : null}
      {(progress.data ?? []).map((p) => (
        <View key={p.course_id} style={[common.card, { gap: 4 }]}>
          <Text style={common.body}>{p.title_ar}</Text>
          <Text style={[common.muted, { color: p.completed_at ? colors.success : colors.muted }]}>
            {p.completed_lessons}/{p.total_lessons} دروس {p.completed_at ? '· مكتملة ✓' : ''}
          </Text>
        </View>
      ))}

      <Text style={common.title}>شهاداتي</Text>
      {(certs.data ?? []).length === 0 && !certs.loading ? <Text style={common.muted}>لا توجد شهادات بعد.</Text> : null}
      {(certs.data ?? []).map((c) => (
        <View key={c.verification_code} style={[common.card, { gap: 4 }]}>
          <Text style={common.body}>{c.title_ar}</Text>
          <Text style={common.subtitle}>{c.title_en}</Text>
          <Text style={common.muted}>رمز التحقق: {c.verification_code}</Text>
          <Text style={common.muted}>شهادة إتمام صادرة عن المنصة، وليست شهادة معتمدة أكاديمياً.</Text>
        </View>
      ))}

      <Button title="تسجيل الخروج" variant="outline" onPress={() => { void logout(); }} />
    </ScrollView>
  );
}
