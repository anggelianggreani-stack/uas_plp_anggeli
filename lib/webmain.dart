import 'package:flutter/material.dart';
import 'component.dart';

class WebMain extends StatelessWidget {
  final int activeIndex;
  final VoidCallback onBackFromBlog;

  const WebMain({
    super.key,
    required this.activeIndex,
    required this.onBackFromBlog,
  });

  @override
  Widget build(BuildContext context) {
    switch (activeIndex) {
      case 0:
        return const _WebHomePage();
      case 1:
        return const _WebWorksPage();
      case 2:
        return _WebBlogPage(onBack: onBackFromBlog);
      case 3:
        return const _WebAboutPage();
      case 4:
        return const _WebContactPage();
      default:
        return const _WebHomePage();
    }
  }
}

// ================= HOME PAGE =================

class _WebHomePage extends StatelessWidget {
  const _WebHomePage();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // HELLO I'M SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 120,
              vertical: 95,
            ),
            color: Colors.white,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 1200,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Expanded(
                      child: _HomeText(),
                    ),
                    SizedBox(width: 50),
                    _ProfileImage(),
                  ],
                ),
              ),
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
              horizontal: 120,
              vertical: 100,
            ),
            color: Colors.white,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/elemen.jpg',
                    height: 300,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 80),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 25),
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
                ),
              ],
            ),
          ),

          // WHAT I DO SECTION
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 120,
              vertical: 100,
            ),
            color: Colors.white,
            child: Column(
              children: [
                const Text(
                  'What I Do?',
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _WhatIDoCard(
                        image: 'assets/elemen2.png',
                        title: 'Web Development',
                        description:
                        'Building responsive and user-friendly websites',
                      ),
                    ),
                    const SizedBox(width: 25),
                    Expanded(
                      child: _WhatIDoCard(
                        image: 'assets/elemen3.png',
                        title: 'App Development',
                        description:
                        'Developing mobile applications with Flutter',
                      ),
                    ),
                    const SizedBox(width: 25),
                    Expanded(
                      child: _WhatIDoCard(
                        image: 'assets/elemen4.png',
                        title: 'Back-end Development',
                        description:
                        'Managing application data and back-end '
                            'service using Firebase',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // CONTACT ME SECTION
          const ContactSection(isMobile: false),
        ],
      ),
    );
  }
}

// ================= HOME TEXT =================

class _HomeText extends StatelessWidget {
  const _HomeText();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
          style: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.bold,
            color: Color(0xFF444444),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Digital Business Student',
          style: TextStyle(
            fontSize: 23,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 25),
        const _WebContactInfo(
          icon: Icons.email,
          text: 'anggelianggreani@itbss.ac.id',
        ),
        const _WebContactInfo(
          icon: Icons.phone,
          text: '+62 896 7749 6908',
        ),
        const _WebContactInfo(
          icon: Icons.location_on,
          text: 'Pontianak, Indonesia',
        ),
      ],
    );
  }
}

// ================= PROFILE IMAGE =================

class _ProfileImage extends StatelessWidget {
  const _ProfileImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      height: 250,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF22DDB5),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF55F5D0).withOpacity(0.35),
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
              size: 100,
              color: Colors.grey,
            );
          },
        ),
      ),
    );
  }
}

// ================= CONTACT INFO =================

class _WebContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _WebContactInfo({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            size: 17,
            color: Colors.black54,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// ================= WORKS PAGE =================

class _WebWorksPage extends StatelessWidget {
  const _WebWorksPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // BANNER ATAS (SLIVER APP BAR)
        SliverAppBar(
          expandedHeight: 380,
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
                    child: const Icon(
                      Icons.computer,
                      size: 120,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),
                Container(color: Colors.black.withOpacity(0.15)),
              ],
            ),
          ),
        ),

        // ISI HALAMAN WORKS DI BAWAH BANNER
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 140,
              vertical: 70,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Works',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Center(
                  child: Text(
                    'Some projects and experiences that I have worked on.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 50),

                // ================= PROYEK 1: AERISH =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(35),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/logo.jpg',
                          width: 220,
                          height: 250,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 220,
                                height: 250,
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
                      const SizedBox(width: 45),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Aerish',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              'Aerish is a fashion business that offers '
                                  'casual T-shirts inspired by song lyrics. '
                                  'The project combines music, fashion, and '
                                  'creativity into everyday clothing.',
                              style: TextStyle(
                                fontSize: 17,
                                height: 1.7,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              'Fashion Business | Digital Business Project',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30), // JARAK ANTAR KARTU

                // ================= PROYEK 2: PORTFOLIO =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(35),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/profil.png',
                          width: 220,
                          height: 250,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                width: 220,
                                height: 250,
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
                      const SizedBox(width: 45),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal Portfolio',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 15),
                            Text(
                              'A responsive personal portfolio website built '
                                  'with Flutter to showcase my profile, skills, '
                                  'projects, and digital business journey in a '
                                  'clean and modern layout.',
                              style: TextStyle(
                                fontSize: 17,
                                height: 1.7,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              'Web Development | Flutter Project',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black54,
                              ),
                            ),
                          ],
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

// ================= BLOG PAGE =================

class _WebBlogPage extends StatefulWidget {
  final VoidCallback onBack;


  const _WebBlogPage({required this.onBack});


  @override
  State<_WebBlogPage> createState() => _WebBlogPageState();
}


class _WebBlogPageState extends State<_WebBlogPage> {
  bool _isExpanded = false;


  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 380,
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
            const SizedBox(width: 12),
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
                  left: 35,
                  bottom: 28,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),),
                    child: const Text(
                      'Welcome to my blog',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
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
            padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 30),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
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
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(8),),
                            child: const Text(
                              'Dive Deep into Flutter with Anggeli Anggreani: A Comprehensive Guide',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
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
                          fontSize: 15,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


// ================= ABOUT PAGE =================

class _WebAboutPage extends StatelessWidget {
  const _WebAboutPage();


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 140, vertical: 80),
      child: Column(
        children: [
          // Bagian Atas: About me di Kiri, Foto Profil Bulat di Kanan
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'About me',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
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
              ),
              const SizedBox(width: 60),
              Container(
                width: 280,
                height: 280,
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
                    errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.person, size: 120),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 110),

          // Zig-Zag 1: Web development (Gambar Kiri, Teks Kanan)
          Row(
            children: [
              Container(
                width: 240,
                height: 240,
                padding: const EdgeInsets.all(25),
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/elemen2.png',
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
              ),
              const SizedBox(width: 90),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Web development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "I'm here to build your presence online with state of the art web apps",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 90),


          // Zig-Zag 2: App development (Teks Kiri, Gambar Kanan)
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'App development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Do you need a high-performance, responsive and beautiful app? Don't worry. I've got you covered.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 90),
              Container(
                width: 240,
                height: 240,
                padding: const EdgeInsets.all(25),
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/elemen3.png',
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
              ),
            ],
          ),
          const SizedBox(height: 90),


          // Zig-Zag 3: Back-end development (Gambar Kiri, Teks Kanan)
          Row(
            children: [
              Container(
                width: 240,
                height: 240,
                padding: const EdgeInsets.all(25),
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/elemen4.png',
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
              ),
              const SizedBox(width: 90),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Back-end development',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      "Do you want your back-end to be highly scalable and secure? Let's have a conversation on how I can help you with that.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

// ================= CONTACT PAGE =================

class _WebContactPage extends StatelessWidget {
  const _WebContactPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // BANNER ATAS (IKUT NAIK SAAT DI-SCROLL)
        SliverAppBar(
          expandedHeight: 380,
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
                      size: 120,
                      color: Colors.blueGrey,
                    ),
                  ),
                ),
                Container(color: Colors.black.withOpacity(0.15)),
              ],
            ),
          ),
        ),

        // ISI CONTACT ME DI BAWAH BANNER
        const SliverToBoxAdapter(
          child: ContactSection(isMobile: false),
        ),
      ],
    );
  }
}

// ================= WHAT I DO CARD =================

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
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 220,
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
        const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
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