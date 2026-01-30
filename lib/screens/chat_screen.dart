import 'package:flutter/material.dart';
import 'package:primesound/theme/app_theme.dart';

// 消息模型类
class Message {
  final String text;
  final bool isUser;
  final DateTime time;

  Message({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Message> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  // 预设的客服回复
  final List<Map<String, String>> _botResponses = [
    {
      'pattern': '你好|hello|hi',
      'response': '您好！欢迎使用 PrimeSound 客服。请问有什么可以帮助您的吗？'
    },
    {
      'pattern': '密码|忘记密码|重置',
      'response': '如果您忘记了密码，可以在登录页面点击"忘记密码"来重置密码。系统会向您的注册邮箱发送重置链接。'
    },
    {
      'pattern': '播放|音乐|歌曲',
      'response': '您可以搜索您喜欢的音乐，或者浏览我们的推荐列表。如遇播放问题，请检查网络连接后重试。'
    },
    {
      'pattern': '充值|vip|会员',
      'response': 'PrimeSound 提供多种会员套餐，您可以在"我的"页面查看并选择适合您的会员方案。会员可享受无广告播放和高质量音质。'
    },
    {
      'pattern': '谢谢|感谢',
      'response': '不客气！如果您还有其他问题，欢迎随时联系我们。祝您使用愉快！'
    },
    {
      'pattern': '.*',
      'response': '感谢您的提问。您的问题已记录，我们的客服团队会尽快处理。您也可以通过邮箱 support@primesound.com 联系我们。'
    },
  ];

  @override
  void initState() {
    super.initState();
    // 添加初始欢迎消息
    _messages.add(
      Message(
        text: '您好！欢迎使用 PrimeSound 客服。请问有什么可以帮助您的吗？',
        isUser: false,
        time: DateTime.now(),
      ),
    );
  }

  void _sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // 添加用户消息
    setState(() {
      _messages.add(
        Message(
          text: text.trim(),
          isUser: true,
          time: DateTime.now(),
        ),
      );
    });

    // 清空输入框并滚动到底部
    _messageController.clear();
    _scrollToBottom();

    // 显示打字中状态
    setState(() {
      _isTyping = true;
    });

    // 模拟网络延迟
    await Future.delayed(const Duration(milliseconds: 1500));

    // 获取回复
    String response = _getBotResponse(text.trim());

    setState(() {
      _isTyping = false;
      _messages.add(
        Message(
          text: response,
          isUser: false,
          time: DateTime.now(),
        ),
      );
    });
    _scrollToBottom();
  }

  String _getBotResponse(String userMessage) {
    String lowerMessage = userMessage.toLowerCase();
    for (var response in _botResponses) {
      if (RegExp(response['pattern']!, caseSensitive: false).hasMatch(lowerMessage)) {
        return response['response']!;
      }
    }
    return _botResponses.last['response']!;
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.support_agent,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '客服中心',
                  style: AppTextStyles.titleMedium,
                ),
                Text(
                  '在线',
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 消息列表
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: ListView.builder(
                controller: _scrollController,
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return _buildMessageBubble(message);
                },
              ),
            ),
          ),

          // 打字指示器
          if (_isTyping)
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '正在输入...',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          // 输入区域
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.5),
          ),
        ),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  // 添加附件按钮
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: AppColors.textSecondary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // 输入框
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.inputBackground,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _messageController,
                        style: AppTextStyles.bodyLarge,
                        decoration: InputDecoration(
                          hintText: '输入消息...',
                          hintStyle: AppTextStyles.bodyMedium,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        onSubmitted: _sendMessage,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // 发送按钮
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.secondary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: IconButton(
                      onPressed: () => _sendMessage(_messageController.text),
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message) {
    final isUser = message.isUser;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.secondary,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.support_agent,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isUser
                  ? AppColors.primary
                  : AppColors.inputBackground,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isUser ? 16 : 4),
                bottomRight: Radius.circular(isUser ? 4 : 16),
              ),
            ),
            child: Text(
              message.text,
              style: TextStyle(
                color: isUser ? Colors.white : AppColors.textPrimary,
                fontSize: 15,
              ),
            ),
          ],
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

