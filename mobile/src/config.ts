import { Platform } from 'react-native';

const fallback = Platform.OS === 'android' ? 'http://10.0.2.2:8000' : 'http://localhost:8000';
export const API_URL: string = process.env.EXPO_PUBLIC_API_URL ?? fallback;
