import React, { useRef, useState } from 'react';
import { FlatList, KeyboardAvoidingView, Platform, Text, TextInput, View } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { api, ApiError } from '../api';
import { useAuth } from '../auth';
import { Button } from '../components';
import { colors, common } from '../theme';
import type { RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'Tutor'>;
type Msg = { id: number; role: 'user' | 'assistant' | 'error'; text: string };

export default function TutorScreen({ route, navigation }: Props) {
  const { lessonId, lessonTitle } = route.params;
  const { user } = useAuth();
  const [messages, setMessages] = useState<Msg[]>([]);
  const [input, setInput] = useState('');
  const [busy, setBusy] = useState(false);
  const conversationId = useRef<string | null>(null);
  const counter = useRef(0);

  if (!user) {
    return (
      <View style={[common.screen, common.content]}>
        <Text style={common.body}>سجّل الدخول لاستخدام المعلم الذكي.</Text>
        <Button title="تسجيل الدخول" onPress={() => navigation.navigate('Login')} />
      </View>
    );
  }

  const add = (role: Msg['role'], text: string) => setMessages((m) => [...m, { id: counter.current++, role, text }]);

  const send = async () => {
    const text = input.trim();
    if (!text || busy) return;
    setInput('');
    add('user', text);
    setBusy(true);
    try {
      const res = await api<{ conversation_id: string; reply: string }>('/tutor/chat', {
        method: 'POST',
        body: { message: text, lesson_id: lessonId, conversation_id: conversationId.current ?? undefined },
      });
      conversationId.current = res.conversation_id;
      add('assistant', res.reply);
    } catch (e) {
      add('error', e instanceof ApiError ? e.message : 'حدث خطأ');
    } finally {
      setBusy(false);
    }
  };

  return (
    <KeyboardAvoidingView style={common.screen} behavior={Platform.OS === 'ios' ? 'padding' : undefined} keyboardVerticalOffset={90}>
      <FlatList
        contentContainerStyle={common.content}
        data={messages}
        keyExtractor={(m) => String(m.id)}
        ListHeaderComponent={
          <Text style={common.muted}>
            {lessonTitle ? `الدرس: ${lessonTitle}. ` : ''}المعلم الذكي قد يخطئ، فتحقق من المعلومات المهمة، ولا تشارك بيانات حساسة.
          </Text>
        }
        renderItem={({ item }) => (
          <View style={[common.card, {
            alignSelf: item.role === 'user' ? 'flex-start' : 'stretch',
            backgroundColor: item.role === 'user' ? '#EAF1FE' : '#fff',
            borderColor: item.role === 'error' ? colors.danger : colors.border,
          }]}>
            <Text style={item.role === 'error' ? common.error : common.body}>{item.text}</Text>
          </View>
        )}
      />
      <View style={[common.row, { padding: 12, backgroundColor: '#fff', borderTopWidth: 1, borderColor: colors.border }]}>
        <TextInput
          style={[common.input, { flex: 1 }]}
          value={input}
          onChangeText={setInput}
          placeholder="اكتب سؤالك…"
          multiline
          maxLength={2000}
        />
        <Button title={busy ? '…' : 'إرسال'} onPress={send} disabled={busy || input.trim().length === 0} />
      </View>
    </KeyboardAvoidingView>
  );
}
