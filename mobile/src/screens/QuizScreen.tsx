import React, { useState } from 'react';
import { Alert, Pressable, ScrollView, Text, View } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { api, ApiError } from '../api';
import { useAuth } from '../auth';
import { Button, ErrorBox, Loading } from '../components';
import { markGuestCompleted } from '../guest';
import { useApi } from '../hooks';
import { colors, common } from '../theme';
import type { AttemptResult, Quiz, RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'Quiz'>;

export default function QuizScreen({ route, navigation }: Props) {
  const { lessonId } = route.params;
  const { user } = useAuth();
  const { data, error, loading, reload } = useApi<Quiz>(`/lessons/${lessonId}/quiz`);
  const [selected, setSelected] = useState<Record<string, string>>({});
  const [result, setResult] = useState<AttemptResult | null>(null);
  const [submitting, setSubmitting] = useState(false);

  if (loading && !data) return <Loading />;
  if (!data) return <ErrorBox message={error ?? 'الاختبار غير متاح'} onRetry={reload} />;

  const allAnswered = data.questions.every((q) => selected[q.id] !== undefined);

  const submit = async () => {
    setSubmitting(true);
    try {
      const body = { answers: data.questions.map((q) => ({ question_id: q.id, option_id: selected[q.id] })) };
      const endpoint = user ? 'attempts' : 'check';
      const res = await api<AttemptResult>(`/quizzes/${data.quiz_id}/${endpoint}`, { method: 'POST', body });
      setResult(res);
      if (!user && res.passed) await markGuestCompleted(lessonId);
      if (res.certificate?.new) {
        Alert.alert('مبارك! 🎉', `أتممت الدورة. رمز التحقق من الشهادة: ${res.certificate.verification_code}`);
      }
    } catch (e) {
      Alert.alert('تعذّر إرسال الإجابات', e instanceof ApiError ? e.message : 'حدث خطأ');
    } finally {
      setSubmitting(false);
    }
  };

  const retry = () => { setSelected({}); setResult(null); };
  const byQuestion = new Map((result?.results ?? []).map((r) => [r.question_id, r]));

  return (
    <ScrollView style={common.screen} contentContainerStyle={common.content}>
      {result ? (
        <View style={[common.card, { borderColor: result.passed ? colors.success : colors.danger }]}>
          <Text style={[common.title, { color: result.passed ? colors.success : colors.danger }]}>
            {result.passed ? 'نجحت' : 'لم تصل للنجاح بعد'} — {result.score_pct}%
          </Text>
          <Text style={common.muted}>درجة النجاح {result.pass_score_pct}%</Text>
          {!user ? (
            <Text style={common.muted}>أنت تتصفح كزائر: تقدمك محفوظ على هذا الجهاز فقط، والشهادة تتطلب حساباً.</Text>
          ) : null}
        </View>
      ) : null}

      {data.questions.map((q, i) => {
        const r = byQuestion.get(q.id);
        return (
          <View key={q.id} style={[common.card, { gap: 8 }]}>
            <Text style={common.body}>{i + 1}. {q.prompt_ar}</Text>
            {q.options.map((o) => {
              const chosen = selected[q.id] === o.id;
              const isCorrect = r ? o.id === r.correct_option_id : false;
              const wrongChoice = r ? chosen && !r.is_correct : false;
              return (
                <Pressable
                  key={o.id}
                  accessibilityRole="radio"
                  accessibilityState={{ selected: chosen }}
                  disabled={result !== null}
                  onPress={() => setSelected((s) => ({ ...s, [q.id]: o.id }))}
                  style={{
                    padding: 12, borderRadius: 10, borderWidth: 1.5,
                    borderColor: isCorrect ? colors.success : wrongChoice ? colors.danger : chosen ? colors.primary : colors.border,
                    backgroundColor: chosen && !r ? '#EAF1FE' : '#fff',
                  }}
                >
                  <Text style={common.body}>{o.text_ar}</Text>
                </Pressable>
              );
            })}
            {r ? <Text style={common.muted}>{r.is_correct ? '✓ ' : '✗ '}{r.explanation_ar}</Text> : null}
          </View>
        );
      })}

      {result ? (
        <>
          {!result.passed ? <Button title="حاول مرة أخرى" onPress={retry} /> : null}
          <Button title="العودة إلى الدرس" variant="outline" onPress={() => navigation.goBack()} />
        </>
      ) : (
        <Button title={submitting ? 'جارٍ الإرسال…' : 'إرسال الإجابات'} onPress={submit} disabled={!allAnswered || submitting} />
      )}
    </ScrollView>
  );
}
