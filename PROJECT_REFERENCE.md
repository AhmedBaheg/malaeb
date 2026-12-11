# Flutter Project Reference

> **Version:** 1.2  
> **Last updated:** 2026-12-08

> **الغرض:** هذا الملف هو المرجع الإلزامي لأي AI Agent أو Developer يعمل على إنشاء مشروع Flutter جديد أو تنفيذ Feature داخله. ضعه في جذر المشروع باسم `PROJECT_REFERENCE.md`، ويجب قراءته والالتزام به قبل كتابة أو تعديل أي كود.
>
> **نطاق الاستخدام:** المشاريع الجديدة فقط. لا يتضمن هذا المرجع خطة لترحيل أو إعادة هيكلة مشاريع قديمة.
> **تحديث 1.2:** تم توضيح أن المرجع الخارجي يقتصر على Feature واحدة (`auth`) وليس المستودع بالكامل، وأن كل ملف View يحتوي على Screen Widget واحدة فقط، وأي Widget فرعية تُفصل في ملف مستقل عند الحاجة.

---

## 1. القواعد الأساسية غير القابلة للتجاوز

1. التزم بالـ Architecture والـ folder structure المحددين في هذا الملف.
2. **ممنوع اختراع أي Design من عندك** إذا كان للمشروع Figma، Design System، Assets، Theme أو ملفات Reference موجودة. افحصها واستخدمها أولاً.
3. ممنوع كتابة UI text أو colors أو text styles أو asset paths بشكل مباشر داخل ملفات الشاشات والـ Widgets. استخدم الملفات المركزية المخصصة لها.
4. لا تنشئ لوناً أو Style أو Widget أو Asset مكرراً إذا كان له مرجع موجود بالفعل.
5. لا تغيّر Dependency أو State Management أو طريقة Localization المعتمدة في المشروع من تلقاء نفسك.
6. لا تكتب كل شيء في ملف واحد، ولا تنشئ ملفات أو طبقات شكلية لا تؤدي مسؤولية واضحة.
7. نفّذ المطلوب فقط، ولا تغيّر Features أو Business Logic أو UI غير مرتبط بالمهمة.
8. إذا كان هناك قرار أساسي غير محدد ولا يمكن تنفيذه بأمان من دون اختياره، اسأل عنه قبل التنفيذ. لا تستبدل السؤال بافتراض غير موثق.
9. بعد التنفيذ، شغّل أدوات الفحص والاختبارات المناسبة للمشروع، وأصلح الأخطاء الناتجة عن التعديلات قبل تسليم العمل.

---

## 2. Architecture & Main Structure

استخدم **Clean Architecture**، ويكون مجلد `lib` مقسماً إلى `core` و`features`:

```text
lib/
├── core/
│   ├── assets/
│   │   └── app_assets.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   └── app_theme.dart
│   ├── localization/
│   │   ├── l10n/
│   │   │   ├── app_ar.arb
│   │   │   └── app_en.arb
│   │   └── ... generated/config files
│   ├── responsive/
│   │   └── screen_util_config.dart
│   ├── constants/
│   ├── routing/
│   ├── network/
│   ├── errors/
│   ├── utils/
│   └── widgets/
│
└── features/
    ├── feature_name/
    │   ├── data/
    │   │   ├── data_sources/
    │   │   │   ├── local/
    │   │   │   └── remote/
    │   │   ├── models/
    │   │   └── repositories/
    │   ├── domain/
    │   │   ├── entities/
    │   │   ├── repositories/
    │   │   └── use_cases/
    │   └── presentation/
    │       ├── manager/
    │       ├── views/
    │       └── widgets/
    │
    └── another_feature/
```

### مسؤوليات الطبقات

#### `core/`
يحتوي على الأدوات والمكونات العامة التي يمكن استخدامها عبر أكثر من Feature، مثل Theme، الألوان، النصوص، Localization، Assets، Responsive setup، Routing، Network configuration، Errors، Utils وShared Widgets.

#### `features/`
كل Feature مستقلة قدر الإمكان، وبداخلها الطبقات الثلاث التالية:

**A. `data/`**
- `data_sources/`: يجب تقسيم مصادر البيانات داخل كل Feature إلى مجلدين واضحين: `local/` و`remote/`.
  - `local/`: البيانات والتخزين المحلي، ويشمل Mock Data عند اعتماد استخدامها.
  - `remote/`: مصادر البيانات الخارجية مثل REST APIs أو Firebase.
  - لا تضع استدعاءات API أو قراءة البيانات مباشرة داخل الـ Views أو Widgets.
- `models/`: DTOs وModels الخاصة بتحويل البيانات من وإلى مصدرها، مع مسؤولية واضحة للـ serialization/deserialization.
- `repositories/`: تنفيذ الـ Repository interfaces الموجودة في Domain، وربط مصادر البيانات بالـ Domain.

**B. `domain/`**
- `entities/`: كيانات المشروع الأساسية، مستقلة عن تفاصيل Flutter أو API.
- `repositories/`: تعريفات أو Contracts الـ Repositories التي تحتاجها Use Cases.
- `use_cases/`: كل Use Case تمثل عملية أو مسؤولية واضحة في الـ Business Logic.
- يجب أن تظل Domain مستقلة عن تفاصيل Data وPresentation وعن مكتبات Flutter قدر الإمكان.

**C. `presentation/`**
- `manager/`: ملفات إدارة الحالة والمنطق المرتبط بحالة الواجهة، وفق State Management المختار للمشروع.
- `views/`: الصفحات والشاشات الرئيسية.
- `widgets/`: مكونات خاصة بهذه الـ Feature وغير مناسبة لإعادة الاستخدام على مستوى التطبيق كله.
- الـ Views تعرض الحالة وتستقبل تفاعلات المستخدم، ولا تحتوي على API calls أو Business Logic ثقيل.

### قواعد الاعتماد بين الطبقات

- Presentation تتعامل مع Domain من خلال Use Cases.
- Data تنفذ Repository Contracts المعرفة في Domain.
- لا تجعل Domain تعتمد على Flutter UI أو Dio أو Firebase أو أي تفاصيل تنفيذية في Data.
- لا تتجاوز الطبقات لمجرد اختصار الكود.
- لا تضع مكوناً خاصاً بـ Feature داخل `core` لمجرد أنه قابل لإعادة الاستخدام داخل نفس الـ Feature.

---

## 3. State Management — يختلف من مشروع لآخر

نوع State Management **ليس ثابتاً في هذا المرجع**. يمكن أن يختلف بين المشاريع، لكن يجب اختيار نظام واحد واضح للمشروع والالتزام به بشكل متسق.

قبل التنفيذ:
1. افحص `pubspec.yaml` وأي ملفات إعداد أو كود موجودة لتحديد النظام المعتمد.
2. في المشروع الجديد الخالي من أي اختيار سابق، لا تفترض Cubit أو Bloc أو Provider أو Riverpod أو غيره. اسأل المستخدم عن الاختيار، أو اعرض الخيارات المناسبة وانتظر اعتماده.
3. بعد اعتماد الاختيار، سجّل اسم النظام في إعدادات المشروع أو في قسم Project Decisions بهذا الملف.
4. ضع ملفات إدارة الحالة داخل `presentation/manager/`، ونظّمها داخلياً وفق النظام المختار.
5. لا تخلط أكثر من State Management system داخل المشروع إلا بطلب صريح وسبب معماري واضح.
6. لا تنقل Business Logic إلى الـ Widgets لمجرد أن نظام الحالة المختار يسمح بذلك.

---

## 4. Screen & Widget Composition Rules

- كل ملف داخل `presentation/views/` يجب أن يحتوي على **Root Screen Widget واحدة فقط** تمثل الشاشة، مثل `LoginView`.
- ممنوع وضع أكثر من Class ترث من `Widget` داخل ملف الشاشة نفسه. لا تكتب Widgets فرعية أو Sections كـ Classes إضافية في نفس ملف الـ View.
- إذا احتاجت الشاشة إلى تقسيم UI لأجزاء مستقلة، أنشئ لكل جزء يستحق الفصل Widget في **ملف Dart مستقل** داخل `features/<feature_name>/presentation/widgets/`، ثم استورده واستخدمه داخل الشاشة.
- الـ Widgets المستخرجة يمكن أن تكون خاصة بشاشة واحدة فقط؛ لا يشترط أن تكون مستخدمة في أكثر من شاشة حتى توضع في ملف مستقل. انقلها إلى `core/widgets/` فقط عندما تكون عامة ومناسبة لإعادة الاستخدام عبر أكثر من Feature.
- لا تضع عدة Widgets Classes في ملف الشاشة بحجة أن كل واحدة أقل من 100 سطر. الحد الأقصى لعدد Widget Classes في ملف الشاشة هو واحدة فقط: الـ Root Screen Widget.
- لا تقسّم الواجهة بشكل مبالغ فيه: لا تنشئ Widget مستقلة لكل `Row` أو `Container` أو `Padding` أو عنصر صغير لا يضيف فصله وضوحاً أو استقلالية حقيقية.
- افصل الجزء إلى Widget مستقلة عندما يكون Section واضحاً، أو له مسؤولية/سلوك/حالة مستقلة، أو يحتوي على UI متكرر، أو يجعل ملف الشاشة طويلاً وصعب القراءة. اجعل التقسيم عملياً ومتناسباً مع تعقيد الشاشة.
- استخدم Widgets Flutter القياسية مباشرة داخل الشاشة عندما تكون كافية، واستخدم Private builder methods عند الحاجة لتنظيم تركيب الشاشة فقط؛ لكن لا تستخدمها لتعريف Widgets Classes إضافية داخل ملف الشاشة.
- يجب أن يكون كل Widget مخصص في ملفه المستقل **100 سطر أو أقل قدر الإمكان**. لا تتجاوز الحد إلا لضرورة حقيقية، ولا تجعل الحد سبباً لتفتيت UI إلى عشرات Widgets صغيرة.
- دور ملف الشاشة الأساسي هو تركيب الأقسام المستقلة وربطها بحالة الشاشة، وليس احتواء كل تفاصيل التصميم في Class واحدة.
- افصل UI عن Business Logic، ولا تضع منطق البيانات أو API calls داخل الشاشة أو Widgets.

**مثال Structure:**

```text
features/auth/presentation/
├── views/
│   └── login_view.dart              # يحتوي LoginView فقط
└── widgets/
    ├── login_header_widget.dart     # Widget مستقلة في ملفها
    ├── login_form_widget.dart       # Widget مستقلة في ملفها
    └── social_login_widget.dart     # Widget مستقلة في ملفها
```

هذا مثال توضيحي فقط؛ أنشئ Widgets المنفصلة عندما تحتاج الشاشة إليها فعلاً، ولا تنشئ كل هذه الملفات بشكل تلقائي لكل شاشة.

---

## 5. Centralized Styles & Typography

أنشئ ملفاً مركزياً داخل مجلد Theme:

```text
lib/core/theme/app_text_styles.dart
```

القواعد:
- كل TextStyles المستخدمة في التطبيق تُعرّف في `core/theme/app_text_styles.dart`، وتُستخدم عن طريقه.
- لا تكتب `TextStyle(...)` أو `GoogleFonts...` أو قيم font size/weight/color بشكل متكرر داخل Views وWidgets.
- استخدم الخطوط الموجودة في Design System أو Figma أو ملفات المشروع. لا تخترع Font Family من عندك.
- إذا لم توجد خطوط محددة، اسأل المستخدم أو اقترح خيارات واضحة قبل اعتمادها.
- راعِ اللغة العربية والإنجليزية، واتجاه النص، وقابلية القراءة، واختلاف طول النصوص.
- استخدم ScreenUtil في أحجام الخطوط بالطريقة المعتمدة في المشروع، ولا تكرر قيماً عشوائية.
- يمكن أن يحتوي ملف Styles على مجموعات منظمة حسب الاستخدام، مثل Display، Headline، Title، Body، Label، Button، مع أسماء مفهومة وثابتة.
- إذا احتاج المشروع Style جديداً، أضفه إلى الملف المركزي ثم استخدمه؛ لا تنشئ نسخة محلية منه داخل Widget.
- يجب أن تعتمد ألوان النصوص على AppColors أو Theme Tokens، وليس على ألوان مباشرة.

**مثال مرجعي:** ملف `app_text_styles.dart` المرفق يوضح فكرة تجميع TextStyles مركزياً، لكنه ليس قالباً يجب نسخ أسماء Styles أو قيمه حرفياً. أنشئ الـ Styles التي يحتاجها المشروع الفعلي فقط.

---

## 6. Centralized Colors & Theme

اجمع ملفات الألوان والـ TextStyles والـ Theme داخل مجلد واحد:

```text
lib/core/theme/
├── app_colors.dart
├── app_text_styles.dart
└── app_theme.dart
```

القواعد:
- كل ألوان التطبيق تُعرّف مركزياً في `core/theme/app_colors.dart` أو Theme ColorScheme/Theme Extensions المعتمدة.
- ممنوع استخدام `Color(0x...)` أو `Colors.*` مباشرة داخل Views وWidgets؛ أضف اللون أولاً إلى المرجع المركزي إذا كان مطلوباً.
- استخدم أسماء Semantic توضح وظيفة اللون، مثل `textPrimary` و`surface` و`border` و`primary` و`success`، بدلاً من أسماء تربط اللون بمكان واحد إذا كان استخدامه عاماً.
- عند وجود Light/Dark Mode، عرّف القيم المناسبة لكل وضع واربطها بـ ThemeData/ColorScheme.
- لا تفترض أن كل مشروع يحتاج Dark Mode؛ اتبع متطلبات المشروع وتصميمه.
- اجعل حالات Success وWarning وError وInfo واضحة ومركزية عند الحاجة.
- لا تنشئ درجات أو ألواناً جديدة لمجرد تحسين الشكل دون مرجع تصميمي أو موافقة.
- راجع صحة قيم الألوان وHex، ولا تنسخ أخطاء من ملفات أمثلة.

**مثال مرجعي:** ملف `app_colors.dart` المرفق يوضح فكرة فصل ألوان Light وDark والألوان الدلالية، وليس Palette ثابتة لكل المشاريع.

---

## 7. Localization — Arabic & English

استخدم نظام Flutter Localization الرسمي المعتمد على ARB و`gen-l10n`، ما لم يحدد المستخدم نظاماً آخر صراحةً.

التنظيم المقترح:

```text
lib/core/localization/
├── l10n/
│   ├── app_ar.arb
│   └── app_en.arb
└── ... localization configuration / generated output
```

القواعد:
- اجعل العربية والإنجليزية مدعومتين من البداية ما لم يحدد نطاق المشروع لغات مختلفة.
- كل النصوص الثابتة الظاهرة للمستخدم يجب أن تكون في ملفات ARB، وليس داخل Widgets أو Views.
- استخدم مفاتيح واضحة وثابتة، وتجنب تكرار نفس المعنى بمفاتيح مختلفة دون داعٍ.
- استخدم Placeholders وPluralization بالطريقة الرسمية عند وجود قيم متغيرة أو صيغ جمع.
- لا تضع بيانات API أو المحتوى الديناميكي القادم من المستخدم داخل ARB؛ الترجمة مخصصة لنصوص واجهة التطبيق الثابتة.
- اضبط `supportedLocales` و`localizationsDelegates` و`l10n.yaml` والإعدادات اللازمة بشكل صحيح.
- استخدم `AppLocalizations` أو الـ API المولّد في المشروع للوصول للنصوص.
- راعِ RTL للعربية وLTR للإنجليزية، ولا تفترض اتجاهًا ثابتاً لكل العناصر.
- استخدم Directionality وخصائص Flutter المتكيفة مع الاتجاه، وتجنب تثبيت اليمين واليسار دون داعٍ.
- لا تعدّل ملفات Localization المولدة يدوياً؛ عدّل ملفات ARB ثم أعد التوليد.
- لا تنسخ نصوص أو مفاتيح أمثلة ShopLite إلى مشروع مختلف. أنشئ المفاتيح التي تناسب محتوى المشروع الجديد.

**أمثلة مرجعية:** ملفات `app_ar.arb` و`app_en.arb` المرفقة توضح شكل ملفات اللغات واستخدام المفاتيح والـ Placeholders.

---

## 8. Responsive UI & ScreenUtil

استخدم `flutter_screenutil` لتهيئة القياسات المتجاوبة، مع التأكد أن الواجهة مناسبة لمقاسات شاشات الموبايل المختلفة.

القواعد:
- نفّذ تهيئة ScreenUtil مرة واحدة في نقطة الدخول المناسبة للتطبيق، وفق إصدار المكتبة وإعدادات المشروع.
- استخرج `designSize` من مقاس الـ Frame الأساسي في Figma أو من Design Reference المعتمد.
- إذا لم يوجد Design Reference يحدد المقاس الأساسي، لا تدّعِ أن مقاساً معيناً هو المعتمد؛ وضّح الافتراض المقترح واحصل على موافقة المستخدم.
- استخدم وحدات ScreenUtil المناسبة مثل `.w` و`.h` و`.r` و`.sp` عند الحاجة، وباتساق مع إعداد المشروع.
- ScreenUtil وحده لا يضمن Responsive UI. استخدم أيضاً `LayoutBuilder` و`MediaQuery` و`Expanded` و`Flexible` والقيود المناسبة حسب الحالة.
- تجنب الاعتماد على Heights ثابتة كبيرة قد تسبب Overflow على الشاشات القصيرة.
- استخدم Scroll Views للقوائم والمحتوى الذي قد يزيد عن مساحة الشاشة.
- استخدم `SafeArea` وراعِ Status Bar وBottom Insets وKeyboard Insets.
- راعِ اختلاف نسب الشاشات، الشاشات الصغيرة والكبيرة، اتجاه الجهاز عند دعمه، وطول النصوص المترجمة.
- لا تفترض أن كل الأجهزة لها نفس العرض أو الارتفاع أو كثافة البكسلات.
- اختبر الشاشات الأساسية على مقاسات صغيرة ومتوسطة وكبيرة، وتأكد من عدم وجود Overflow أو قص للنصوص أو تداخل للعناصر.
- لا تستخدم قيماً متفرقة للـ Padding وSpacing وRadius بلا نظام؛ عرّف Design Tokens مركزية لها عند تكرارها.

---

## 9. Centralized Assets Registry

أنشئ ملفاً مركزياً مثل:

```text
lib/core/assets/app_assets.dart
```

القواعد:
- كل مسارات الصور والأيقونات والرسوم المتحركة والخطوط والملفات المحلية تُعرّف في Asset Registry مركزي.
- ممنوع كتابة مسارات مثل `assets/images/...` أو `assets/icons/...` مباشرة داخل Views وWidgets.
- استخدم أسماء Constants واضحة تعبّر عن وظيفة الـ Asset، وليس عن مكان ظهوره فقط إن كان سيُستخدم في أكثر من مكان.
- سجّل الـ Assets في `pubspec.yaml` حسب بنية المشروع.
- افحص وجود الملف فعلياً قبل استخدام مساره.
- إذا كان Asset غير موجود، لا تخترع Path ولا تستخدم صورة بديلة بشكل صامت؛ وضّح الناقص واطلب توفيره أو موافقة المستخدم على بديل.
- لا تكرر تعريف نفس المسار بأكثر من اسم دون سبب واضح.
- إذا كان للمشروع SVG أو PNG أو Lottie أو Fonts، حافظ على طريقة استخدام متوافقة مع نوع الملف والمكتبات الموجودة.

**مثال مرجعي:** ملف `assets.dart` المرفق يوضح فكرة تجميع المسارات في Class واحدة. يمكن استخدام اسم `AppAssets` لتوضيح المسؤولية، مع الالتزام بتسمية المشروع إن كان لديه Naming Convention محدد.

---

## 10. Shared Widgets داخل Core

- أي Widget عامة ومتكررة ومناسبة لأكثر من Feature توضع في `lib/core/widgets/`.
- أمثلة محتملة: Primary Button، Custom TextField، Loading Indicator، Empty State، Error State، Confirm Dialog، App Loader، وغيرها حسب احتياج المشروع.
- قبل إنشاء Widget جديدة، ابحث أولاً عن Widget موجودة تؤدي نفس الوظيفة.
- اجعل Shared Widget قابلة لإعادة الاستخدام عن طريق Parameters واضحة، من غير ربطها ببيانات أو Business Logic خاصة بـ Feature بعينها.
- الـ Widget المستخدمة داخل Feature واحدة فقط تظل في `features/<feature_name>/presentation/widgets/`.
- لا تنقل Widget إلى Core إلا إذا كانت عامة فعلاً أو يوجد استخدام مشترك واضح لها.
- عند تكرار نفس UI pattern في أكثر من Feature، قيّم إمكانية تحويله إلى Shared Widget مع الحفاظ على مرونة التصميم.

---

## 11. Mock Data Policy — Ask Before Creating

قبل تنفيذ أي شاشة أو Feature تعتمد على بيانات، يجب أن تسأل المستخدم صراحةً: **هل تريد Mock Data لهذه الشاشة أم لا؟** لا تفترض الموافقة لمجرد أن الـ API غير جاهز أو أن التصميم يحتوي على بيانات تجريبية.

### إذا كانت الإجابة No
- لا تنشئ Mock Data أو Dummy Lists أو Fake Responses من تلقاء نفسك.
- نفّذ الشاشة وفق البيانات والـ API/Contracts المتاحة، أو وضّح ما ينقصك إذا كانت الشاشة لا يمكن تنفيذها دون بيانات.

### إذا كانت الإجابة Yes
- يجب أن تحتوي أسماء الملفات والـ Classes الخاصة بتنفيذ Mock Data على كلمة `mock` بوضوح، حتى يستطيع المستخدم تمييزها من التنفيذ الحقيقي.
- مثال تسمية: `mock_products_local_data_source.dart` و`MockProductsLocalDataSource`.
- ضع Mock Data داخل `features/<feature_name>/data/data_sources/local/`، وليس داخل Views أو Widgets أو Domain Entities.
- استخدم الـ Models وRepository Contracts الموجودة في الـ Feature؛ يجب أن تمر البيانات عبر Data Source ثم Repository ثم Use Case ثم Presentation وفق الـ Architecture.
- لا تضع قوائم Mock كبيرة أو Maps/JSON ضخمة داخل `build()` أو داخل الشاشة.
- اجعل البيانات التجريبية بسيطة، قليلة، واضحة، وسهلة التعديل، وبنفس أسلوب التنظيم المختصر المعتمد في مرجع GitHub المحدد في القسم 13.
- لا تنشئ Fake API Server أو Generators أو Packages إضافية أو طبقات معقدة لمجرد عرض بيانات تجريبية. استخدم أبسط Local Data Source يحقق المطلوب.
- لا تضف Artificial Delay أو Random Data أو عمليات CRUD وهمية إلا إذا طلب المستخدم ذلك أو كانت ضرورية لمحاكاة سلوك محدد وتمت الموافقة عليها.
- بيانات Mock مثل اسم منتج أو وصفه تعتبر Sample Data ويمكن أن تكون داخل ملف Mock المسمّى بوضوح؛ أما نصوص الواجهة الثابتة مثل الأزرار والعناوين ورسائل الخطأ فتظل في Localization.
- لا تخلط Mock Data مع Remote Data Source الحقيقي، ولا تجعل التطبيق ينتقل بينهما بصمت. وضّح للمستخدم أي مصدر بيانات يتم استخدامه.
- عند وجود Local وRemote Data Sources معاً، اجعل Repository يقرر طريقة الوصول وفق متطلبات المشروع والقرار المعتمد، دون تكرار منطق الاختيار داخل الشاشة.

### مثال Structure مختصر

```text
features/products/data/
├── data_sources/
│   ├── local/
│   │   └── mock_products_local_data_source.dart
│   └── remote/
│       └── products_remote_data_source.dart
├── models/
│   └── product_model.dart
└── repositories/
    └── products_repository_impl.dart
```

لا تنشئ المجلد أو الملف الذي لا يحتاجه نطاق المهمة؛ المثال يوضح مكان الفصل فقط.

---

## 12. Routing — GoRouter Only

استخدم `go_router` كحل الملاحة المعتمد في المشروع. لا تستخدم `MaterialPageRoute` أو `Navigator.pushNamed` أو Route Generator قائم على `switch (settings.name)` لإنشاء نظام ملاحة بديل.

### التنظيم المقترح

```text
lib/core/routing/
├── app_router.dart
└── routes.dart
```

### القواعد
- أنشئ إعداد `GoRouter` مركزياً في `core/routing/app_router.dart`.
- اجمع أسماء ومسارات الصفحات في `core/routing/routes.dart`، ولا تكرر Route Paths كنصوص مباشرة داخل Views أو Widgets.
- عرّف الصفحات باستخدام `GoRoute`، واستخدم `ShellRoute` فقط عند وجود Shell مشتركة فعلية مثل Bottom Navigation أو Layout ثابت.
- اربط التطبيق باستخدام `MaterialApp.router` و`routerConfig`، وليس `MaterialApp` مع `onGenerateRoute`.
- استخدم `context.go()` و`context.push()` و`context.pop()` حسب سلوك التنقل المطلوب. لا تخلط GoRouter مع Navigator التقليدي إلا لسبب Flutter محدد ومبرر.
- استخدم `pathParameters` و`queryParameters` و`state.extra` لتمرير البيانات حسب طبيعتها. تحقّق من النوع والقيمة عند استقبال `extra`، ولا تعتمد على `Map<String, dynamic>` غير موثقة عندما يمكن تمرير Model typed.
- لا تضع بيانات افتراضية خاصة بمنتج أو مستخدم داخل إعدادات الـ Router كحل لإخفاء غياب البيانات. عالج الحالات الناقصة بوضوح في الشاشة أو الـ Route وفق متطلبات المنتج.
- اجعل Redirects وAuth Guards مركزية عند الحاجة، ولا تكرر شروط تسجيل الدخول في كل شاشة.
- لا تنشئ أكثر من GoRouter instance للتطبيق دون ضرورة معمارية واضحة.
- أضف `go_router` إلى `pubspec.yaml` كاعتماد أساسي للملاحة إذا لم يكن موجوداً، وافحص الإصدار المتوافق مع Flutter/Dart قبل إضافته أو تحديثه؛ لا تخمّن رقم Version.

### تنبيه بخصوص ملفات Routing المرفقة

ملفا `app_router.dart` و`routes.dart` المرفوعان كمثال يستخدمان `MaterialPageRoute` و`RouteSettings` مع `switch`؛ لذلك فهما **ليسَا مثالاً على GoRouter**. اتبع اختيار GoRouter المحدد في هذا المرجع، واستفد من فكرة مركزية ملف Router وملف Route Constants فقط، ولا تنسخ آلية `MaterialPageRoute` منهما.

---

## 13. GitHub Feature Style Reference

مرجع أسلوب الكود والتنظيم هو Feature واحدة محددة من مشروع ShopLite Premium، وليس مطلوباً فحص المستودع بالكامل.

**Repository locator:** [ShopLite Premium](https://github.com/AhmedBaheg/shop_lite_premium)  
**Local feature path:** `D:\AhmedBaheg\StudioProjects\shop_lite_premium\lib\features\auth`  
**Reference scope:** `lib/features/auth/` فقط، أو رابط Feature محدد يرسله المستخدم للمهمة.

### طريقة استخدام المرجع
- افحص الـ Feature المحددة فقط، ولا تتصفح أو تحلل بقية المشروع لمجرد البحث عن أسلوب الكود.
- إذا أرسل المستخدم رابط GitHub لFeature بعينها، استخدم الرابط المحدد باعتباره المرجع الأساسي، وتحقق من الملفات الموجودة داخله قبل كتابة الكود.
- إذا كان الـ AI Agent يعمل محلياً على جهاز المستخدم وكان المسار المحلي أعلاه متاحاً، افحص ملفات `auth` الموجودة فيه مباشرة. لا تفترض أن هذا المسار المحلي متاح في بيئة عمل سحابية أو بيئة أخرى.
- استخدم الـ Feature المرجعية لفهم أسلوب كتابة الكود، Naming Conventions، حجم الملفات، تقسيم Widgets، وطريقة تنظيم Data Sources وModels وRepositories وMock Data.
- عند إنشاء Mock Data، التزم ببساطة وتنظيم الـ Mock Data الفعلي في الـ Feature المرجعية: نفس الفكرة العامة وحجم الكود المتناسب، مع تجنب التعقيد والـ Helpers والـ Abstractions غير اللازمة.
- لا تنسخ Feature المرجعية بالكامل. اقتبس نمط التنظيم وطريقة الكتابة فقط، وطبّقها على متطلبات الـ Feature الجديدة.
- استخدم المرجع للأسلوب والتنظيم فقط؛ لا تنسخ ألوانه أو نصوصه أو Assets أو بياناته أو Business Logic الخاصة به إلى مشروع آخر إلا بطلب صريح. هوية وتصميم المشروع الجديد تظل مستمدة من مراجع المشروع الجديد نفسه.
- عند تعارض مثال من الـ Feature المرجعية مع قاعدة إلزامية في هذا الملف، تكون قواعد هذا الملف هي المرجع، مع توضيح التعارض قبل اتخاذ قرار مؤثر.
- إذا لم يصل رابط الـ Feature ولم يكن المسار المحلي متاحاً للـ Agent، اطلب الرابط أو الملفات المطلوبة. لا تدّعِ أنك فحصت المرجع ولا تخمّن شكل Mock Data أو التنظيم الخاص به.

**مهم:** لا يلزم فحص المشروع بالكامل؛ المطلوب هو Feature واحدة معروفة ومحددة. إذا لم يحدد المستخدم Feature أخرى، يكون `lib/features/auth/` هو مسار المرجع المحلي المقصود.

---

## 14. UI, Text, Style & Hardcoding Policy

هذه من أهم قواعد الملف ويجب الالتزام بها في كل شاشة وكل Widget:

| العنصر | المصدر الإلزامي |
|---|---|
| النصوص الثابتة الظاهرة للمستخدم | ARB / Localization |
| الألوان | `AppColors` أو Theme Tokens |
| TextStyles والخطوط | `AppTextStyles` / Theme Typography |
| Asset Paths | `AppAssets` |
| Spacing / Radius / UI dimensions المتكررة | Design Tokens مركزية |
| Routes وأسماؤها إن كانت معرفة مركزياً | App Router / Route Constants |
| إعدادات Responsive | ScreenUtil configuration وLayout constraints |
| Shared UI components | `core/widgets/` |

**ممنوعات مباشرة:**
- `Text('Welcome')` أو أي نص ثابت للمستخدم مكتوب مباشرة داخل UI.
- `TextStyle(fontSize: ..., color: ...)` داخل Widget إذا كان يمكن استخدام Style مركزي.
- `Colors.blue` أو `Color(0xFF...)` داخل View أو Widget.
- `Image.asset('assets/...')` بمسار مكتوب مباشرة داخل UI.
- تكرار Padding أو Radius أو ألوان أو Styles موجودة بالفعل في Design Tokens.

**استثناءات محدودة:**
- النصوص الديناميكية القادمة من API أو المستخدم لا تُترجم تلقائياً؛ اعرضها وفق متطلبات المنتج.
- القيم الرياضية أو المؤقتة الناتجة عن حسابات Runtime ليست Hardcoded UI values.
- القيم الخاصة جداً بحالة واحدة يمكن أن تكون محلية فقط إذا لم تكن Design Token أو Style قابلة لإعادة الاستخدام، وكان ذلك ضرورياً ومبرراً.
- أي استثناء من قواعد المركزية يجب أن يكون محدوداً ومبرراً، ولا يتحول إلى نمط متكرر.

---

## 15. Naming & Code Quality

- استخدم `snake_case` لأسماء ملفات Dart، و`PascalCase` لأسماء Classes، و`camelCase` للمتغيرات والـ Methods.
- اجعل أسماء الملفات والـ Classes معبرة عن مسؤوليتها.
- تجنب أسماء عامة وغير واضحة مثل `data.dart` أو `widget1.dart` أو `temp.dart`.
- افصل الملفات حسب المسؤولية، وليس حسب عدد الأسطر فقط.
- استخدم `const` عندما يكون مناسباً.
- تجنب التكرار، والـ Deep Nesting، والـ Build Methods الضخمة.
- عالج Loading وSuccess وEmpty وError states حسب احتياج كل Feature.
- لا تضف Package جديدة إذا كانت المكتبات الموجودة تؤدي الغرض. عند الحاجة إلى Package جديدة، وضّح السبب وتأكد من توافقها مع المشروع قبل إضافتها.
- لا تضع Secrets أو API Keys أو بيانات حساسة داخل الكود أو ملفات يتم رفعها إلى Git.

---

## 16. Required Workflow Before Any Implementation

قبل تنفيذ أي Task داخل المشروع الجديد، اتبع الخطوات بالترتيب:

1. اقرأ هذا الملف بالكامل.
2. افحص بنية المشروع و`pubspec.yaml` والـ Dependencies الموجودة.
3. افحص Feature المرجعية المحددة فقط في القسم 13 (الرابط أو مسار `lib/features/auth/` المحلي)، خصوصاً طريقة تنظيم Mock Data؛ لا تفحص المستودع بالكامل. إذا تعذر الوصول إلى الـ Feature، أخبر المستخدم ولا تدّعِ مطابقة أسلوب لم تتم مراجعته.
4. افحص Figma أو الصور أو ملفات التصميم والـ Assets أو أي Reference أرفقه المستخدم.
5. حدد نظام State Management المطلوب والمعتمد؛ اسأل إذا لم يكن محدداً.
6. قبل تنفيذ كل شاشة تحتاج بيانات، اسأل المستخدم هل يريد Mock Data لهذه الشاشة أم لا، وسجّل الإجابة قبل التنفيذ.
7. حدد إعدادات Localization واللغات المطلوبة.
8. حدد Design Tokens: Colors، Typography، Spacing، Radius، Icons، Assets وDesign Size داخل المراجع المركزية المناسبة.
9. استخدم GoRouter للملاحة، وتأكد من وجود ملفات Router وRoute Constants المركزية.
10. تأكد من وجود الملفات المركزية قبل إنشاء أي Style أو Color أو Asset أو Shared Widget جديد.
11. اكتب خطة قصيرة للملفات التي ستنشئها أو تعدلها، ثم نفّذ نطاق المهمة فقط.
12. راجع الالتزام بالـ Architecture، وتأكد أن كل ملف View يحتوي على Root Screen Widget واحدة فقط، وأن أي Widget فرعية مستخرجة موجودة في ملف مستقل، مع تجنب التفتيت الزائد وHardcoding والتكرار.
13. شغّل `dart format .` و`flutter analyze` والاختبارات المناسبة، وأصلح المشاكل المرتبطة بالتعديلات.
14. عند التسليم، اذكر الملفات التي أُنشئت أو عُدلت، وما تم اختباره، وهل استُخدمت Mock Data أم لا، وأي افتراض أو عنصر ناقص بوضوح.

---

## 17. Final Review Checklist

قبل اعتبار أي Task مكتملة، تأكد من الآتي:

- [ ] تم الالتزام بتقسيم `core` و`features` وClean Architecture.
- [ ] كل Feature تحتوي على `data` و`domain` و`presentation` بالمسؤوليات المحددة.
- [ ] كل ملف View يحتوي على Root Screen Widget واحدة فقط، ولا توجد Widget Classes إضافية داخل ملف الشاشة.
- [ ] أي Section تم فصله إلى Widget له ملف Dart مستقل داخل `presentation/widgets/`، حتى لو كان خاصاً بشاشة واحدة.
- [ ] لم يتم تفتيت الواجهة إلى Widgets صغيرة بلا داعٍ، وكل Widget مستقلة لا تتجاوز 100 سطر قدر الإمكان إلا لضرورة موضحة.
- [ ] لا يوجد State Management جديد أو مختلط أُضيف دون اعتماد.
- [ ] كل النصوص الثابتة في Localization.
- [ ] لا توجد ألوان مباشرة أو Hex values داخل Views وWidgets.
- [ ] كل TextStyles تأتي من المرجع المركزي أو Theme.
- [ ] كل Asset Paths تأتي من Asset Registry.
- [ ] Shared Widgets العامة موجودة في `core/widgets/` ولا يوجد تكرار غير ضروري.
- [ ] تم سؤال المستخدم عن Mock Data لكل شاشة تحتاج بيانات، وأسماء ملفات/Classes الـ Mock تتضمن `mock` عند الموافقة.
- [ ] Data Sources مقسمة إلى `local/` و`remote/` داخل `data/data_sources/`.
- [ ] الألوان والـ TextStyles والـ Theme موجودة تحت `core/theme/`.
- [ ] التنقل يستخدم GoRouter مركزياً، ولا توجد آلية MaterialPageRoute موازية.
- [ ] الواجهة Responsive ولا يوجد Overflow على مقاسات الموبايل المستهدفة.
- [ ] RTL وLTR يعملان حسب اللغة.
- [ ] لا توجد API calls أو Business Logic ثقيلة داخل Views وWidgets.
- [ ] تم تشغيل Format وAnalyze والاختبارات المناسبة.
- [ ] لم يتم تغيير أي جزء خارج نطاق المهمة دون طلب.

---

## 18. Project Decisions

املأ هذا القسم عند بدء كل مشروع جديد، ولا تخمّن القيم غير المحددة:

| Decision | Project Value |
|---|---|
| State Management | `flutter_bloc` (Bloc with Events & States; `HomeNavCubit` for Home bottom nav per user request) |
| Localization | Flutter `gen-l10n` + ARB (`lib/core/localization/l10n`) |
| Supported Languages | Arabic (`ar`) + English (`en`) |
| Responsive Library | `flutter_screenutil` |
| Screen Design Size | `390 x 884` (from Figma `Html → Body` frame) |
| Design / Figma Reference | Figma JSON + Design Screenshot (`onboard` feature) |
| Font Families | `Barlow Condensed` & `Lexend` via `google_fonts` |
| Theme Modes | Dark hero theme (`#3B2D2B` surface, `#932C17` primary) |
| Routing Solution | `go_router` (`MaterialApp.router`, `lib/core/routing/app_router.dart`) |
| Mock Data per Screen | `[splash]`: Yes (`MockSplashLocalDataSource`); `[onboard]`: No (ARB + local completion flag); `[auth]`: Yes (`MockAuthLocalDataSource`); `[home]`: Yes (`MockHomeLocalDataSource`); `[pitch_details]`: Yes (`MockPitchDetailsLocalDataSource`); `[chat]`: Yes (`MockChatLocalDataSource`); `[profile]`: Yes (`MockProfileLocalDataSource`) |
| GitHub Feature Code Style Reference | Feature واحدة فقط؛ الرابط المحدد من المستخدم أو `lib/features/auth/` |
| Local Feature Reference Path | `D:\AhmedBaheg\StudioProjects\shop_lite_premium\lib\features\auth` |
| Data Sources | Local + Remote داخل كل Feature حسب الحاجة |
| Theme Files Location | `lib/core/theme/` للألوان والـ TextStyles والـ Theme |

**تعليمات نهائية للـ AI Agent:** هذا الملف هو المرجع الأساسي لقواعد بناء المشروع. لا تستبدل قراراته باجتهادات شخصية، ولا تنشئ نصوصاً أو ألواناً أو Styles أو Assets أو Widgets مكررة من عندك. افحص المراجع الموجودة أولاً، واسأل عن Mock Data لكل شاشة تحتاج بيانات، والتزم بـ GoRouter، وافحص Feature المرجعية المحددة فقط قبل تقليد أسلوب الكود أو Mock Data؛ لا تفحص المستودع بالكامل. إذا تعذر الوصول إلى مرجع مطلوب، صرّح بذلك بدلاً من التخمين. نفّذ المطلوب بما يحافظ على بساطة المشروع وقابليته للصيانة.
