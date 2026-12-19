import * as SecureStore from 'expo-secure-store';
import { API_URL } from './config';
import type { Tokens } from './types';

const ACCESS_KEY = 'aima_access_token';
const REFRESH_KEY = 'aima_refresh_token';

export class ApiError extends Error {
  status: number;
  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

let accessToken: string | null = null;
let refreshInFlight: Promise<boolean> | null = null;
let sessionExpired: (() => void) | null = null;

export function onSessionExpired(handler: () => void): void {
  sessionExpired = handler;
}

export async function loadSession(): Promise<boolean> {
  accessToken = await SecureStore.getItemAsync(ACCESS_KEY);
  const refresh = await SecureStore.getItemAsync(REFRESH_KEY);
  return refresh !== null;
}

export async function saveTokens(t: Pick<Tokens, 'access_token' | 'refresh_token'>): Promise<void> {
  accessToken = t.access_token;
  await SecureStore.setItemAsync(ACCESS_KEY, t.access_token);
  await SecureStore.setItemAsync(REFRESH_KEY, t.refresh_token);
}

export async function clearTokens(): Promise<void> {
  accessToken = null;
  await SecureStore.deleteItemAsync(ACCESS_KEY);
  await SecureStore.deleteItemAsync(REFRESH_KEY);
}

export async function getRefreshToken(): Promise<string | null> {
  return SecureStore.getItemAsync(REFRESH_KEY);
}

function errorMessage(status: number, data: unknown): string {
  const detail = (data as { detail?: unknown } | null)?.detail;
  if (typeof detail === 'string') return detail;
  if (Array.isArray(detail) && detail.length > 0) {
    const first = detail[0] as { msg?: string };
    return first?.msg ?? 'بيانات غير صالحة';
  }
  if (status >= 500) return 'حدث خطأ في الخادم، حاول لاحقاً';
  return 'تعذّر إتمام الطلب';
}

async function send(path: string, method: string, body?: unknown): Promise<Response> {
  const headers: Record<string, string> = { Accept: 'application/json' };
  if (body !== undefined) headers['Content-Type'] = 'application/json';
  if (accessToken) headers.Authorization = `Bearer ${accessToken}`;
  try {
    return await fetch(`${API_URL}${path}`, {
      method,
      headers,
      body: body !== undefined ? JSON.stringify(body) : undefined,
    });
  } catch {
    throw new ApiError(0, 'تعذّر الاتصال بالخادم. تحقق من الإنترنت');
  }
}

async function refreshTokens(): Promise<boolean> {
  if (refreshInFlight) return refreshInFlight;
  refreshInFlight = (async () => {
    const refresh = await getRefreshToken();
    if (!refresh) return false;
    accessToken = null;
    const res = await send('/auth/refresh', 'POST', { refresh_token: refresh });
    if (!res.ok) return false;
    await saveTokens((await res.json()) as Tokens);
    return true;
  })().finally(() => {
    refreshInFlight = null;
  });
  return refreshInFlight;
}

export async function api<T>(path: string, options: { method?: string; body?: unknown } = {}): Promise<T> {
  const method = options.method ?? 'GET';
  let res = await send(path, method, options.body);
  if (res.status === 401 && (await getRefreshToken())) {
    if (await refreshTokens()) {
      res = await send(path, method, options.body);
    } else {
      await clearTokens();
      sessionExpired?.();
    }
  }
  if (res.status === 204) return undefined as T;
  let data: unknown = null;
  try {
    data = await res.json();
  } catch {
    /* جسم فارغ */
  }
  if (!res.ok) throw new ApiError(res.status, errorMessage(res.status, data));
  return data as T;
}
