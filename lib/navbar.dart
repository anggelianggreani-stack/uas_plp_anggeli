import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(int) onPageChanged;
  final int activeIndex;
  final bool isMobile;

  const NavBar({
    super.key,
    required this.onPageChanged,
    required this.activeIndex,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFF8F9FA),
      elevation: 0,
      leading: Builder(
        builder: (context) => Tooltip(
          message: 'Open navigation menu',
          child: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87, size: 26),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      title: isMobile
          ? const Text(
        'Portofolio',
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      )
          : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavBarItem(
              title: 'Home',
              isActive: activeIndex == 0,
              onTap: () => onPageChanged(0),
            ),
            _NavBarItem(
              title: 'Works',
              isActive: activeIndex == 1,
              onTap: () => onPageChanged(1),
            ),
            _NavBarItem(
              title: 'Blog',
              isActive: activeIndex == 2,
              onTap: () => onPageChanged(2),
            ),
            _NavBarItem(
              title: 'About',
              isActive: activeIndex == 3,
              onTap: () => onPageChanged(3),
            ),
            _NavBarItem(
              title: 'Contact',
              isActive: activeIndex == 4,
              onTap: () => onPageChanged(4),
            ),
          ],
        ),
      ),
      actions: isMobile ? null : const [SizedBox(width: 56)],
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(65);
}

class _NavBarItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool showUnderline = widget.isActive || _isHovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: showUnderline
                    ? const Color(0xFF64FFDA)
                    : Colors.transparent,
                width: 2.5,
              ),
            ),
          ),
          child: Text(
            widget.title,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// DRAWER (FOTO PROFIL + NAMA + LOGO SOSIAL MEDIA + MENU MOBILE)
// =========================================================================
class MobileDrawer extends StatelessWidget {
  final Function(int) onPageChanged;
  final bool isMobile;

  // Pastikan username IG (tanpa @) & link profil di bawah sudah benar
  static const String _instagramUsername = 'anggeli.anggreani';
  static const String _instagramUrl =
      'https://www.instagram.com/$_instagramUsername/';
  static const String _facebookUrl =
      'https://www.facebook.com/share/1JcCgsPPD8/';
  static const String _githubUrl = 'https://github.com/anggelianggreani-stack';

  const MobileDrawer({
    super.key,
    required this.onPageChanged,
    this.isMobile = false,
  });

  Future<void> _openInstagram() async {
    final bool isMobilePlatform = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);

    if (isMobilePlatform) {
      final Uri appUri =
      Uri.parse('instagram://user?username=$_instagramUsername');
      try {
        final bool openedApp = await launchUrl(
          appUri,
          mode: LaunchMode.externalApplication,
        );
        if (openedApp) return;
      } catch (_) {
        // Jika aplikasi IG tidak terpasang, lanjut buka lewat browser
      }
    }

    await _openLink(_instagramUrl);
  }

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );
      if (!launched) {
        await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
          webOnlyWindowName: '_blank',
        );
      }
    } catch (e) {
      try {
        await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
          webOnlyWindowName: '_blank',
        );
      } catch (e2) {
        debugPrint('Gagal membuka link $url: $e2');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Foto Profil Lingkaran dengan Bingkai Hijau Mint
              Container(
                width: 145,
                height: 145,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF64FFDA),
                    width: 4,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/pp.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFFF3D2C1),
                      child: const Icon(
                        Icons.person,
                        size: 75,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Anggeli Anggreani',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 24),
              // 3 Logo Sosial Media (IG, FB, GitHub)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialImageButton(
                    imagePath: 'assets/ig.png',
                    tooltip: 'Instagram',
                    fallback: _instagramIcon(),
                    onTap: () {
                      _openInstagram();
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 24),
                  _socialImageButton(
                    imagePath: 'assets/fb.png',
                    tooltip: 'Facebook',
                    fallback: const Icon(
                      Icons.facebook,
                      size: 32,
                      color: Colors.black87,
                    ),
                    onTap: () {
                      _openLink(_facebookUrl);
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 24),
                  _socialImageButton(
                    imagePath: 'assets/github.png',
                    tooltip: 'GitHub',
                    fallback: const Icon(
                      Icons.code,
                      size: 32,
                      color: Colors.black87,
                    ),
                    onTap: () {
                      _openLink(_githubUrl);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              // Menu navigasi tambahan saat layar mobile
              if (isMobile) ...[
                const SizedBox(height: 28),
                const Divider(),
                _mobileNavTile(context, 'Home', 0),
                _mobileNavTile(context, 'Works', 1),
                _mobileNavTile(context, 'Blog', 2),
                _mobileNavTile(context, 'About', 3),
                _mobileNavTile(context, 'Contact', 4),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialImageButton({
    required String imagePath,
    required String tooltip,
    required Widget fallback,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Tooltip(
        message: tooltip,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Image.asset(
            imagePath,
            width: 32,
            height: 32,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              debugPrint('GAGAL LOAD $imagePath: $error');
              return SizedBox(
                width: 32,
                height: 32,
                child: Center(child: fallback),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _instagramIcon() {
    return Container(
      width: 27,
      height: 27,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7.5),
        border: Border.all(
          color: Colors.black87,
          width: 2.4,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 11.5,
            height: 11.5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.black87,
                width: 2.2,
              ),
            ),
          ),
          Positioned(
            top: 2.5,
            right: 2.5,
            child: Container(
              width: 3.2,
              height: 3.2,
              decoration: const BoxDecoration(
                color: Colors.black87,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mobileNavTile(BuildContext context, String title, int index) {
    return ListTile(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.pop(context);
        onPageChanged(index);
      },
    );
  }
}