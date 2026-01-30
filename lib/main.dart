import 'package:flutter/material.dart';

void main() {
  runApp(const PrimeSoundApp());
}

// ==================== 颜色定义 ====================
class AppColors {
  // 主色调 - Neon Green
  static const Color primaryNeonGreen = Color(0xFF39FF14); // Neon Green với hiệu ứng phát sáng
  static const Color neonGreenGlow = Color(0xFF00FF00);
  static const Color secondaryPurpleBlue = Color(0xFF6C63FF);
  static const Color errorRed = Color(0xFFE74C3C);
  
  // 背景色
  static const Color backgroundDark = Color(0xFF121212);
  static const Color cardDark = Color(0xFF1E1E1E);
  static const Color inputFieldDark = Color(0xFF2C2C2C);
  
  // 文字颜色
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGray = Color(0xFFB3B3B3);
  static const Color textDark = Color(0xFF121212);
  
  // 消息气泡颜色
  static const Color senderBubble = Color(0xFF39FF14);
  static const Color receiverBubble = Color(0xFF2C2C2C);
}

// ==================== 主应用入口 ====================
class PrimeSoundApp extends StatelessWidget {
  const PrimeSoundApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrimeSound',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primaryNeonGreen,
        scaffoldBackgroundColor: AppColors.backgroundDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryNeonGreen,
          background: AppColors.backgroundDark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundDark,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryNeonGreen,
            foregroundColor: AppColors.textDark,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.inputFieldDark,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryNeonGreen,
              width: 2,
            ),
          ),
          hintStyle: TextStyle(color: AppColors.textGray.withOpacity(0.7)),
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

// ==================== 自定义文字样式 - 霓虹发光效果 ====================
class NeonTextStyle {
  static TextStyle get neonTitle {
    return const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: AppColors.primaryNeonGreen,
      shadows: [
        Shadow(
          color: AppColors.neonGreenGlow,
          blurRadius: 20,
          offset: Offset(0, 0),
        ),
        Shadow(
          color: AppColors.neonGreenGlow,
          blurRadius: 10,
          offset: Offset(0, 0),
        ),
        Shadow(
          color: AppColors.primaryNeonGreen,
          blurRadius: 5,
          offset: Offset(0, 0),
        ),
      ],
    );
  }

  static TextStyle get neonSubtitle {
    return const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: AppColors.textWhite,
    );
  }
}

// ==================== Logo 组件 - 霓虹效果 ====================
class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 渐变色图标
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryNeonGreen,
                  AppColors.secondaryPurpleBlue,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.music_note,
              size: 28,
              color: AppColors.textWhite,
            ),
          ),
          const SizedBox(width: 12),
          // 文字部分 - Prime + Sound (霓虹效果)
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Prime',
                  style: NeonTextStyle.neonSubtitle,
                ),
                TextSpan(
                  text: 'Sound',
                  style: NeonTextStyle.neonTitle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MessagesPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                const LogoWidget(),

                const SizedBox(height: 60),

                // 欢迎文字
                const Text(
                  'Chào mừng trở lại!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Đăng nhập để tiếp tục',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textGray.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: 40),

                // Email 输入框
                TextFormField(
                  controller: _emailController,
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    labelStyle: TextStyle(color: AppColors.textGray),
                    prefixIcon: Icon(Icons.email_outlined, color: AppColors.textGray),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập email';
                    }
                    if (!value.contains('@')) {
                      return 'Email không hợp lệ';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // 密码输入框
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(color: AppColors.textWhite),
                  decoration: InputDecoration(
                    labelText: 'Mật khẩu',
                    labelStyle: const TextStyle(color: AppColors.textGray),
                    prefixIcon: const Icon(Icons.lock_outlined, color: AppColors.textGray),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        color: AppColors.textGray,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập mật khẩu';
                    }
                    if (value.length < 6) {
                      return 'Mật khẩu phải có ít nhất 6 ký tự';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 12),

                // 忘记密码
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Quên mật khẩu?',
                      style: TextStyle(
                        color: AppColors.secondaryPurpleBlue,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 登录按钮
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    child: const Text(
                      'Đăng nhập',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 或使用社交登录
                Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.textGray.withOpacity(0.3))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Hoặc đăng nhập với',
                        style: TextStyle(
                          color: AppColors.textGray.withOpacity(0.7),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.textGray.withOpacity(0.3))),
                  ],
                ),

                const SizedBox(height: 20),

                // 社交登录按钮
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _socialLoginButton(Icons.g_mobiledata, 'Google'),
                    _socialLoginButton(Icons.facebook, 'Facebook'),
                    _socialLoginButton(Icons.apple, 'Apple'),
                  ],
                ),

                const SizedBox(height: 40),

                // 注册链接
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpPage()),
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Bạn chưa có tài khoản? ',
                        style: TextStyle(color: AppColors.textGray.withOpacity(0.8)),
                        children: [
                          TextSpan(
                            text: 'Đăng ký ngay',
                            style: const TextStyle(
                              color: AppColors.primaryNeonGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialLoginButton(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.textGray.withOpacity(0.2),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textWhite, size: 24),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 注册页面 ====================
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeTerms = false;

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      if (!_agreeTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vui lòng đồng ý với điều khoản'),
            backgroundColor: AppColors.errorRed,
          ),
        );
        return;
      }
      // 跳转到登录页面
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                const LogoWidget(),
                
                const SizedBox(height: 40),

                // 标题 - 居中
                const Text(
                  'Tạo tài khoản mới',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Đăng ký để bắt đầu sử dụng PrimeSound',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textGray.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: 30),

                // 姓名输入框
                SizedBox(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _nameController,
                    style: const TextStyle(color: AppColors.textWhite),
                    decoration: const InputDecoration(
                      labelText: 'Họ và tên',
                      labelStyle: TextStyle(color: AppColors.textGray),
                      prefixIcon: Icon(Icons.person_outline, color: AppColors.textGray),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập họ và tên';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // Email 输入框
                SizedBox(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _emailController,
                    style: const TextStyle(color: AppColors.textWhite),
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(color: AppColors.textGray),
                      prefixIcon: Icon(Icons.email_outlined, color: AppColors.textGray),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập email';
                      }
                      if (!value.contains('@')) {
                        return 'Email không hợp lệ';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // 密码输入框
                SizedBox(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    style: const TextStyle(color: AppColors.textWhite),
                    decoration: InputDecoration(
                      labelText: 'Mật khẩu',
                      labelStyle: const TextStyle(color: AppColors.textGray),
                      prefixIcon: const Icon(Icons.lock_outlined, color: AppColors.textGray),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: AppColors.textGray,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập mật khẩu';
                      }
                      if (value.length < 6) {
                        return 'Mật khẩu phải có ít nhất 6 ký tự';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // 确认密码输入框
                SizedBox(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    style: const TextStyle(color: AppColors.textWhite),
                    decoration: InputDecoration(
                      labelText: 'Nhập lại mật khẩu',
                      labelStyle: const TextStyle(color: AppColors.textGray),
                      prefixIcon: const Icon(Icons.lock_reset_outlined, color: AppColors.textGray),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        icon: Icon(
                          _obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                          color: AppColors.textGray,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập lại mật khẩu';
                      }
                      if (value != _passwordController.text) {
                        return 'Mật khẩu không khớp';
                      }
                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // 同意条款 - 居中
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _agreeTerms,
                        onChanged: (value) {
                          setState(() {
                            _agreeTerms = value ?? false;
                          });
                        },
                        fillColor: MaterialStateProperty.resolveWith(
                          (states) => _agreeTerms ? AppColors.primaryNeonGreen : AppColors.textGray,
                        ),
                      ),
                      Text.rich(
                        TextSpan(
                          text: 'Tôi đồng ý với ',
                          style: TextStyle(color: AppColors.textGray.withOpacity(0.8)),
                          children: [
                            TextSpan(
                              text: 'Điều khoản sử dụng',
                              style: const TextStyle(
                                color: AppColors.secondaryPurpleBlue,
                              ),
                            ),
                            TextSpan(
                              text: ' và ',
                              style: TextStyle(color: AppColors.textGray.withOpacity(0.8)),
                            ),
                            TextSpan(
                              text: 'Chính sách bảo mật',
                              style: const TextStyle(
                                color: AppColors.secondaryPurpleBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 注册按钮
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _handleSignUp,
                    child: const Text(
                      'Đăng ký',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // 或使用社交注册
                Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.textGray.withOpacity(0.3))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Hoặc đăng ký với',
                        style: TextStyle(
                          color: AppColors.textGray.withOpacity(0.7),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.textGray.withOpacity(0.3))),
                  ],
                ),

                const SizedBox(height: 20),

                // 社交登录按钮 - 居中
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _socialLoginButton(Icons.g_mobiledata, 'Google'),
                      const SizedBox(width: 12),
                      _socialLoginButton(Icons.facebook, 'Facebook'),
                      const SizedBox(width: 12),
                      _socialLoginButton(Icons.apple, 'Apple'),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // 登录链接
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: RichText(
                      text: TextSpan(
                        text: 'Bạn đã có tài khoản? ',
                        style: TextStyle(color: AppColors.textGray.withOpacity(0.8)),
                        children: [
                          TextSpan(
                            text: 'Đăng nhập ngay',
                            style: const TextStyle(
                              color: AppColors.primaryNeonGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialLoginButton(IconData icon, String label) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.textGray.withOpacity(0.2),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textWhite, size: 24),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 消息页面 ====================
class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final TextEditingController _messageController = TextEditingController();
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _chats = [
    {
      'name': 'Minh',
      'avatar': 'M',
      'lastMessage': 'Bạn đã nghe bài hát mới chưa?',
      'time': '10:30',
      'unread': 2,
      'isOnline': true,
    },
    {
      'name': 'Lan',
      'avatar': 'L',
      'lastMessage': 'Cảm ơn bạn đã chia sẻ!',
      'time': '9:45',
      'unread': 0,
      'isOnline': false,
    },
    {
      'name': 'Tuấn',
      'avatar': 'T',
      'lastMessage': 'Hẹn gặp lại vào cuối tuần nhé',
      'time': 'Yesterday',
      'unread': 1,
      'isOnline': true,
    },
    {
      'name': 'Hà',
      'avatar': 'H',
      'lastMessage': 'Tuyệt vời! 🎉',
      'time': 'Yesterday',
      'unread': 0,
      'isOnline': false,
    },
    {
      'name': 'Khánh',
      'avatar': 'K',
      'lastMessage': 'Ok, lát nữa gặp nhau',
      'time': 'Monday',
      'unread': 0,
      'isOnline': false,
    },
  ];

  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Xin chào! Tôi có thể giúp gì cho bạn?',
      'isSender': false,
      'time': '10:15',
    },
    {
      'text': 'Tôi muốn biết về gói Premium',
      'isSender': true,
      'time': '10:18',
    },
    {
      'text': 'Gói Premium chỉ với 59.000đ/tháng. Bạn sẽ được nghe nhạc không quảng cáo, chất lượng cao và tải offline.',
      'isSender': false,
      'time': '10:19',
    },
    {
      'text': 'Nghe tuyệt vời! Tôi sẽ mua gói Premium',
      'isSender': true,
      'time': '10:22',
    },
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isNotEmpty) {
      setState(() {
        _messages.add({
          'text': _messageController.text,
          'isSender': true,
          'time': 'Now',
        });
        _messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Column(
        children: [
          // ===== 顶部导航栏 =====
          Container(
            padding: const EdgeInsets.only(
              top: 40,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.backgroundDark,
              border: Border(
                bottom: BorderSide(
                  color: AppColors.textGray.withOpacity(0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                // Logo + Tên
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryNeonGreen,
                            AppColors.secondaryPurpleBlue,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.music_note,
                        size: 18,
                        color: AppColors.textWhite,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'PrimeSound',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // 通知铃铛
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.inputFieldDark,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.notifications_none,
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(width: 12),
                // 用户头像
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primaryNeonGreen,
                        AppColors.secondaryPurpleBlue,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: AppColors.textWhite,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          // ===== 聊天区域 =====
          Expanded(
            child: Container(
              color: AppColors.backgroundDark,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: ListView.builder(
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  final isSender = message['isSender'];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: isSender
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isSender) ...[
                          // 助手头像
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primaryNeonGreen,
                                  AppColors.secondaryPurpleBlue,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.headset_mic,
                              color: AppColors.textWhite,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Expanded(
                          child: Align(
                            alignment: isSender
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              constraints: BoxConstraints(
                                maxWidth:
                                    MediaQuery.of(context).size.width * 0.75,
                              ),
                              decoration: BoxDecoration(
                                color: isSender
                                    ? Colors.white.withOpacity(0.15)
                                    : AppColors.cardDark,
                                border: isSender
                                    ? Border.all(
                                        color: Colors.white.withOpacity(0.2),
                                        width: 1,
                                      )
                                    : null,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                message['text'],
                                style: const TextStyle(
                                  color: AppColors.textWhite,
                                  fontSize: 15,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (isSender) ...[
                          const SizedBox(width: 10),
                          // 用户头像
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.inputFieldDark,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: AppColors.textWhite,
                              size: 18,
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // ===== 输入区域 =====
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            decoration: BoxDecoration(
              color: AppColors.backgroundDark,
              border: Border(
                top: BorderSide(
                  color: AppColors.textGray.withOpacity(0.1),
                ),
              ),
            ),
            child: Row(
              children: [
                // 用户头像
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.inputFieldDark,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: AppColors.textWhite,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                // 输入框
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.inputFieldDark,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: 15,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Thêm bình luận...',
                        hintStyle: TextStyle(
                          color: AppColors.textGray,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // 表情按钮
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.inputFieldDark,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.emoji_emotions_outlined,
                    color: AppColors.textWhite,
                  ),
                ),
                const SizedBox(width: 12),
                // 发送按钮
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primaryNeonGreen,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(
                      Icons.send,
                      color: AppColors.textDark,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== 底部导航栏 =====
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.cardDark,
              border: Border(
                top: BorderSide(
                  color: AppColors.textGray.withOpacity(0.1),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(Icons.home, 'Trang chủ', 0),
                _buildNavItem(Icons.search, 'Tìm kiếm', 1),
                _buildNavItem(Icons.library_music, 'Thư viện', 2),
                _buildNavItem(Icons.person, 'Hồ sơ', 3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected
                ? AppColors.primaryNeonGreen
                : AppColors.textGray.withOpacity(0.6),
            size: 26,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected
                  ? AppColors.primaryNeonGreen
                  : AppColors.textGray.withOpacity(0.6),
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
