import React from 'react';
import { I18nManager } from 'react-native';
import { NavigationContainer } from '@react-navigation/native';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { StatusBar } from 'expo-status-bar';
import { AuthProvider, useAuth } from './src/auth';
import { Loading } from './src/components';
import { colors } from './src/theme';
import type { RootStackParams } from './src/types';
import CoursesScreen from './src/screens/CoursesScreen';
import CourseDetailScreen from './src/screens/CourseDetailScreen';
import LessonScreen from './src/screens/LessonScreen';
import QuizScreen from './src/screens/QuizScreen';
import TutorScreen from './src/screens/TutorScreen';
import GlossaryScreen from './src/screens/GlossaryScreen';
import ProfileScreen from './src/screens/ProfileScreen';
import { LoginScreen, RegisterScreen } from './src/screens/AuthScreens';

// الواجهة عربية من اليمين لليسار. أول تشغيل بعد التثبيت قد يحتاج إعادة فتح التطبيق مرة واحدة ليسري الاتجاه.
I18nManager.allowRTL(true);
if (!I18nManager.isRTL) {
  I18nManager.forceRTL(true);
}

const Stack = createNativeStackNavigator<RootStackParams>();

function Root() {
  const { loading } = useAuth();
  if (loading) return <Loading />;
  return (
    <NavigationContainer>
      <Stack.Navigator
        screenOptions={{
          headerTitleAlign: 'center',
          headerTintColor: colors.text,
          headerStyle: { backgroundColor: colors.card },
          contentStyle: { backgroundColor: colors.bg },
        }}
      >
        <Stack.Screen name="Courses" component={CoursesScreen} options={{ title: 'AI Mastery Arabia' }} />
        <Stack.Screen name="CourseDetail" component={CourseDetailScreen} options={{ title: 'الدورة' }} />
        <Stack.Screen name="Lesson" component={LessonScreen} options={{ title: 'الدرس' }} />
        <Stack.Screen name="Quiz" component={QuizScreen} options={{ title: 'الاختبار' }} />
        <Stack.Screen name="Tutor" component={TutorScreen} options={{ title: 'المعلم الذكي' }} />
        <Stack.Screen name="Glossary" component={GlossaryScreen} options={{ title: 'القاموس (Glossary)' }} />
        <Stack.Screen name="Profile" component={ProfileScreen} options={{ title: 'حسابي' }} />
        <Stack.Screen name="Login" component={LoginScreen} options={{ title: 'تسجيل الدخول' }} />
        <Stack.Screen name="Register" component={RegisterScreen} options={{ title: 'إنشاء حساب' }} />
      </Stack.Navigator>
      <StatusBar style="dark" />
    </NavigationContainer>
  );
}

export default function App() {
  return (
    <AuthProvider>
      <Root />
    </AuthProvider>
  );
}
