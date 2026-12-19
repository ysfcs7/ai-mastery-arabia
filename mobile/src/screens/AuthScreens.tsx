import React, { useState } from 'react';
import { KeyboardAvoidingView, Platform, ScrollView, Text, TextInput, View } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { ApiError } from '../api';
import { useAuth } from '../auth';
import { Button } from '../components';
import { common } from '../theme';
import type { RootStackParams } from '../types';

function Form({ children }: { children: React.ReactNode }) {
  return (
    <KeyboardAvoidingView style={common.screen} behavior={Platform.OS === 'ios' ? 'padding' : undefined}>
      <ScrollView contentContainerStyle={common.content} keyboardShouldPersistTaps="handled">{children}</ScrollView>
    </KeyboardAvoidingView>
  );
}

export function LoginScreen({ navigation }: NativeStackScreenProps<RootStackParams, 'Login'>) {
  const { login } = useAuth();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async () => {
    setBusy(true);
    setError(null);
    try {
      await login(email, password);
      navigation.goBack();
    } catch (e) {
      setError(e instanceof ApiError ? e.message : 'حدث خطأ غير متوقع');
    } finally {
      setBusy(false);
    }
  };

  return (
    <Form>
      <Text style={common.title}>تسجيل الدخول</Text>
      <TextInput style={common.input} placeholder="البريد الإلكتروني" value={email} onChangeText={setEmail}
        autoCapitalize="none" keyboardType="email-address" autoComplete="email" />
      <TextInput style={common.input} placeholder="كلمة المرور" value={password} onChangeText={setPassword}
        secureTextEntry autoComplete="password" />
      {error ? <Text style={common.error}>{error}</Text> : null}
      <Button title={busy ? 'جارٍ الدخول…' : 'دخول'} onPress={submit} disabled={busy || !email || !password} />
      <Button title="إنشاء حساب جديد" variant="outline" onPress={() => navigation.replace('Register')} />
    </Form>
  );
}

export function RegisterScreen({ navigation }: NativeStackScreenProps<RootStackParams, 'Register'>) {
  const { register } = useAuth();
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const submit = async () => {
    setBusy(true);
    setError(null);
    try {
      await register(email, password, name);
      navigation.goBack();
    } catch (e) {
      setError(e instanceof ApiError ? e.message : 'حدث خطأ غير متوقع');
    } finally {
      setBusy(false);
    }
  };

  return (
    <Form>
      <Text style={common.title}>إنشاء حساب</Text>
      <Text style={common.muted}>الحساب اختياري: المحتوى متاح للجميع، والحساب لحفظ تقدمك والحصول على شهادة إتمام.</Text>
      <TextInput style={common.input} placeholder="الاسم المعروض" value={name} onChangeText={setName} />
      <TextInput style={common.input} placeholder="البريد الإلكتروني" value={email} onChangeText={setEmail}
        autoCapitalize="none" keyboardType="email-address" autoComplete="email" />
      <TextInput style={common.input} placeholder="كلمة المرور (10 أحرف على الأقل)" value={password}
        onChangeText={setPassword} secureTextEntry autoComplete="new-password" />
      {error ? <Text style={common.error}>{error}</Text> : null}
      <Button title={busy ? 'جارٍ الإنشاء…' : 'إنشاء الحساب'} onPress={submit}
        disabled={busy || !name || !email || password.length < 10} />
      <Button title="لدي حساب بالفعل" variant="outline" onPress={() => navigation.replace('Login')} />
    </Form>
  );
}
