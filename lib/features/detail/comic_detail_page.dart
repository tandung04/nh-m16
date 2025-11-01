import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/mock_catalog.dart';
import '../../data/models.dart';
import '../../services/follow_service.dart';

class ComicDetailPage extends StatefulWidget {
  final String comicId;
  const ComicDetailPage({super.key, required this.comicId});

  @override
  State<ComicDetailPage> createState() => _ComicDetailPageState();
}

class _ComicDetailPageState extends State<ComicDetailPage> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    final Comic? comic = MockCatalog.comicById(widget.comicId);
    if (comic == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Không tìm thấy truyện')),
        body: const Center(child: Text('Comic not found')),
      );
    }

    // 🔄 Sắp xếp chương mới nhất lên đầu
    final chapters = List<Chapter>.from(MockCatalog.chaptersOf(comic.id))
      ..sort((a, b) => b.id.compareTo(a.id));

    final followService = FollowService();

    // Giới hạn hiển thị ban đầu
    final displayChapters = showAll
        ? chapters
        : chapters.take(5).toList(); // hiển thị 5 chương đầu tiên nếu chưa bấm "xem tất cả"

    return Scaffold(
      backgroundColor: const Color(0xFF0E0E10),
      body: CustomScrollView(
        slivers: [
          // 📸 Ảnh bìa lớn
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                comic.title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: comic.coverUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                  ),
                  // 🆕 Nút "Đọc ngay"
                  Align(
                    alignment: Alignment.center,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent.withOpacity(0.9),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 32, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        if (chapters.isNotEmpty) {
                          context.push('/reader/${chapters.first.id}');
                        }
                      },
                      icon: const Icon(Icons.play_arrow, color: Colors.white),
                      label: const Text(
                        'Đọc ngay',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 📚 Thông tin truyện
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    comic.title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('Tác giả: ${comic.author}',
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 12),
                  Text(
                    comic.description,
                    style:
                    const TextStyle(color: Colors.white70, height: 1.4),
                  ),
                  const SizedBox(height: 20),

                  // 🔘 Nút theo dõi
                  StreamBuilder<bool>(
                    stream: followService.isFollowing(comic.id),
                    builder: (context, snapshot) {
                      final isFollowing = snapshot.data == true;
                      return ElevatedButton.icon(
                        onPressed: () async {
                          final user = FirebaseAuth.instance.currentUser;
                          if (user == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                  Text('Vui lòng đăng nhập để theo dõi')),
                            );
                            context.push('/login');
                            return;
                          }

                          try {
                            if (isFollowing) {
                              await followService.unfollowComic(comic.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Đã bỏ theo dõi')),
                              );
                            } else {
                              await followService.followComic(
                                comicId: comic.id,
                                title: comic.title,
                                coverUrl: comic.coverUrl,
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Đã theo dõi')),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Lỗi: $e')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white12,
                          padding:
                          const EdgeInsets.symmetric(horizontal: 18),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: Icon(
                          isFollowing
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFollowing
                              ? Colors.red
                              : Colors.white70,
                        ),
                        label: Text(
                          isFollowing ? 'Đang theo dõi' : 'Theo dõi',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // 📖 Danh sách chương
          SliverToBoxAdapter(
            child: Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Danh sách chương',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  if (chapters.length > 5)
                    TextButton(
                      onPressed: () {
                        setState(() {
                          showAll = !showAll;
                        });
                      },
                      child: Text(
                        showAll ? 'Thu gọn' : 'Xem tất cả',
                        style:
                        const TextStyle(color: Colors.lightBlueAccent),
                      ),
                    ),
                ],
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final ch = displayChapters[index];
                return Card(
                  color: const Color(0xFF1A1A1D),
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  child: ListTile(
                    title: Text(ch.name,
                        style: const TextStyle(color: Colors.white)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.download,
                              color: Colors.white54),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content:
                                  Text('Đang tải xuống ${ch.name}...')),
                            );
                            // TODO: thêm logic tải xuống tại đây
                          },
                        ),
                        const Icon(Icons.chevron_right,
                            color: Colors.white54),
                      ],
                    ),
                    onTap: () => context.push('/reader/${ch.id}'),
                  ),
                );
              },
              childCount: displayChapters.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
