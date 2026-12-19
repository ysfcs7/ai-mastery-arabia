import AsyncStorage from '@react-native-async-storage/async-storage';
import { api } from './api';

const KEY = 'aima_guest_completed_lessons';

export async function getGuestCompleted(): Promise<string[]> {
  try {
    const raw = await AsyncStorage.getItem(KEY);
    const parsed: unknown = raw ? JSON.parse(raw) : [];
    return Array.isArray(parsed) ? parsed.filter((x): x is string => typeof x === 'string') : [];
  } catch {
    return [];
  }
}

export async function markGuestCompleted(lessonId: string): Promise<void> {
  const current = await getGuestCompleted();
  if (current.includes(lessonId)) return;
  await AsyncStorage.setItem(KEY, JSON.stringify([...current, lessonId]));
}

/** بعد تسجيل الدخول: ننقل دروس الزائر المكتملة إلى الحساب. ما فشل نقله يبقى محلياً للمحاولة لاحقاً.
 *  ملاحظة: الشهادة تتطلب نجاحاً مسجلاً في الاختبارات على الحساب، فلا تكفي الدروس المنقولة وحدها. */
export async function syncGuestProgress(): Promise<void> {
  const ids = await getGuestCompleted();
  if (ids.length === 0) return;
  const failed: string[] = [];
  for (const id of ids) {
    try {
      await api<unknown>(`/lessons/${id}/complete`, { method: 'POST' });
    } catch {
      failed.push(id);
    }
  }
  await AsyncStorage.setItem(KEY, JSON.stringify(failed));
}
