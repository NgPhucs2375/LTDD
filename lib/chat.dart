import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const LofiChatApp());
}

// ==========================================
// 1. CONFIGURATION & COLOR PALETTE (Từ DESIGN.md)
// ==========================================
class LofiPalette {
  static const Color backgroundBeige = Color(0xFFF2EEE6); // Nền be ấm sạch sẽ
  static const Color surfaceBeige = Color(0xFFE8E3DD); // Nền phần tử lo-fi
  static const Color primaryCharcoal = Color(
    0xFF2F3035,
  ); // Chữ chính, đường nét, nút
  static const Color accentOrange = Color(
    0xFFD98641,
  ); // Nhấn giá, CTA, icon gửi
  static const Color secondaryNavy = Color(0xFF2A3859); // Nhấn phụ context
  static const Color textSecondary = Color(0xFF4F4F4F);
  static const Color myBubbleBg = Color(0xFF2F3035); // Bong bóng chat của tôi
  static const Color otherBubbleBg = Color(
    0xFFE8E6E1,
  ); // Bong bóng chat đối phương
  static const Color white = Colors.white;
}

const double kBorderRadius = 12.0;
const double kShadowOffset = 4.0;

class LofiChatApp extends StatelessWidget {
  const LofiChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lofi Xưa Nay Chat',
      theme: ThemeData(
        scaffoldBackgroundColor: LofiPalette.backgroundBeige,
        textTheme:
            GoogleFonts.beVietnamProTextTheme(
              ThemeData.light().textTheme,
            ).copyWith(
              headlineMedium: GoogleFonts.beVietnamPro(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: LofiPalette.primaryCharcoal,
                letterSpacing: -0.5,
              ),
              titleMedium: GoogleFonts.beVietnamPro(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: LofiPalette.primaryCharcoal,
              ),
              bodyMedium: GoogleFonts.beVietnamPro(
                fontSize: 14,
                color: LofiPalette.primaryCharcoal,
              ),
              labelSmall: GoogleFonts.beVietnamPro(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: LofiPalette.primaryCharcoal,
              ),
            ),
      ),
      home: const ChatScreen(),
    );
  }
}

// ==========================================
// 2. MOCK DATA (Dữ liệu mô phỏng)
// ==========================================
final Map<String, dynamic> mockProduct = {
  'imageUrl':
      'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&q=80&w=160&h=220',
  'title': 'Đắc Nhân Tâm (Bản đặc biệt)',
  'price': '85.000 đ',
};

final List<Map<String, dynamic>> mockMessages = [
  {
    'isMe': false,
    'text': 'Chào bạn! Cuốn sách này còn hàng không ạ?',
    'time': '10:30',
  },
  {
    'isMe': true,
    'text': 'Chào bạn, cuốn Đắc Nhân Tâm bản đặc biệt vẫn còn hàng nhé!',
    'time': '10:32',
  },
  {
    'isMe': true,
    'text': 'Bản này có bìa cứng và giấy vàng ngà chống mỏi mắt ạ.',
    'time': '10:32',
  },
  {
    'isMe': false,
    'text': 'Tình trạng sách thế nào vậy shop? Có bị móp méo gì không?',
    'time': '10:35',
  },
  {
    'isMe': true,
    'text': 'Sách mới 100%, bọc màng co kỹ càng, không móp méo nhé.',
    'time': '10:36',
  },
];

final List<String> mockQuickReplies = [
  'Lấy mình 1 cuốn',
  'Có giảm giá không?',
  'Phí ship thế nào?',
];

// ==========================================
// 3. MAIN CHAT SCREEN
// ==========================================
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ChatAppBar(),
      body: Column(
        children: [
          const ProductContextBar(), // Thanh ngữ cảnh sản phẩm
          const Expanded(child: ChatMessageList()), // Danh sách tin nhắn
          const QuickReplyBar(), // Thanh phản hồi nhanh
          const ChatInputBar(), // Thanh nhập liệu
        ],
      ),
    );
  }
}

// ==========================================
// 4. COMPONENTS
// ==========================================

// --- Custom Chat App Bar ---
class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ChatAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: LofiPalette.backgroundBeige,
      elevation: 0,
      centerTitle: false,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: LofiPalette.primaryCharcoal),
        onPressed: () {}, // Quay lại
      ),
      title: Row(
        children: [
          // Avatar Người bán (Style lo-fi)
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: LofiPalette.secondaryNavy,
              borderRadius: BorderRadius.circular(kBorderRadius),
              border: Border.all(color: LofiPalette.primaryCharcoal, width: 2),
            ),
            child: const Center(
              child: Text(
                'N',
                style: TextStyle(
                  color: LofiPalette.surfaceBeige,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NhaSachABC',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFF4CAF50), // Màu xanh Online thực tế
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Đang hoạt động',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: LofiPalette.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.call_outlined,
            color: LofiPalette.primaryCharcoal,
          ),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: LofiPalette.primaryCharcoal),
          onPressed: () {},
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}

// --- Product Context Bar ---
class ProductContextBar extends StatelessWidget {
  const ProductContextBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: LofiPalette.surfaceBeige,
        border: Border(
          bottom: BorderSide(color: LofiPalette.primaryCharcoal, width: 1),
        ),
      ),
      child: Row(
        children: [
          // Ảnh sản phẩm (4 góc bo tròn)
          ClipRRect(
            borderRadius: BorderRadius.circular(kBorderRadius),
            child: Image.network(
              mockProduct['imageUrl'],
              width: 50,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 50,
                  height: 60,
                  color: LofiPalette.secondaryNavy,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.menu_book,
                    color: LofiPalette.surfaceBeige,
                    size: 18,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mockProduct['title'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 14,
                    color: LofiPalette.primaryCharcoal,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  mockProduct['price'],
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 18,
                    color: LofiPalette.accentOrange,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          // Nút CTA nhanh
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: LofiPalette.primaryCharcoal,
              foregroundColor: LofiPalette.backgroundBeige,
              elevation: 0,
              minimumSize: const Size(0, 36),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(kBorderRadius),
              ),
            ),
            child: Text(
              'Mua ngay',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Chat Message List ---
class ChatMessageList extends StatelessWidget {
  const ChatMessageList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: mockMessages.length,
      itemBuilder: (context, index) {
        final message = mockMessages[index];
        return ChatBubble(
          isMe: message['isMe'],
          text: message['text'],
          time: message['time'],
        );
      },
    );
  }
}

class ChatBubble extends StatelessWidget {
  final bool isMe;
  final String text;
  final String time;

  const ChatBubble({
    super.key,
    required this.isMe,
    required this.text,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isMe ? LofiPalette.myBubbleBg : LofiPalette.otherBubbleBg;
    final textColor = isMe
        ? LofiPalette.backgroundBeige
        : LofiPalette.primaryCharcoal;
    final align = isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final radius = isMe
        ? const BorderRadius.only(
            topLeft: Radius.circular(kBorderRadius),
            topRight: Radius.circular(kBorderRadius),
            bottomLeft: Radius.circular(kBorderRadius),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(kBorderRadius),
            topRight: Radius.circular(kBorderRadius),
            bottomRight: Radius.circular(kBorderRadius),
          );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: align,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.75,
            ),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: radius,
              border: Border.all(color: LofiPalette.primaryCharcoal, width: 1),
              // Hiệu ứng đổ bóng cứng (Hard Shadow) cho organic tactility
              boxShadow: const [
                BoxShadow(
                  color: LofiPalette.primaryCharcoal,
                  offset: Offset(kShadowOffset / 2, kShadowOffset / 2),
                  blurRadius: 0,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: textColor, height: 1.4),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: LofiPalette.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// --- Quick Reply Bar ---
class QuickReplyBar extends StatelessWidget {
  const QuickReplyBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          children: mockQuickReplies.map((reply) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Container(
                decoration: BoxDecoration(
                  color: LofiPalette.backgroundBeige,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: LofiPalette.primaryCharcoal,
                    width: 1,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: LofiPalette.primaryCharcoal,
                      offset: Offset(kShadowOffset / 2, kShadowOffset / 2),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    reply,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: LofiPalette.primaryCharcoal,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// --- Chat Input Bar ---
class ChatInputBar extends StatelessWidget {
  const ChatInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20, top: 10),
      decoration: const BoxDecoration(
        color: LofiPalette.backgroundBeige,
        border: Border(
          top: BorderSide(color: LofiPalette.primaryCharcoal, width: 1),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: LofiPalette.surfaceBeige,
          borderRadius: BorderRadius.circular(kBorderRadius + 8),
          border: Border.all(color: LofiPalette.primaryCharcoal, width: 1.5),
          // Hiệu ứng đổ bóng cứng (Hard Shadow) đặc trưng lo-fi
          boxShadow: const [
            BoxShadow(
              color: LofiPalette.primaryCharcoal,
              offset: Offset(kShadowOffset, kShadowOffset),
              blurRadius: 0,
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Nhập tin nhắn...',
            hintStyle: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: LofiPalette.textSecondary),
            prefixIcon: const Icon(
              Icons.add_circle_outline,
              color: LofiPalette.primaryCharcoal,
              size: 28,
            ),
            suffixIcon: const Padding(
              padding: EdgeInsets.all(10.0),
              child: Icon(
                Icons.send_rounded,
                color: LofiPalette.accentOrange,
                size: 28,
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kBorderRadius + 8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
}
