import 'package:flutter/material.dart';
import '../core/app_settings.dart';
import '../models/onboarding_item.dart';
import '../widgets/app_logo.dart';
import '../widgets/primary_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const items = [
    OnboardingItem(
      image: 'assets/images/onboarding_inspire.png',
      titleEn: 'Find Events That Inspire You',
      titleAr: 'اكتشف أحداث تلهمك',
      bodyEn:
      "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
      bodyAr:
      'ادخل عالم من الأحداث المناسبة لاهتماماتك، سواء بتحب الموسيقى أو ورش الفن أو التعارف المهني أو تجربة حاجات جديدة. ترشيحاتنا هتساعدك تستكشف وتستفيد من كل فرصة حواليك.',
    ),
    OnboardingItem(
      image: 'assets/images/onboarding_planning.png',
      titleEn: 'Effortless Event Planning',
      titleAr: 'تخطيط أحداث بسهولة',
      bodyEn:
      "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
      bodyAr:
      'سيب تعب التنظيم على أدواتنا المتكاملة، من الدعوات وتأكيد الحضور للتذكيرات وتنسيق التفاصيل. خطط بسهولة وركز على الأهم، وهو تجربة ماتتنسيش ليك ولضيوفك.',
    ),
    OnboardingItem(
      image: 'assets/images/onboarding_connect.png',
      titleEn: 'Connect with Friends & Share Moments',
      titleAr: 'تواصل مع صحابك وشارك اللحظات',
      bodyEn:
      'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
      bodyAr:
      'خلي كل حدث مميز بمشاركته مع غيرك. اعزم صحابك، وخلي الكل متابع، واحتفلوا باللحظات سوا. صوّر وشارك الحماس عشان تفتكر أحلى الذكريات.',
    ),
  ];

  final controller = PageController();
  int index = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goTo(int page) {
    controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void finish() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final t = AppSettings.text;
    final isLast = index == items.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                height: 48,
                child: Row(
                  children: [
                    SizedBox(
                      width: 72,
                      child: index == 0
                          ? null
                          : Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: IconButton(
                          onPressed: () => goTo(index - 1),
                          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                          color: colors.primary,
                          style: IconButton.styleFrom(
                            backgroundColor: colors.surface,
                          ),
                        ),
                      ),
                    ),
                    const Expanded(child: Center(child: AppLogo())),
                    SizedBox(
                      width: 72,
                      child: isLast
                          ? null
                          : TextButton(
                        onPressed: finish,
                        style: TextButton.styleFrom(
                          backgroundColor: colors.surface,
                        ),
                        child: Text(t('Skip', 'تخطي')),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: items.length,
                  onPageChanged: (value) => setState(() => index = value),
                  itemBuilder: (context, i) {
                    final item = items[i];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Center(child: Image.asset(item.image)),
                        ),
                        Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              items.length,
                                  (dot) => Container(
                                width: dot == i ? 20 : 8,
                                height: 8,
                                margin: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: dot == i ? colors.primary : Colors.grey,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          t(item.titleEn, item.titleAr),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          flex: 2,
                          child: SingleChildScrollView(
                            child: Text(
                              t(item.bodyEn, item.bodyAr),
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: isLast ? t('Get started', 'ابدأ') : t('Next', 'التالي'),
                onPressed: isLast ? finish : () => goTo(index + 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}