import React, { createContext, useCallback, useContext, useEffect, useMemo, useState } from 'react';
import { api, clearTokens, getRefreshToken, loadSession, onSessionExpired, saveTokens } from './api';
import { syncGuestProgress } from './guest';
import type { Tokens, User } from './types';

type AuthState = {
  user: User | null;
  loading: boolean;
  login: (email: string, password: string) => Promise<void>;
  register: (email: string, password: string, displayName: string) => Promise<void>;
  logout: () => Promise<void>;
};

const AuthContext = createContext<AuthState | null>(null);

export function AuthProvider({ children }: { children: React.ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    onSessionExpired(() => setUser(null));
    (async () => {
      try {
        if (await loadSession()) {
          setUser(await api<User>('/auth/me'));
        }
      } catch {
        setUser(null);
      } finally {
        setLoading(false);
      }
    })();
  }, []);

  const finish = useCallback(async (tokens: Tokens) => {
    await saveTokens(tokens);
    setUser(tokens.user);
    void syncGuestProgress();
  }, []);

  const login = useCallback(async (email: string, password: string) => {
    await finish(await api<Tokens>('/auth/login', { method: 'POST', body: { email: email.trim(), password } }));
  }, [finish]);

  const register = useCallback(async (email: string, password: string, displayName: string) => {
    await finish(await api<Tokens>('/auth/register', {
      method: 'POST',
      body: { email: email.trim(), password, display_name: displayName.trim() },
    }));
  }, [finish]);

  const logout = useCallback(async () => {
    const refresh = await getRefreshToken();
    try {
      if (refresh) await api('/auth/logout', { method: 'POST', body: { refresh_token: refresh } });
    } catch {
      /* نكمل تسجيل الخروج محلياً حتى لو فشل الاتصال */
    }
    await clearTokens();
    setUser(null);
  }, []);

  const value = useMemo(() => ({ user, loading, login, register, logout }), [user, loading, login, register, logout]);
  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth(): AuthState {
  const ctx = useContext(AuthContext);
  if (!ctx) throw new Error('useAuth must be used inside AuthProvider');
  return ctx;
}
