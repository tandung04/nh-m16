import 'models.dart';

class MockCatalog {
  // ===============================
  // 🧾 Danh sách truyện
  // ===============================
  static final List<Comic> _comics = [
    Comic(
      id: 'op',
      title: 'Đồ Đệ Của Ta Đều Là Trùm Phản Diện',
      coverUrl:
          'https://www.nettruyenup.vn/images/comics/do-de-cua-ta-deu-la-dai-phan-phai.jpg?width=720&q=80',
      author: 'Tác giả A',
      description:
          'Hài hước – phiêu lưu. Nhân vật chính thu nhận đồ đệ, mỗi đồ đệ đều trở thành trùm phản diện khiến thầy đau đầu. Một câu chuyện đầy châm biếm và bất ngờ giữa thiện – ác.',
    ),
    Comic(
      id: 'bd',
      title: 'Đại Quản Gia Là Ma Hoàng',
      coverUrl:
          'https://www.nettruyenup.vn/images/comics/dai-quan-gia-la-ma-hoang.jpg',
      author: 'Đang cập nhật',
      description: 'Đại Quản Gia Là Ma Hoàng..',
    ),
    Comic(
      id: 'mw',
      title: 'Thiết Huyết Kiếm Sĩ Hồi Quy',
      coverUrl:
          'https://www.nettruyenup.vn/images/comics/thiet-huyet-kiem-si-hoi-quy.jpg',
      author: 'Đang cập nhật',
      description:
          'Thiết Huyết Kiếm Sĩ Hồi Quy là một trong những bộ truyện tranh nổi tiếng thuộc thể loại Action, Fantasy, Manhwa, Truyện Màu, Webtoon, Tu Tiên được đăng tại nettruyenup.vn. Đây là một trang web hàng đầu đọc truyện tranh với đầy đủ thể loại Manhwa, Manga, Manhua, Đam mỹ. Truyện tranh Thiết Huyết Kiếm Sĩ Hồi Quy được dịch sang tiếng việt sớm nhất và hoàn chỉnh nhất trên NetTruyen. miễn phí đọc truyện thiết huyết kiếm sĩ hồi quy mới nhất "con chó săn" của gia tộc baskerville, vikir van baskerville, một người tận tụy trung thành với gia tộc baskerville và cha của mình, bị vu oan rằng đã bắt tay với ma tộc và phải chịu cái chết oan uổng dưới lưỡi đao của máy chém. vào khoảnh khắc lên đoạn đầu đài, hẵn đã thề độc rằng nếu như bản thân được sống lại lần nữa, thì hắn sẽ không bao giờ sống như một con chó săn đề rồi phải chết như vậy sau cuộc săn nữa. từ đó vikir đã được trùng sinh để làm lại cuộc đời và báo thù toàn bộ gia tộc baskerville. hãy cùng truyennganhay theo dõi những màn trả thù đẫm máu, những pha đánh nhau mãn nhãn của vikir nhé! đọc thiết huyết kiếm sĩ hồi quy chất lượng cao, hình ảnh sắc net. Bộ truyện tranh Thiết Huyết Kiếm Sĩ Hồi Quy Tiếng Việt được cập nhật sớm nhất và đầy đủ tại NetTruyen. Bạn đọc đừng quên bình luận và chia sẻ, ủng hộ NetTruyen ra các chương mới nhất của truyện Thiết Huyết Kiếm Sĩ Hồi Quy',
    ),
    Comic(
      id: 'ha',
      title: 'Học Viện Siêu Anh Hùng',
      coverUrl: 'https://cdn.myanimelist.net/images/anime/10/78745.jpg',
      author: 'Kohei Horikoshi',
      description:
          'Thế giới nơi phần lớn con người đều có siêu năng lực – “quirk”. Câu chuyện theo chân Midoriya – một cậu bé không có năng lực nhưng mơ ước trở thành anh hùng vĩ đại.',
    ),
    Comic(
      id: 'onepiece',
      title: 'Đảo Hải Tặc – One Piece',
      coverUrl:
          'https://i.postimg.cc/1zQ7W9M8/14728-dao-hai-tac-one-piece-1.jpg',
      author: 'Eiichiro Oda',
      description:
          'Theo chân Monkey D. Luffy – cậu bé có cơ thể cao su – cùng đồng đội lên đường tìm kho báu One Piece và trở thành Vua Hải Tặc huyền thoại.',
    ),
    Comic(
      id: 'chainsaw',
      title: 'Thợ Săn Quỷ – Chainsaw Man',
      coverUrl:
          'https://i.postimg.cc/pLZc1wSf/14734-tho-san-quy-chainsaw-man-1.jpg',
      author: 'Tatsuki Fujimoto',
      description:
          'Denji – một chàng trai nghèo hợp nhất với quỷ cưa máy và trở thành thợ săn quỷ. Câu chuyện đẫm máu, dữ dội nhưng đầy chiều sâu cảm xúc.',
    ),
  ];

  // ===============================
  // 📚 Danh sách chapter
  // ===============================
  static final Map<String, List<Chapter>> _chaptersByComic = {
    'op': [
      Chapter(
          id: 'op-1', comicId: 'op', name: 'Chapter 1: Khởi đầu', number: 1),
      Chapter(
          id: 'op-2',
          comicId: 'op',
          name: 'Chapter 2: Cuộc chạm trán',
          number: 2),
      Chapter(
          id: 'op-3',
          comicId: 'op',
          name: 'Chapter 3: Đồ đệ đầu tiên',
          number: 3),
    ],
    'bd': [
      Chapter(
          id: 'bd-1', comicId: 'bd', name: 'Chapter 1: Tỉnh giấc', number: 1),
      Chapter(
          id: 'bd-2',
          comicId: 'bd',
          name: 'Chapter 2: Thử thách đầu tiên',
          number: 2),
    ],
    'mw': [
      Chapter(id: 'mw-1', comicId: 'mw', name: 'Chapter 1', number: 1),
    ],
    'ha': [
      Chapter(
          id: 'ha-1',
          comicId: 'ha',
          name: 'Chương 1: Giấc mơ anh hùng',
          number: 1),
      Chapter(
          id: 'ha-2',
          comicId: 'ha',
          name: 'Chương 2: Quyết tâm của Midoriya',
          number: 2),
    ],
    'onepiece': [
      Chapter(
          id: 'onepiece-1',
          comicId: 'onepiece',
          name: 'Chương 1: Tôi là Luffy!',
          number: 1),
      Chapter(
          id: 'onepiece-2',
          comicId: 'onepiece',
          name: 'Chương 2: Ra khơi!',
          number: 2),
    ],
    'chainsaw': [
      Chapter(
          id: 'chainsaw-1',
          comicId: 'chainsaw',
          name: 'Chương 1: Thợ săn quỷ Denji',
          number: 1),
      Chapter(
          id: 'chainsaw-2',
          comicId: 'chainsaw',
          name: 'Chương 2: Cưa máy và máu',
          number: 2),
    ],
  };

  // ===============================
  // 🖼️ Trang ảnh theo chapter
  // ===============================
  static final Map<String, List<PageImage>> _pagesByChapter = {
    // ✅ Chapter 1: dùng danh sách URL map sang PageImage
    'op-1': [
      ...const [
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/h2nBJa1ilc',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/IA1963TnZG',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/YC3MJhomul',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/QcQG8TIqpO',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/Iw9YIoV9BT',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/4MJu17TdSn',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/BysRdXJfDq',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/FyzhPte9yS',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/IqYO6aNXZk',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/0mfj9Oi5IV',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/2rTOAH9ZcT',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/CJxvFcu6hj',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/JWG0btush0',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/ZsYMRqv5SJ',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/2toQze5Edo',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/Jw6JHipjL8',

        // có thể thêm ảnh tiếp tại đây
      ].asMap().entries.map((e) => PageImage(
            id: 'op1-${e.key}',
            chapterId: 'op-1',
            index: e.key,
            imageUrl: e.value,
          )),
    ],

    // Chapter 2
    'op-2': [
      ...const [
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/h2nBJa1ilc',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/IA1963TnZG',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/YC3MJhomul',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/QcQG8TIqpO',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/Iw9YIoV9BT',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/4MJu17TdSn',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/BysRdXJfDq',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/FyzhPte9yS',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/IqYO6aNXZk',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/0mfj9Oi5IV',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/2rTOAH9ZcT',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/CJxvFcu6hj',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/JWG0btush0',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/ZsYMRqv5SJ',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/2toQze5Edo',
        'https://cdn.truyennganhay.net/90htr/content/281/1898306/2025-04-21/Jw6JHipjL8',

        // có thể thêm ảnh tiếp tại đây
      ].asMap().entries.map((e) => PageImage(
            id: 'op2-${e.key}',
            chapterId: 'op-2',
            index: e.key,
            imageUrl: e.value,
          )),
    ],

    // Chapter 1 của "Bắt đầu từ thủ pháp"
    'bd-1': List.generate(
      4,
      (i) => PageImage(
        id: 'bd1-$i',
        chapterId: 'bd-1',
        index: i,
        imageUrl: 'https://picsum.photos/seed/bd1_$i/720/1280.webp',
      ),
    ),
  };

  // ===============================
  // ⚙️ API mô phỏng
  // ===============================
  static List<Comic> comics() => _comics;

  static Comic? comicById(String id) {
    try {
      return _comics.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Chapter> chaptersOf(String comicId) =>
      _chaptersByComic[comicId] ?? const [];

  static List<PageImage> pagesOf(String chapterId) =>
      _pagesByChapter[chapterId] ?? const [];
  // ======= Tiện ích chuyển chương =======

  /// Trả về id chương tiếp theo của [chapterId] (nếu có), ngược lại trả null.
  /// Giả định id chương có dạng '<comicId>-<số chương>', ví dụ: 'op-1'
  static String? nextChapterIdOf(String chapterId) {
    final parts = chapterId.split('-');
    if (parts.length < 2) return null;
    final comicId = parts.first;
    final currentNo = int.tryParse(parts.last) ?? 0;

    final chaps = chaptersOf(comicId);
    // tìm chapter có number lớn hơn gần nhất
    chaps.sort((a, b) => a.number.compareTo(b.number));
    for (final c in chaps) {
      if (c.number > currentNo) return c.id;
    }
    return null;
  }

  /// (Tuỳ chọn) chương trước
  static String? prevChapterIdOf(String chapterId) {
    final parts = chapterId.split('-');
    if (parts.length < 2) return null;
    final comicId = parts.first;
    final currentNo = int.tryParse(parts.last) ?? 0;

    final chaps = chaptersOf(comicId);
    chaps.sort((a, b) => a.number.compareTo(b.number));
    String? prev;
    for (final c in chaps) {
      if (c.number < currentNo) prev = c.id;
      if (c.number >= currentNo) break;
    }
    return prev;
  }
}
