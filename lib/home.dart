import 'package:flutter/material.dart';
import 'dart:ui';

void main() {
  runApp(const InfraRayAssetHubApp());
}

class InfraRayAssetHubApp extends StatelessWidget {
  const InfraRayAssetHubApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InfraRay Asset Hub | Precision Engineering',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0C0E14),
        fontFamily: 'Geist',
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Geist', fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: -0.04, height: 1.1),
          headlineLarge: TextStyle(fontFamily: 'Geist', fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -0.03),
          headlineMedium: TextStyle(fontFamily: 'Geist', fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.02),
          bodyLarge: TextStyle(fontFamily: 'Inter', fontSize: 18, color: Color(0xFFC2C6D6), height: 1.55),
          bodyMedium: TextStyle(fontFamily: 'Inter', fontSize: 16, color: Color(0xFFC2C6D6), height: 1.5),
          labelMedium: TextStyle(fontFamily: 'JetBrains Mono', fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.02),
        ),
      ),
      home: const LandingIndexPage(),
    );
  }
}

class LandingIndexPage extends StatefulWidget {
  const LandingIndexPage({Key? key}) : super(key: key);

  @override
  State<LandingIndexPage> createState() => _LandingIndexPageState();
}

class _LandingIndexPageState extends State<LandingIndexPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  static const Color colorPrimary = Color(0xFFADC6FF);
  static const Color colorOnPrimary = Color(0xFF002E6A);
  static const Color colorBackground = Color(0xFF0C0E14);
  static const Color colorSurfaceContainer = Color(0xFF1E1F26);
  static const Color colorSurfaceContainerLow = Color(0xFF191B22);
  static const Color colorSurfaceContainerLowest = Color(0xFF0C0E14);
  static const Color colorOnSurfaceVariant = Color(0xFFC2C6D6);
  static const Color colorOutlineVariant = Color(0xFF424754);
  static const Color colorOutline = Color(0xFF8C909F);
  static const Color colorTertiary = Color(0xFF4CD7F6);
  static const Color colorSecondary = Color(0xFFB7C8E1);

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isDesktop = width >= 1024;
    bool isTablet = width >= 640 && width < 1024;

    return Scaffold(
      key: _scaffoldKey,
      drawer: !isDesktop ? _buildMobileDrawer() : null,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: TechGridPainter(),
            ),
          ),
          SelectionArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  SizedBox(height: isDesktop ? 72 : 64),
                  _buildHeroSection(width, isDesktop),
                  _buildProfessionalWorkflowsSection(width, isDesktop),
                  _buildMultiEngineSplitSection(width, isDesktop),
                  _buildLatestReleasesSection(width, isDesktop, isTablet),
                  _buildSubscriptionCTASection(width, isDesktop),
                  _buildMasterclassSection(width, isDesktop),
                  _buildFooterSection(width, isDesktop),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildHeader(isDesktop),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(bool isDesktop) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: isDesktop ? 72 : 64,
          decoration: BoxDecoration(
            color: colorBackground.withOpacity(0.85),
            border: Border(bottom: BorderSide(color: Colors.white.withOpacity(0.05))),
          ),
          padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16),
          child: Row(
            children: [
              const Text(
                'InfraRay',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorPrimary, letterSpacing: -0.02),
              ),
              if (isDesktop) ...[
                const SizedBox(width: 48),
                _buildHeaderNavLink('Unity Engine', active: true),
                _buildHeaderNavLink('Unreal Engine'),
                _buildHeaderNavLink('Website'),
                _buildHeaderNavLink('Project Hub'),
              ],
              const Spacer(),
              if (isDesktop || MediaQuery.of(context).size.width >= 640)
                Container(
                  width: MediaQuery.of(context).size.width >= 1200 ? 192 : 128,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colorSurfaceContainer.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: colorOutlineVariant.withOpacity(0.2)),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const Icon(Icons.search, size: 18, color: colorOutline),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search assets...',
                            hintStyle: TextStyle(color: colorOutline.withOpacity(0.5), fontSize: 16),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(width: 24),
              if (MediaQuery.of(context).size.width >= 640)
                Container(
                  width: isDesktop ? 36 : 32,
                  height: isDesktop ? 36 : 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: colorOutlineVariant.withOpacity(0.3)),
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=256&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              if (!isDesktop) ...[
                const SizedBox(width: 16),
                IconButton(
                  icon: const Icon(Icons.menu, size: 28, color: colorOnSurfaceVariant),
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderNavLink(String label, {bool active = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      key: ValueKey(label),
      child: InteractiveHoverWidget(
        builder: (isHovered) {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: active || isHovered ? colorPrimary : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'JetBrains Mono',
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: active || isHovered ? colorPrimary : colorOnSurfaceVariant,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileDrawer() {
    return Drawer(
      backgroundColor: colorBackground.withOpacity(0.95),
      child: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Menu', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorPrimary)),
                IconButton(
                  icon: const Icon(Icons.close, size: 28, color: colorOnSurfaceVariant),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
            const SizedBox(height: 32),
            _buildDrawerLink('Unity Hub', isPrimary: true),
            _buildDrawerLink('Unreal Hub'),
            _buildDrawerLink('Project Hub'),
            _buildDrawerLink('Website'),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorSurfaceContainer.withOpacity(0.6),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: colorPrimary.withOpacity(0.3)),
                      image: const DecorationImage(
                        image: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=256&q=80'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Dev Account', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                      Text('Pro Tier Active', style: TextStyle(fontSize: 14, color: colorOutline)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            GradientButton(
              onPressed: () {},
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                child: const Text('Manage Assets', style: TextStyle(color: colorOnPrimary, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerLink(String title, {bool isPrimary = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: isPrimary ? colorPrimary : Colors.white,
        ),
      ),
    );
  }

  Widget _buildHeroSection(double width, bool isDesktop) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isDesktop ? width * 0.45 : 500),
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 64),
      child: LayoutBuilder(builder: (context, constraints) {
        if (!isDesktop) {
          return Column(
            children: [
              _buildHeroLeftColumn(true),
              const SizedBox(height: 48),
              _buildHeroRightColumn(width),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 12, child: _buildHeroLeftColumn(false)),
            const Spacer(flex: 1),
            Expanded(flex: 11, child: _buildHeroRightColumn(width)),
          ],
        );
      }),
    );
  }

  Widget _buildHeroLeftColumn(bool centerAligned) {
    return Column(
      crossAxisAlignment: centerAligned ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: colorPrimary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: colorPrimary.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(color: colorPrimary, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              const Text('V4.2 PRO HUB', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: 2.0, color: colorPrimary)),
            ],
          ),
        ),
        const SizedBox(height: 32),
        RichText(
          textAlign: centerAligned ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            style: TextStyle(
              fontFamily: 'Geist',
              fontSize: centerAligned ? 32 : 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.1,
            ),
            children: const [
              TextSpan(text: 'Infrastructure for '),
              TextSpan(text: 'High-Fidelity', style: TextStyle(color: colorPrimary, fontStyle: FontStyle.italic)),
              TextSpan(text: ' Worlds.'),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'Enterprise-grade pipelines, shaders, and assets optimized for high-performance real-time environments. Built for developers.',
          textAlign: centerAligned ? TextAlign.center : TextAlign.start,
          style: const TextStyle(fontSize: 18, color: colorOnSurfaceVariant, height: 1.55),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: centerAligned ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            GradientButton(
              onPressed: () {},
              borderRadius: BorderRadius.circular(99),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                child: Row(
                  children: const [
                    Text('Explore Catalog', style: TextStyle(color: colorOnPrimary, fontWeight: FontWeight(25), fontSize: 16)),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18, color: colorOnPrimary),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white.withOpacity(0.05),
                side: BorderSide(color: colorOutlineVariant.withOpacity(0.3)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
              ),
              child: const Text('Community', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 16)),
            ),
          ],
        ),
        const SizedBox(height: 48),
        Row(
          mainAxisAlignment: centerAligned ? MainAxisAlignment.spaceEvenly : MainAxisAlignment.start,
          children: [
            _buildStatMetric('2.5k+', 'Assets'),
            _buildVerticalDivider(),
            _buildStatMetric('48h', 'Support'),
            _buildVerticalDivider(),
            _buildStatMetric('99%', 'Uptime'),
          ],
        )
      ],
    );
  }

  Widget _buildStatMetric(String count, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(count, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: colorPrimary)),
        Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: colorOutline, letterSpacing: 1.5)),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 32),
      width: 1,
      color: colorOutlineVariant.withOpacity(0.2),
    );
  }

  Widget _buildHeroRightColumn(double width) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: colorPrimary.withOpacity(isHovered ? 0.3 : 0.1),
                    blurRadius: 48,
                    spreadRadius: 4,
                  )
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    color: colorSurfaceContainerLow.withOpacity(0.4),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&w=800&q=80',
                      fit: BoxFit.cover,
                      opacity: const AlwaysStoppedAnimation(0.9),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 24,
              right: 24,
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: colorBackground.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withOpacity(0.05)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('FEATURED', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colorPrimary, letterSpacing: 1.5)),
                            SizedBox(height: 4),
                            Text('Cyber-City Kit 2.0', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          ],
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(color: colorPrimary, shape: BoxShape.circle),
                          child: const Icon(Icons.play_arrow, color: colorOnPrimary, size: 20),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        );
      },
    );
  }

  Widget _buildProfessionalWorkflowsSection(double width, bool isDesktop) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Built for Professionals', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                    SizedBox(height: 16),
                    Text('Every asset is rigorously tested against industry-standard memory and performance benchmarks. Guaranteed zero broken references.',
                        style: TextStyle(fontSize: 18, color: colorOnSurfaceVariant, height: 1.55)),
                  ],
                ),
              ),
              if (isDesktop)
                Row(
                  children: [
                    _buildWorkflowArrowButton(Icons.chevron_left),
                    const SizedBox(width: 12),
                    _buildWorkflowArrowButton(Icons.chevron_right),
                  ],
                )
            ],
          ),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            if (!isDesktop) {
              return Column(
                children: [
                  _buildWorkflowCard('Verification', 'Technical audit before listing. Guaranteed zero broken references and production-ready metadata.', Icons.verified, colorPrimary),
                  const SizedBox(height: 24),
                  _buildWorkflowCard('Optimization', 'Level of Detail systems included with all 3D assets to ensure peak performance across platforms.', Icons.speed, colorTertiary),
                  const SizedBox(height: 24),
                  _buildWorkflowCard('Code Quality', 'Modular scripts following SOLID principles for easy integration and enterprise-level scalability.', Icons.terminal, colorSecondary),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: _buildWorkflowCard('Verification', 'Technical audit before listing. Guaranteed zero broken references and production-ready metadata.', Icons.verified, colorPrimary)),
                const SizedBox(width: 40),
                Expanded(child: _buildWorkflowCard('Optimization', 'Level of Detail systems included with all 3D assets to ensure peak performance across platforms.', Icons.speed, colorTertiary)),
                const SizedBox(width: 40),
                Expanded(child: _buildWorkflowCard('Code Quality', 'Modular scripts following SOLID principles for easy integration and enterprise-level scalability.', Icons.terminal, colorSecondary)),
              ],
            );
          })
        ],
      ),
    );
  }

  Widget _buildWorkflowArrowButton(IconData icon) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isHovered ? colorSurfaceContainer : Colors.transparent,
            border: Border.all(color: colorOutlineVariant.withOpacity(0.2)),
          ),
          child: Icon(icon, color: Colors.white),
        );
      },
    );
  }

  Widget _buildWorkflowCard(String title, String description, IconData icon, Color accentColor) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: colorSurfaceContainerLow.withOpacity(0.3),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: isHovered ? accentColor.withOpacity(0.5) : colorOutlineVariant.withOpacity(0.1),
            ),
            boxShadow: isHovered
                ? [BoxShadow(color: accentColor.withOpacity(0.1), blurRadius: 20)]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: accentColor),
              ),
              const SizedBox(height: 32),
              Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 16),
              Text(description, style: const TextStyle(fontSize: 16, color: colorOnSurfaceVariant, height: 1.5)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMultiEngineSplitSection(double width, bool isDesktop) {
    return Container(
      color: colorSurfaceContainerLowest,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Column(
        children: [
          LayoutBuilder(builder: (context, constraints) {
            if (!isDesktop) {
              return Column(
                children: [
                  _buildEngineCard('Unity Pro', 'Industry Standard Materials', ['URP/HDRP Support', 'Addressables'], 'https://images.unsplash.com/photo-1614850523459-c2f4c699c52e?auto=format&fit=crop&w=800&q=80', colorPrimary),
                  const SizedBox(height: 24),
                  _buildEngineCard('Unreal Engine 5', 'Nanite & Lumen Native', ['Lumen Ready', 'Chaos Physics'], 'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?auto=format&fit=crop&w=800&q=80', colorTertiary),
                ],
              );
            }
            return Row(
              children: [
                Expanded(child: _buildEngineCard('Unity Pro', 'Industry Standard Materials', ['URP/HDRP Support', 'Addressables'], 'https://images.unsplash.com/photo-1614850523459-c2f4c699c52e?auto=format&fit=crop&w=800&q=80', colorPrimary)),
                const SizedBox(width: 40),
                Expanded(child: _buildEngineCard('Unreal Engine 5', 'Nanite & Lumen Native', ['Lumen Ready', 'Chaos Physics'], 'https://images.unsplash.com/photo-1579546929518-9e396f3cc809?auto=format&fit=crop&w=800&q=80', colorTertiary)),
              ],
            );
          })
        ],
      ),
    );
  }

  Widget _buildEngineCard(String badge, String title, List<String> tags, String imageSrc, Color badgeColor) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: AspectRatio(
            aspectRatio: 16 / 10,
            child: Stack(
              children: [
                Positioned.fill(
                  child: AnimatedScale(
                    scale: isHovered ? 1.05 : 1.0,
                    duration: const Duration(milliseconds: 1000),
                    child: Container(
                      color: Colors.black,
                      child: Image.network(imageSrc, fit: BoxFit.cover, opacity: const AlwaysStoppedAnimation(0.6)),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, colorBackground],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 48,
                  left: 48,
                  right: 48,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(badge.toUpperCase(), style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: badgeColor, letterSpacing: 2.0)),
                      const SizedBox(height: 12),
                      Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 24),
                      Row(
                        children: tags.map((t) => Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(99),
                                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                                ),
                                child: Text(t, style: const TextStyle(fontSize: 12, color: Colors.white)),
                              ),
                            ),
                          ),
                        )).toList(),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLatestReleasesSection(double width, bool isDesktop, bool isTablet) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Latest Releases', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: const [
                    Text('Full Catalog', style: TextStyle(color: colorPrimary, fontWeight: FontWeight.bold)),
                    SizedBox(width: 8),
                    Icon(Icons.north_east, size: 18, color: colorPrimary),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 64),
          LayoutBuilder(builder: (context, constraints) {
            if (!isDesktop) {
              return Column(
                children: [
                  _buildLargeBentoCard(),
                  const SizedBox(height: 24),
                  _buildSmallGridRow(isTablet),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: _buildLargeBentoCard()),
                const SizedBox(width: 32),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(child: _buildSmallCard('Compute Shader v2', 'Unity / HLSL', 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&w=400&q=80')),
                          const SizedBox(width: 24),
                          Expanded(child: _buildSmallCard('Global VFX Bundle', 'Unreal / Niagara', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=400&q=80')),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(child: _buildSmallCard('Input System Pro', 'Cross-Engine', 'https://images.unsplash.com/photo-1547082299-de196ea013d6?auto=format&fit=crop&w=400&q=80')),
                          const SizedBox(width: 24),
                          Expanded(child: _buildSmallCard('Procedural Animation', 'C++ / C#', 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=400&q=80')),
                        ],
                      )
                    ],
                  ),
                )
              ],
            );
          })
        ],
      ),
    );
  }

  Widget _buildLargeBentoCard() {
    return Container(
      decoration: BoxDecoration(
        color: colorSurfaceContainer.withOpacity(0.2),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    'https://images.unsplash.com/photo-1509198397868-475647b2a1e5?auto=format&fit=crop&w=800&q=80',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 24,
                left: 24,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(color: colorPrimary, borderRadius: BorderRadius.circular(99)),
                  child: const Text('NEW ARRIVAL', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: colorOnPrimary, letterSpacing: 1.5)),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Neo-Tokyo Skybox', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 12),
                Text(
                  '8K resolution, dynamic weather support, pre-configured lighting profiles.',
                  style: TextStyle(color: colorOnSurfaceVariant.withOpacity(0.7)),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: GradientButton(
                        onPressed: () {},
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          alignment: Alignment.center,
                          child: const Text('Download Pack', style: TextStyle(color: colorOnPrimary, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: colorOutlineVariant.withOpacity(0.2)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.all(22),
                      ),
                      child: const Icon(Icons.visibility, color: Colors.white),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSmallGridRow(bool isTablet) {
    var cards = [
      _buildSmallCard('Compute Shader v2', 'Unity / HLSL', 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&w=400&q=80'),
      _buildSmallCard('Global VFX Bundle', 'Unreal / Niagara', 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=400&q=80'),
      _buildSmallCard('Input System Pro', 'Cross-Engine', 'https://images.unsplash.com/photo-1547082299-de196ea013d6?auto=format&fit=crop&w=400&q=80'),
      _buildSmallCard('Procedural Animation', 'C++ / C#', 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=400&q=80'),
    ];

    if (isTablet) {
      return Column(
        children: [
          Row(children: [Expanded(child: cards[0]), const SizedBox(width: 16), Expanded(child: cards[1])]),
          const SizedBox(height: 16),
          Row(children: [Expanded(child: cards[2]), const SizedBox(width: 16), Expanded(child: cards[3])]),
        ],
      );
    }
    return Column(children: cards.map((c) => Padding(padding: const EdgeInsets.only(bottom: 16), child: c)).toList());
  }

  Widget _buildSmallCard(String title, String engine, String imageSrc) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: colorSurfaceContainer.withOpacity(0.2),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 160,
                  width: double.infinity,
                  child: Image.network(
                    imageSrc,
                    fit: BoxFit.cover,
                    color: isHovered ? null : Colors.grey,
                    colorBlendMode: isHovered ? null : BlendMode.saturation,
                    opacity: isHovered ? const AlwaysStoppedAnimation(1.0) : const AlwaysStoppedAnimation(0.5),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              Text(engine.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: colorOutline, letterSpacing: 0.5)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSubscriptionCTASection(double width, bool isDesktop) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Container(
        padding: EdgeInsets.all(isDesktop ? 96 : 40),
        decoration: BoxDecoration(
          color: colorPrimary,
          borderRadius: BorderRadius.circular(48),
        ),
        child: LayoutBuilder(builder: (context, constraints) {
          Widget textCol = Column(
            crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              Text('Stay ahead of the pipeline.',
                  textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: colorOnPrimary, height: 1.1)),
              const SizedBox(height: 32),
              Text('Weekly technical deep-dives and new high-fidelity assets delivered to your inbox.',
                  textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  style: TextStyle(fontSize: 18, color: colorOnPrimary.withOpacity(0.7))),
            ],
          );

          Widget formCol = Column(
            crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              LayoutBuilder(builder: (context, box) {
                if (width < 640) {
                  return Column(
                    children: [
                      _buildEmailInputField(),
                      const SizedBox(height: 16),
                      _buildSubscribeButton(),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: _buildEmailInputField()),
                    const SizedBox(width: 16),
                    _buildSubscribeButton(),
                  ],
                );
              }),
              const SizedBox(height: 24),
              Text('Enterprise privacy standards. No spam.',
                  textAlign: isDesktop ? TextAlign.start : TextAlign.center,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: colorOnPrimary.withOpacity(0.5), letterSpacing: 0.5)),
            ],
          );

          if (!isDesktop) {
            return Column(
              children: [
                textCol,
                const SizedBox(height: 40),
                formCol,
              ],
            );
          }
          return Row(
            children: [
              Expanded(flex: 11, child: textCol),
              const Spacer(flex: 1),
              Expanded(flex: 9, child: formCol),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildEmailInputField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'work@email.com',
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 16),
          border: InputBorder.none,
        ),
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  Widget _buildSubscribeButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: const Text('Subscribe', style: TextStyle(color: colorPrimary, fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildMasterclassSection(double width, bool isDesktop) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Container(
        decoration: BoxDecoration(
          color: colorSurfaceContainer.withOpacity(0.2),
          borderRadius: BorderRadius.circular(48),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(48),
          child: LayoutBuilder(builder: (context, constraints) {
            Widget imgBlock = InteractiveHoverWidget(
              builder: (isHovered) {
                return AspectRatio(
                  aspectRatio: 1.0,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: Container(
                          color: Colors.black,
                          child: Image.network(
                            'https://images.unsplash.com/photo-1542751371-adc38448a05e?auto=format&fit=crop&w=600&q=80',
                            fit: BoxFit.cover,
                            color: isHovered ? null : Colors.grey,
                            colorBlendMode: isHovered ? null : BlendMode.saturation,
                          ),
                        ),
                      ),
                      AnimatedOpacity(
                        opacity: isHovered ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.play_arrow, color: colorPrimary, size: 48),
                        ),
                      )
                    ],
                  ),
                );
              },
            );

            Widget textBlock = Padding(
              padding: EdgeInsets.all(isDesktop ? 96 : 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('MASTERCLASS SERIES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: colorPrimary, letterSpacing: 3.0)),
                  const SizedBox(height: 24),
                  const Text('Mastering UE5 Lumen: Professional Lighting', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, height: 1.1)),
                  const SizedBox(height: 32),
                  Text(
                    "Senior Artist Alex Chen breaks down the lighting pipeline for our 'Cyber-City' asset. Learn to balance performance with cinematic quality.",
                    style: TextStyle(fontSize: 18, color: colorOnSurfaceVariant.withOpacity(0.7)),
                  ),
                  const SizedBox(height: 48),
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: colorPrimary.withOpacity(0.2), width: 2),
                          image: const DecorationImage(
                            image: NetworkImage('https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=256&q=80'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Alex Chen', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                          Text('LEAD ENVIRONMENT ARTIST', style: TextStyle(fontSize: 13, color: colorOutline, fontWeight: FontWeight.w500, letterSpacing: 1.0)),
                        ],
                      )
                    ],
                  )
                ],
              ),
            );

            if (!isDesktop) {
              return Column(children: [imgBlock, textBlock]);
            }
            return Row(
              children: [
                Expanded(child: imgBlock),
                Expanded(child: textBlock),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildFooterSection(double width, bool isDesktop) {
    return Container(
      color: colorSurfaceContainerLowest,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16, vertical: 80),
      child: Column(
        children: [
          LayoutBuilder(builder: (context, constraints) {
            if (width < 768) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildFooterGridBlocks(),
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildFooterGridBlocks().map((w) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: w))).toList(),
            );
          }),
          const SizedBox(height: 80),
          Container(height: 1, color: Colors.white.withOpacity(0.05)),
          const SizedBox(height: 32),
          const Text('© 2024 INFRARAY ASSET HUB. ALL RIGHTS RESERVED. PRECISION-ENGINEERED ASSETS.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: colorOutline, fontWeight: FontWeight.w500, letterSpacing: 1.0)),
        ],
      ),
    );
  }

  List<Widget> _buildFooterGridBlocks() {
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('InfraRay', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorPrimary)),
          const SizedBox(height: 32),
          Text(
            'Precision assets for next-gen worlds. Built for professionals, deployed with absolute confidence.',
            style: TextStyle(color: colorOnSurfaceVariant.withOpacity(0.6)),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              _buildFooterSocialIconButton(Icons.alternate_email),
              const SizedBox(width: 16),
              _buildFooterSocialIconButton(Icons.groups),
            ],
          )
        ],
      ),
      _buildFooterLinkColumn('Ecosystem', ['Sitemap', 'Telegram', 'Marketplace', 'Developers']),
      _buildFooterLinkColumn('Company', ['Privacy Policy', 'Terms of Use', 'Licensing', 'Contact Us']),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('UPDATES', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: colorPrimary, letterSpacing: 2.0)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: colorSurfaceContainer.withOpacity(0.5),
                    borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                    border: Border.all(color: colorOutlineVariant.withOpacity(0.2)),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(hintText: 'Email', border: InputBorder.none, isDense: true),
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(color: colorPrimary, borderRadius: BorderRadius.horizontal(right: Radius.circular(12))),
                child: const Icon(Icons.arrow_forward, color: colorOnPrimary),
              )
            ],
          ),
          const SizedBox(height: 32),
          const Text('PROFESSIONAL DIGITAL INFRASTRUCTURE.', style: TextStyle(fontSize: 10, color: colorOutline, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        ],
      ),
    ];
  }

  Widget _buildFooterSocialIconButton(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Icon(icon, color: colorOutline, size: 20),
    );
  }

  Widget _buildFooterLinkColumn(String heading, List<String> links) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: colorPrimary, letterSpacing: 2.0)),
          const SizedBox(height: 24),
          ...links.map((l) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(l, style: const TextStyle(color: colorOnSurfaceVariant, fontWeight: FontWeight.w500)),
          )).toList()
        ],
      ),
    );
  }
}

class TechGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = const Color(0xFF2D3343).withOpacity(0.2)
      ..strokeWidth = 1;

    double gridSpacing = 40.0;
    
    for (double i = 0; i < size.width; i += gridSpacing) {
      for (double j = 0; j < size.height; j += gridSpacing) {
        canvas.drawCircle(Offset(i, j), 1.0, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GradientButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final BorderRadius borderRadius;

  const GradientButton({Key? key, required this.child, required this.onPressed, required this.borderRadius}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InteractiveHoverWidget(
      builder: (isHovered) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: _buildGradient(isHovered),
            borderRadius: borderRadius,
            boxShadow: isHovered ? [BoxShadow(color: const Color(0xFF3B82F6).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 4))] : null,
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: borderRadius,
            child: child,
          ),
        );
      },
    );
  }

  LinearGradient _buildGradient(bool isHovered) {
    return LinearGradient(
      colors: isHovered 
        ? [const Color(0xFF4D8EFF).withOpacity(1.1), const Color(0xFF3B82F6).withOpacity(1.1)]
        : [const Color(0xFF4D8EFF), const Color(0xFF3B82F6)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }
}

class InteractiveHoverWidget extends StatefulWidget {
  final Widget Function(bool isHovered) builder;
  const InteractiveHoverWidget({Key? key, required this.builder}) : super(key: key);

  @override
  State<InteractiveHoverWidget> createState() => _InteractiveHoverWidgetState();
}

class _InteractiveHoverWidgetState extends State<InteractiveHoverWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: widget.builder(_isHovered),
    );
  }
}