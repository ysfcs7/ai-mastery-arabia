import React from 'react';
import { FlatList, Pressable, Text, View } from 'react-native';
import type { NativeStackScreenProps } from '@react-navigation/native-stack';
import { Button, ErrorBox, Loading, levelLabel } from '../components';
import { useApi } from '../hooks';
import { colors, common } from '../theme';
import type { CourseSummary, RootStackParams } from '../types';

type Props = NativeStackScreenProps<RootStackParams, 'Courses'>;

export default function CoursesScreen({ navigation }: Props) {
  const { data, error, loading, reload } = useApi<CourseSummary[]>('/courses');
  if (loading && !data) return <Loading />;
  if (error && !data) return <ErrorBox message={error} onRetry={reload} />;

  return (
    <FlatList
      style={common.screen}
      contentContainerStyle={common.content}
      data={data ?? []}
      keyExtractor={(c) => c.id}
      refreshing={loading}
      onRefresh={reload}
      ListHeaderComponent={
        <View style={{ gap: 10, marginBottom: 4 }}>
          <Text style={common.title}>تعلّم الذكاء الاصطناعي من الصفر</Text>
          <Text style={common.muted}>Learn Artificial Intelligence from zero, in Arabic.</Text>
          <View style={common.row}>
            <View style={{ flex: 1 }}><Button title="القاموس (Glossary)" variant="outline" onPress={() => navigation.navigate('Glossary')} /></View>
            <View style={{ flex: 1 }}><Button title="حسابي (Profile)" variant="outline" onPress={() => navigation.navigate('Profile')} /></View>
          </View>
        </View>
      }
      renderItem={({ item }) => (
        <Pressable
          accessibilityRole="button"
          onPress={() => navigation.navigate('CourseDetail', { slug: item.slug })}
          style={[common.card, { gap: 6 }]}
        >
          <Text style={common.title}>{item.title_ar}</Text>
          <Text style={common.subtitle}>{item.title_en}</Text>
          <Text style={common.body}>{item.description_ar}</Text>
          <Text style={[common.muted, { color: colors.primary }]}>
            {levelLabel(item.level)} · {item.lesson_count} دروس · {item.total_minutes} دقيقة
          </Text>
        </Pressable>
      )}
    />
  );
}
