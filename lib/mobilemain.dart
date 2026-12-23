import 'package:flutter/material.dart';
import 'component.dart';

class MobileMain extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onBackFromBlog;

  const MobileMain({
    super.key,
    required this.activeIndex,
    required this.onBackFromBlog,
  });

  @override
  Widget build(BuildContext context) {
    switch (activeIndex) {
      case 0:
        return const _MobileHomePage();
      case 1:
        return const _MobileWorksPage();
      case 2:
        return _MobileBlogPage(onBack: onBackFromBlog);
      case 3:
        return const _MobileAboutPage();
      case 4:
        return const _MobileContactPage();
      default:
        return const _MobileHomePage();
    }
  }
}

// ==================== HOME PAGE ====================

class _MobileHomePage extends StatelessWidget {
  const _MobileHomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // HELLO I'M SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 50,
            ),
            color: Colors.white,
            child: Column(
              children: [
                const _MobileProfileImage(),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF55F5D0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Hello I'm",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Anggeli Anggreani',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF444444),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Digital Business Student',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),
                const _MobileContactInfo(
                  icon: Icons.email,
                  text: 'anggelianggreani@itbss.ac.id',
                ),
                const _MobileContactInfo(
                  icon: Icons.phone,
                  text: '+62 896 7749 6908',
                ),
                const _MobileContactInfo(
                  icon: Icons.location_on,
                  text: 'Pontianak, Indonesia',
                ),
              ],
            ),
          ),

          // DIVIDER
          Container(
            height: 1,
            color: Colors.black12,
          ),

          // ABOUT ME SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 55,
            ),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/elemen.jpg',
                    height: 220,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.devices,
                        size: 120,
                        color: Colors.teal,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
                const Text(
                  'About Me',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'I am a Digital Business student who is interested '
                      'in business development, creativity, and technology. '
                      'I enjoy learning new things and turning creative '
                      'ideas into useful digital solutions.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.7,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    SkillChip(label: 'Business'),
                    SkillChip(label: 'Marketing'),
                    SkillChip(label: 'Canva'),
                    SkillChip(label: 'Desain'),
                    SkillChip(label: 'Flutter'),
                  ],
                ),
              ],
            ),
          ),

          // WHAT I DO SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 55,
            ),
            color: Colors.white,
            child: const Column(
              children: [
                Text(
                  'What I Do?',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 40),
                _WhatIDoCard(
                  image: 'assets/elemen2.png',
                  title: 'Web Development',
                  description:
                  'Building responsive and user-friendly websites',
                ),
                SizedBox(height: 36),
                _WhatIDoCard(
                  image: 'assets/elemen3.png',
                  title: 'App Development',
                  description: 'Developing mobile applications with Flutter',
                ),
                SizedBox(height: 36),
                _WhatIDoCard(
                  image: 'assets/elemen4.png',
                  title: 'Back-end Development',
                  description:
                  'Managing application data and back-end '
                      'service using Firebase',
                ),
              ],
            ),
          ),

          // CONTACT ME SECTION
          const ContactSection(isMobile: true),
        ],
      ),
    );
  }
}

// ==================== PROFILE IMAGE ====================

class _MobileProfileImage extends StatelessWidget {
  const _MobileProfileImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 210,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF22DDB5),
          width: 3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x5955F5D0),
            blurRadius: 18,
            spreadRadius: 3,
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/pp.jpg',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.person,
              size: 90,
              color: Colors.grey,
            );
          },
        ),
      ),
    );
  }
}

// ==================== CONTACT INFO ====================

class _MobileContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MobileContactInfo({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 17,
            color: Colors.black54,
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== WORKS PAGE ====================

class _MobileWorksPage extends StatelessWidget {
  const _MobileWorksPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // BANNER ATAS (SLIVER APP BAR)
        SliverAppBar(
          expandedHeight: 260,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.grey.shade200,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=1600&q=80',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.blueGrey.shade100,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.computer,
                      size: 90,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),
                Container(color: const Color(0x26000000)),
              ],
            ),
          ),
        ),

        // ISI HALAMAN WORKS DI BAWAH BANNER
        SliverToBoxAdapter(
          child: Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 45,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Works',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Center(
                  child: Text(
                    'Some projects and experiences that I have worked on.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 36),

                // ================= PROYEK 1: AERISH =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/logo.jpg',
                          width: double.infinity,
                          height: 240,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: double.infinity,
                                height: 240,
                                color: Colors.grey.shade300,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  size: 45,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Aerish',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Aerish is a fashion business that offers '
                            'casual T-shirts inspired by song lyrics. '
                            'The project combines music, fashion, and '
                            'creativity into everyday clothing.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Fashion Business | Digital Business Project',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ================= PROYEK 2: PORTFOLIO =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/profil.png',
                          width: double.infinity,
                          height: 240,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: double.infinity,
                                height: 240,
                                color: Colors.grey.shade300,
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  size: 45,
                                  color: Colors.grey,
                                ),
                              ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Personal Portfolio',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'A responsive personal portfolio website built '
                            'with Flutter to showcase my profile, skills, '
                            'projects, and digital business journey in a '
                            'clean and modern layout.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Web Development | Flutter Project',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ==================== BLOG PAGE ====================

class _MobileBlogPage extends StatefulWidget {
  final VoidCallback onBack;

  const _MobileBlogPage({
    required this.onBack,
  });

  @override
  State<_MobileBlogPage> createState() => _MobileBlogPageState();
}

class _MobileBlogPageState extends State<_MobileBlogPage> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black87),
              onPressed: widget.onBack,
            ),
            actions: [
              Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.black87),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
              const SizedBox(width: 4),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1600&q=80',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: Colors.teal.shade200),
                  ),
                  Positioned(
                    left: 20,
                    bottom: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),),
                      child: const Text(
                        'Welcome to my blog',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 28,
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.black87, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(8),),
                                child: const Text(
                                  'Dive Deep into Flutter with Anggeli Anggreani: A Comprehensive Guide',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              icon: Icon(
                                _isExpanded
                                    ? Icons.cancel_outlined
                                    : Icons.add_circle_outline,
                                color: Colors.black87,
                              ),
                              onPressed: () =>
                                  setState(() => _isExpanded = !_isExpanded),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _isExpanded
                              ? 'Flutter has rapidly become one of the most sought-after frameworks for cross-platform mobile and web development. '
                              'As developers worldwide are making the shift to Flutter, building responsive applications from a single codebase has never been easier.\n\n'
                              '1. Responsive Architecture: Menggunakan LayoutBuilder untuk memisahkan tampilan desktop dan mobile secara efisien.\n'
                              '2. Smooth Animations: Memanfaatkan AnimationController dan AnimatedContainer untuk pengalaman pengguna yang interaktif.\n'
                              '3. Cloud Integration: Menghubungkan aplikasi dengan Firebase untuk autentikasi dan database real-time.'
                              : 'Flutter has rapidly become one of the most sought-after frameworks for cross-platform mobile development. '
                              'As developers worldwide are making the shift to Flutter, the demand for comprehensive learning resources is on the rise. '
                              'In this article, I share my journey building multi-platform apps for Android, iOS, Web, and Desktop...',
                          style: const TextStyle(
                            fontSize: 14.5,
                            color: Colors.black87,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== ABOUT PAGE ====================

class _MobileAboutPage extends StatelessWidget {
  const _MobileAboutPage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        color: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 50,
        ),
        child: Column(
          children: [
            // FOTO PROFIL BULAT
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black87, width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0xFF64FFDA),
                    spreadRadius: 3,
                    blurRadius: 12,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/pp.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey.shade200,
                    alignment: Alignment.center,
                    child: const Icon(Icons.person, size: 90, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 36),

            // TEKS ABOUT ME & SKILL CHIPS
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About me',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'I am a Digital Business student who is interested '
                      'in business development, creativity, and technology. '
                      'I enjoy learning new things and turning creative '
                      'ideas into useful digital solutions.',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.7,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    SkillChip(label: 'Business'),
                    SkillChip(label: 'Marketing'),
                    SkillChip(label: 'Canva'),
                    SkillChip(label: 'Desain'),
                    SkillChip(label: 'Flutter'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 64),

            // KARTU LAYANAN (VERSI VERTIKAL DARI ZIG-ZAG WEB)
            const _MobileServiceCard(
              imagePath: 'assets/elemen2.png',
              title: 'Web development',
              description:
              "I'm here to build your presence online with state of the art web apps",
            ),
            const SizedBox(height: 50),
            const _MobileServiceCard(
              imagePath: 'assets/elemen3.png',
              title: 'App development',
              description:
              "Do you need a high-performance, responsive and beautiful app? Don't worry. I've got you covered.",
            ),
            const SizedBox(height: 50),
            const _MobileServiceCard(
              imagePath: 'assets/elemen4.png',
              title: 'Back-end development',
              description:
              "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that.",
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _MobileServiceCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const _MobileServiceCard({
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 200,
          height: 200,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFF55F5D0),
              width: 1.5,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x8055F5D0),
                blurRadius: 18,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Container(
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_not_supported,
                size: 45,
                color: Colors.grey,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black87,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

// ==================== CONTACT PAGE ====================

class _MobileContactPage extends StatelessWidget {
  const _MobileContactPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // BANNER ATAS (IKUT NAIK SAAT DI-SCROLL)
        SliverAppBar(
          expandedHeight: 260,
          automaticallyImplyLeading: false,
          backgroundColor: Colors.grey.shade200,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/kontak.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.blueGrey.shade100,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.mail_outline,
                      size: 90,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),
                Container(color: const Color(0x26000000)),
              ],
            ),
          ),
        ),

        // ISI CONTACT ME DI BAWAH BANNER
        const SliverToBoxAdapter(
          child: ContactSection(isMobile: true),
        ),
      ],
    );
  }
}

// ==================== WHAT I DO CARD ====================

class _WhatIDoCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const _WhatIDoCard({
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.asset(
            image,
            width: 180,
            height: 130,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 180,
                height: 130,
                color: Colors.grey.shade300,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.image_not_supported,
                  size: 45,
                  color: Colors.grey,
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.black87,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}