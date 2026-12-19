import React, { useEffect, useState } from 'react';
import { Alert, ScrollView, Text, View, Pressable } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { api, ApiError } from '../api';
import { useAuth } from '../auth';
import { Button, ErrorBox, Loading, levelLabel } from '../components';
import { getGuestCompleted } from '../guest';
import { useApi } from '../hooks';
import { colors, common } from '../theme';
import type { CourseDetail, RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'CourseDetail'>;

export default function CourseDetailScreen({ route, navigation }: Props) {
  const { slug } = route.params;
  const { user } = useAuth();
  const { data, error, loading, reload } = useApi<CourseDetail>(`/courses/${slug}`);

  const [guestDone, setGuestDone] = useState<string[]>([]);

  useEffect(() => navigation.addListener('focus', () => {
    void reload();
    void getGuestCompleted().then(setGuestDone);
  }), [navigation, reload]);

  if (loading && !data) return <Loading />;
  if (!data) return <ErrorBox message={error ?? 'الدورة غير متاحة'} onRetry={reload} />;

  const isDone = (l: { id: string; completed: boolean }) => l.completed || (!user && guestDone.includes(l.id));
  const done = data.lessons.filter(isDone).length;

  const enroll = async () => {
    try {
      await api(`/courses/${slug}/enroll`, { method: 'POST' });
      await reload();
    } catch (e) {
      Alert.alert('تعذّر التسجيل', e instanceof ApiError ? e.message : 'حدث خطأ');
    }
  };

  return (
    <ScrollView style={common.screen} contentContainerStyle={common.content}>
      <Text style={common.title}>{data.title_ar}</Text>
      <Text style={common.subtitle}>{data.title_en}</Text>
      <Text style={common.body}>{data.description_ar}</Text>
      <Text style={[common.muted, { color: colors.primary }]}>
        {levelLabel(data.level)} · تقدمك {done}/{data.lessons.length}
      </Text>

      {user && !data.enrolled ? <Button title="ابدأ الدورة (Enroll)" onPress={enroll} /> : null}
      {!user ? <Text style={common.muted}>تتصفح كزائر: كل الدروس متاحة، وتقدمك يُحفظ على هذا الجهاز. أنشئ حساباً من «حسابي» للحصول على شهادة إتمام.</Text> : null}

      {data.certificate ? (
        <View style={[common.card, { borderColor: colors.success }]}>
          <Text style={[common.title, { color: colors.success }]}>أتممت الدورة 🎉</Text>
          <Text style={common.body}>رمز التحقق من شهادة الإتمام: {data.certificate.verification_code}</Text>
          <Text style={common.muted}>شهادة إتمام صادرة عن المنصة، وليست شهادة معتمدة أكاديمياً.</Text>
        </View>
      ) : null}

      {data.lessons.map((l) => (
        <Pressable
          key={l.id}
          accessibilityRole="button"
          onPress={() => navigation.navigate('Lesson', { courseSlug: slug, lessonSlug: l.slug })}
          style={[common.card, { gap: 4, borderColor: isDone(l) ? colors.success : colors.border }]}
        >
          <Text style={common.body}>{l.position}. {l.title_ar} {isDone(l) ? '✓' : ''}</Text>
          <Text style={common.subtitle}>{l.title_en}</Text>
          <Text style={common.muted}>{l.duration_min} دقيقة</Text>
        </Pressable>
      ))}
    </ScrollView>
  );
}
