import React, { useEffect, useState } from 'react';
import { FlatList, Text, TextInput, View } from 'react-native';
import { api, ApiError } from '../api';
import { ErrorBox } from '../components';
import { colors, common } from '../theme';
import type { GlossaryItem } from '../types';

export default function GlossaryScreen() {
  const [query, setQuery] = useState('');
  const [items, setItems] = useState<GlossaryItem[]>([]);
  const [total, setTotal] = useState(0);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;
    const timer = setTimeout(async () => {
      try {
        const q = encodeURIComponent(query.trim());
        const res = await api<{ total: number; items: GlossaryItem[] }>(`/glossary?limit=100${q ? `&q=${q}` : ''}`);
        if (!cancelled) { setItems(res.items); setTotal(res.total); setError(null); }
      } catch (e) {
        if (!cancelled) setError(e instanceof ApiError ? e.message : 'حدث خطأ');
      }
    }, 300);
    return () => { cancelled = true; clearTimeout(timer); };
  }, [query]);

  return (
    <View style={common.screen}>
      <View style={{ padding: 16, paddingBottom: 0 }}>
        <TextInput
          style={common.input}
          value={query}
          onChangeText={setQuery}
          placeholder="ابحث بالعربية أو الإنجليزية…"
          autoCapitalize="none"
          autoCorrect={false}
        />
        <Text style={[common.muted, { marginTop: 6 }]}>{total} مصطلح</Text>
      </View>
      {error ? <ErrorBox message={error} /> : null}
      <FlatList
        contentContainerStyle={common.content}
        data={items}
        keyExtractor={(i) => i.term_en}
        keyboardShouldPersistTaps="handled"
        renderItem={({ item }) => (
          <View style={[common.card, { gap: 4 }]}>
            <Text style={[common.body, { fontWeight: '700' }]}>{item.term_ar}</Text>
            <Text style={[common.subtitle, { color: colors.primary }]}>{item.term_en}</Text>
            <Text style={common.body}>{item.definition_ar}</Text>
          </View>
        )}
      />
    </View>
  );
}
