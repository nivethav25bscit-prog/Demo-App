import AsyncStorage from '@react-native-async-storage/async-storage';

const BOOKMARKS_STORAGE_KEY = '@scamora/bookmarks';

export async function getBookmarks() {
  try {
    const raw = await AsyncStorage.getItem(BOOKMARKS_STORAGE_KEY);
    if (!raw) {
      return [];
    }
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? parsed : [];
  } catch (error) {
    return [];
  }
}

export async function saveBookmark(item) {
  const current = await getBookmarks();
  const exists = current.some((entry) => entry.id === item.id);
  if (exists) {
    return current;
  }
  const updated = [
    {
      id: item.id,
      type: item.type, // 'category' | 'tip' | 'article'
      title: item.title,
      subtitle: item.subtitle,
      savedAt: new Date().toISOString(),
    },
    ...current,
  ];
  await AsyncStorage.setItem(BOOKMARKS_STORAGE_KEY, JSON.stringify(updated));
  return updated;
}

export async function removeBookmark(id) {
  const current = await getBookmarks();
  const updated = current.filter((entry) => entry.id !== id);
  await AsyncStorage.setItem(BOOKMARKS_STORAGE_KEY, JSON.stringify(updated));
  return updated;
}

export async function toggleBookmark(item) {
  const current = await getBookmarks();
  const exists = current.some((entry) => entry.id === item.id);
  if (exists) {
    const updated = await removeBookmark(item.id);
    return { bookmarked: false, bookmarks: updated };
  }
  const updated = await saveBookmark(item);
  return { bookmarked: true, bookmarks: updated };
}

export default {
  getBookmarks,
  saveBookmark,
  removeBookmark,
  toggleBookmark,
};
