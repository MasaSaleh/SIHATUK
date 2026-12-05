# SIHATUK — مرجع تصميم الموبايل (Figma)

المشروع هو تطبيق **SIHATUK (صحتك)** للموبايل، مبني بـ Flutter. مشروع كبير ومهم، فالدقة أهم من السرعة.

> **من Figma بناخد جزئية الموبايل بس.** شاشات الويب (Web) مش إلنا، ما بنفتحها ولا بناخد منها أي إشي.

التصميم المعتمد موجود بملف Figma هاد، وهو بيلغي أي رابط Figma قديم:

**https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=0-1**

## التعليمات

- اعتمد فقط على شاشات الموبايل (Patient Mobile و Guest Screens Mobile)، وتجاهل شاشات الويب (Web) كلها.
- التصميم على Figma بيتعدّل باستمرار. كل مرة بتشتغل على شاشة، افتح رابطها من Figma من جديد (get_design_context / get_screenshot) واعتمد على النسخة الحالية، حتى لو بنيتها قبل.
- ما تعتمد على شكل الشاشة من محادثة سابقة أو من كود قديم. Figma هو المرجع الأخير دايماً.
- أغلب الشاشات إلها نسختين بنفس الاسم: فاتحة (Light) وغامقة (Dark). افتح الاثنتين، وابني الشاشة مرة وحدة بتشتغل بالوضعين عن طريق الثيم.
- الألوان والخطوط والمسافات ما بتنكتب بالأرقام جوّا الشاشات. استعمل الثيم الموجود بالمشروع: `context.colors` و `AppSpacing` و `AppRadius` و `AppTypography` و `AppShadows` (بمجلد `lib/core/theme`). مرجعه ملف `design/SIHATUK_Mobile_Design_System_1.pdf`.
- إذا Figma فيه لون أو قياس مش موجود بالثيم، احكيلي قبل ما تضيفه.
- إذا لاقيت فرق بين الكود والتصميم الحالي على Figma، احكيلي شو الفرق وعدّل الكود ليطابق التصميم.
- إذا بعتلك رابط شاشة جديدة مش موجودة بالملف، اعتمدها كجزء من التصميم.
- إذا الشاشة المطلوبة مش موجودة بنسخة الموبايل، اسألني قبل ما تصمم إشي من عندك.

## طريقة الشغل

- **بعد كل صفحة نخلّصها:** ذكّرني أرفعها على GitHub.
- **الكود بدون كومنتات.**
- **الهيكلة:** على أسلوب ملف «مرجع دورة الفلتر الشامل».
- **مشروع Bookia Store معلومة للاطلاع بس، مش قالب ننسخ منه.** صحتك مختلف وأضخم بكتير: فيه أدوار مستخدمين، ومراكز طبية (`centerId`)، وحجوزات واستشارات وفواتير وغيرها. فالهيكلة لازم تتصمم لتتحمل هالحجم، وما ننقل كود أو حلول من Bookia كما هي.
- للمعلومة، هيكلة Bookia كانت:
  - `lib/core/api`: `api_endpoints.dart` و `dio_factory.dart` و `api_result.dart` (`Success` / `Failure`).
  - `lib/core/cubit` و `lib/core/error` (`ErrorHandler`) و `lib/core/helpers` (`CacheHelper`) و `lib/core/routing` (`AppRouter` و `AppRoutes`) و `lib/core/theme` و `lib/core/widgets`.
  - `lib/features/<feature>/`: ملف الشاشة، و `cubit/` (Cubit مع States من نوع sealed)، و `data/models/`، و `data/repo/`، و `widgets/`.
  - المكتبات: `dio` و `flutter_bloc` و `shared_preferences` و `pretty_dio_logger`.
- **المكتبات بصحتك:** ما تضيف أي مكتبة، حتى لو كانت مستعملة ببوكيا، إلا لما أطلبها. إذا شاشة بتحتاج مكتبة، اقترحها واستنى موافقتي.

## الـ API

- **Base URL:** https://sihatuk-api-tailscale.onrender.com/
- **Swagger:** https://sihatuk-api-tailscale.onrender.com/
- كل الـ endpoints والموديلات موجودة بملف «Sehatak API Reference» بالـ Context. **ارجع له قبل أي شاشة فيها داتا.**
- التوكن بيتبعت بهيدر `Authorization: Bearer <token>`، ومعه refresh token.
- معظم الروابط فيها `centerId`.
- **كل الروابط بتنحط بـ `ApiEndpoints` بس**، مش جوّا الشاشات ولا الـ repos.
- السيرفر على Render المجاني، وأول طلب ممكن ياخد دقيقة. فالـ timeout لازم يكون طويل (connect و receive حوالي 90 ثانية).

## الكود (GitHub)

- **تطبيق الموبايل (Flutter):** https://github.com/MasaSaleh/SIHATUK — الثيم بمجلد `lib/core/theme`، والخطوط بـ `assets/fonts`، وملفات التصميم بـ `design`. اسم الحزمة `sihatuk`.
- **الـ Backend (ASP.NET Core 8 + MySQL):** https://github.com/MasaSaleh/Sehatak.git — الـ Endpoints بمجلد `Sehatak.API/Controllers`. تسجيل الدخول بـ JWT، والشات بـ SignalR، ولغات عربي وإنجليزي.
- قبل ما تبني شاشة بتحتاج بيانات، شوف الـ Controller والـ DTO الخاص فيها بالـ Backend، واربطها بالـ Endpoint الموجود فعلاً. ما تخترع Endpoints أو حقول، وإذا الشاشة بتحتاج إشي مش موجود احكيلي.
- الكود كمان بيتعدّل، فاعتمد دايماً على آخر نسخة من الفرع الأساسي.

# شاشات الموبايل

## 1. Patient (Mobile)
رابط القسم كامل: https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=318-4598

- [Create Account — Step 1: Personal Information (Refined)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=322-41669)
- **Create Account — Step 2: Contact & Password**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=322-41783) · [Dark](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=425-120)
- **Create Account — Step 3: Verification**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=326-42393) · [Dark](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=425-240)
- **Registered Patient Home**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=388-2) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=388-211)
- **Patient Login**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=420-10461) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=422-10601)
- [Create Account — Step 1: Personal Information](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=425-2)
- **Find a Doctor**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=430-2) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=428-11486)
- **Doctor Profile**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=434-11960) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=434-12093)
- **Book Appointment — Step 1**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=441-13216) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=441-13501)
- **Online Consultation — Select Doctor**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=512-10417) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=512-10178)
- **Book Appointment — Step 2 — Calendar Open**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=454-16392) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=454-17301)
- **Book Appointment — Step 2**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=454-16728) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=454-17015)
- **Book Appointment — Step 3**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=457-18774) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=457-18988)
- **Appointment Booking Success**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=463-19582) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=463-19707)
- **Book Appointment — Step 2 - No Available Slots**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=465-19969) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=465-20193)
- **Appointment Details**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=471-21057) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=471-21178)
- **Appointment Details — Cancel Modal**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=476-571) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=476-743)
- **Reschedule Appointment**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=478-1175) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=478-1346)
- **Waitlist Joined**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=479-1889) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=479-2033)
- **My Visits — Upcoming**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=488-3047) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=488-3264)
- **My Visits — Completed**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=493-3971) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=493-4129)
- **Online Consultations — Populated**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=507-7474) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=507-7621)
- **My Visits — Cancelled**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=504-6028) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=504-6175)
- **My Visits — Empty**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=505-6725) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=505-6843)
- **Online Consultations — Empty**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=508-8333) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=508-8223)
- **Online Consultations — Filtered Empty**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=510-8757) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=510-8864)
- **My Waitlist — Empty State**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=557-20076) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=557-19968)
- **Online Consultation — Review Request**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=515-12335) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=515-12447)
- **Online Consultation — Request Submitted**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=517-13202) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=517-13306)
- **Consultation Details — Awaiting Review**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=525-13611) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=525-13748)
- **Consultation Details — Completed**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=549-17587) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=549-17743)
- **Consultation Details — Approved (Payment Required)**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=533-14599) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=533-14791)
- **Consultation Details — APPROVED (PAYMENT RECORDED)**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=542-15616) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=542-15817) · [نسخة 3](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=548-16990)
- **Consultation Details — Cancelled**: [Dark](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=551-18013) · [Light](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=551-18166)
- **Record Consultation Payment**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=553-18786) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=553-18916)
- **Cancel Consultation — Confirmation Modal**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=553-19107) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=553-19257)
- **My Waitlist — With Requests**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=564-20239) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=564-20383)
- **Patient Profile**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-20798) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-20965)
- **Edit Profile**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=573-289) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=573-390)
- **Profile Setting**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=575-645) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=575-752)
- **Security Overview**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=582-1341) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=582-1432)
- **Change Email**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=596-2178) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=596-2259)

**مكونات مشتركة** (هيدر، شريط التنقل السفلي، خطوات الحجز):

- [Main Navigation](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=416-9752) — 388×56
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=416-9722) — 358×56
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=416-10149) — 366×56
- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=422-10734) — 390×65
- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=422-10750) — 390×64
- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=428-11697) — 390×65
- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=428-11714) — 390×65
- [Shared Non-Sticky Header (height 64px, px-4)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=428-11731) — 390×64
- [Shared non-sticky Header (height 64px, horizontal padding 16px)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=428-11750) — 390×64
- [Appointment steps — Dark](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=545-16323) — 358×28
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=443-14681) — 390×78
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=443-14891) — 390×74
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=512-9567) — 390×64
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=512-9605) — 390×64
- [Section - BookingStepper](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=465-20482) — 358×108
- [Nav - APPROVED SPLIT FLOATING DOCK (REGISTERED PATIENT MOBILE - NO LABELS)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=475-373) — 390×76
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=482-2615) — 390×74
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=482-2645) — 390×78
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=494-4491) — 390×78
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=497-5523) — 390×74
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=545-16223) — 358×28
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=519-13480) — 390×74
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=519-13509) — 390×78
- [Nav](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-21393) — 390×74
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-21422) — 390×78
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-21610) — 388×64
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=567-21625) — 388×64
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=573-529) — 390×64
- [Container](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=573-567) — 390×64

## Guest Screens (Mobile)
رابط القسم كامل: https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=351-227

- **Guest Home**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=394-517) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=394-625)
- **Medical Center Details Overview**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=395-945) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=395-1197)
- **Departments**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=396-2311) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=396-1916)
- **Doctors**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=397-2813) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=397-3039)
- **Booking Authentication Modal**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=403-3586) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=403-3439)
- **Doctor Profile**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=403-3617) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=403-3735)
- **Guest Feedback — Form Open**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=409-6457) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=411-7575)
- **Guest Feedback — Success**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=411-7841) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=409-6773)
- **Privacy Policy**: [نسخة 1](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=413-7954) · [نسخة 2](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=406-5621)

**مكونات مشتركة** (هيدر، شريط التنقل السفلي، خطوات الحجز):

- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=395-1486) — 390×65
- [Shared Non-Sticky Header (height 64px, px-4)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=396-2772) — 390×64
- [Header](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=395-1435) — 390×64
- [Shared non-sticky Header (height 64px, horizontal padding 16px)](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=396-2792) — 390×64
- [Dark Footer](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=413-9181) — 358×163
- [Light Footer](https://www.figma.com/design/lYzN6j8KNBED9bvDs7KTwt/SIHATUK--Copy-?node-id=413-9218) — 358×195
