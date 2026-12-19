import React, { useEffect, useState } from 'react';
import { ScrollView, Text, View } from 'react-native';
import Markdown from 'react-native-markdown-display';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { useAuth } from '../auth';
import { Button, ErrorBox, Loading } from '../components';
import { getGuestCompleted } from '../guest';
import { useApi } from '../hooks';
import { colors, common } from '../theme';
import type { Lesson, RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'Lesson'>;

const markdownStyle = {
  body: { color: colors.text, fontSize: 16, lineHeight: 27 },
  heading2: { color: colors.text, fontSize: 19, fontWeight: '700' as const, marginTop: 14 },
  code_block: { backgroundColor: '#EEF1F6', padding: 10, borderRadius: 8, writingDirection: 'ltr' as const, textAlign: 'left' as const },
  fence: { backgroundColor: '#EEF1F6', padding: 10, borderRadius: 8, writingDirection: 'ltr' as const, textAlign: 'left' as const },
};

export default function LessonScreen({ route, navigation }: Props) {
  const { courseSlug, lessonSlug } = route.params;
  const { data, error, loading, reload } = useApi<Lesson>(`/courses/${courseSlug}/lessons/${lessonSlug}`);
  const { user } = useAuth();
  const [openTerm, setOpenTerm] = useState<string | null>(null);
  const [guestDone, setGuestDone] = useState<string[]>([]);

  useEffect(() => navigation.addListener('focus', () => {
    void reload();
    void getGuestCompleted().then(setGuestDone);
  }), [navigation, reload]);
  useEffect(() => { if (data) navigation.setOptions({ title: data.title_ar }); }, [data, navigation]);

  if (loading && !data) return <Loading />;
  if (!data) return <ErrorBox message={error ?? 'الدرس غير متاح'} onRetry={reload} />;

  return (
    <ScrollView style={common.screen} contentContainerStyle={common.content}>
      <Text style={common.title}>{data.title_ar}</Text>
      <Text style={common.subtitle}>{data.title_en} · {data.duration_min} دقيقة {data.completed || (!user && guestDone.includes(data.id)) ? '· ✓ مكتمل' : ''}</Text>

      <View style={common.card}>
        <Markdown style={markdownStyle}>{data.body_md}</Markdown>
      </View>

      {data.terms.length > 0 ? (
        <View style={[common.card, { gap: 8 }]}>
          <Text style={common.title}>مصطلحات الدرس (Key Terms)</Text>
          {data.terms.map((t) => (
            <View key={t.term_en}>
              <Text
                accessibilityRole="button"
                onPress={() => setOpenTerm(openTerm === t.term_en ? null : t.term_en)}
                style={[common.body, { color: colors.primary, fontWeight: '700' }]}
              >
                {t.term_ar} ({t.term_en})
              </Text>
              {openTerm === t.term_en ? <Text style={common.muted}>{t.definition_ar}</Text> : null}
            </View>
          ))}
        </View>
      ) : null}

      {data.quiz ? (
        <Button
          title={`اختبر نفسك (${data.quiz.question_count} أسئلة)`}
          onPress={() => navigation.navigate('Quiz', { lessonId: data.id, lessonTitle: data.title_ar, courseSlug })}
        />
      ) : null}
      <Button
        title="اسأل المعلم الذكي (AI Tutor)"
        variant="outline"
        onPress={() => navigation.navigate('Tutor', { lessonId: data.id, lessonTitle: data.title_ar })}
      />
      {data.next_slug ? (
        <Button
          title="الدرس التالي"
          variant="outline"
          onPress={() => navigation.replace('Lesson', { courseSlug, lessonSlug: data.next_slug as string })}
        />
      ) : null}
    </ScrollView>
  );
}
