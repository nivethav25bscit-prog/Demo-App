import 'package:material_ui/material_ui.dart';
import 'package:scamora/theme/theme.dart';

enum BookmarkType {
  category,
  tip,
  article,
}

extension BookmarkTypeX on BookmarkType {
  String get label => switch (this) {
        BookmarkType.category => 'Scam Category',
        BookmarkType.tip => 'Safety Tip',
        BookmarkType.article => 'Educational Article',
      };

  IconData get icon => switch (this) {
        BookmarkType.category => Icons.shield_outlined,
        BookmarkType.tip => Icons.lightbulb_outline_rounded,
        BookmarkType.article => Icons.article_outlined,
      };

  Color get color => switch (this) {
        BookmarkType.category => ScamoraColors.neonCyan,
        BookmarkType.tip => ScamoraColors.warningYellow,
        BookmarkType.article => ScamoraColors.emeraldGreen,
      };
}

class BookmarkItem {
  const BookmarkItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final BookmarkType type;
  final String title;
  final String subtitle;
}

/// Manages bookmarked scam categories, safety tips, and educational articles.
class BookmarksService extends ChangeNotifier {
  BookmarksService._();

  static final BookmarksService instance = BookmarksService._();

  final List<BookmarkItem> _items = [];

  List<BookmarkItem> get items => List.unmodifiable(_items);

  bool isBookmarked(String id) => _items.any((item) => item.id == id);

  bool toggle(BookmarkItem item) {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index >= 0) {
      _items.removeAt(index);
      notifyListeners();
      return false;
    }
    _items.insert(0, item);
    notifyListeners();
    return true;
  }

  void remove(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  @visibleForTesting
  void reset() {
    _items.clear();
    notifyListeners();
  }
}
