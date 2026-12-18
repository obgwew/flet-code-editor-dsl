# 0.4.1-fix1 — Fix automatic bracket pairing

**Tag:** `0.4.1-fix1`

## What changed

- Fixed automatic bracket and quote pairing so it only runs when `auto_brackets=True`; with the option disabled, typing an opener leaves the text unchanged.
- Prevented the editor from reprocessing its own inserted closing character. This avoids recursive insertion, particularly for matching single and double quotes.
- Preserved the caret between the opening and closing characters after a pair is inserted.
- Added integration coverage for the enabled and disabled behavior, the common pairs `()`, `[]`, `{}`, `''`, and `""`, and caret placement.

## Verification

- Flutter analysis: passed with no issues.
- Flutter tests: 20 passed.
- Python tests: 13 passed.
- Python wheel built for version `0.4.1`.

## Compatibility

This is a focused fix release for the `0.4.1` line. Automatic bracket pairing remains opt-in and disabled by default, preserving existing behavior unless `auto_brackets=True` is set.

---

# النسخة العربية

## 0.4.1-fix1 — إصلاح إكمال الأقواس تلقائيًا

**الوسم:** `0.4.1-fix1`

### التغييرات

- إصلاح إكمال الأقواس والاقتباسات بحيث يعمل فقط عند ضبط `auto_brackets=True`. عند إيقاف الخيار، تبقى علامة الفتح كما كُتبت دون إضافة علامة إغلاق.
- منع المحرر من إعادة معالجة علامة الإغلاق التي أضافها بنفسه؛ وهذا يمنع الإدراج المتكرر، خصوصًا مع الاقتباسات المفردة والمزدوجة.
- إبقاء المؤشر بين علامتي الفتح والإغلاق بعد إكمال الزوج.
- إضافة اختبارات تكامل للتفعيل والإيقاف، وللأزواج `()`, `[]`, `{}`, `''`, و`""`، ولموضع المؤشر.

### التحقق

- تحليل Flutter: ناجح بلا ملاحظات.
- اختبارات Flutter: نجحت الاختبارات العشرون.
- اختبارات Python: نجحت الاختبارات الثلاثة عشر.
- بُنيت حزمة Python wheel للإصدار `0.4.1`.

### التوافق

هذا إصدار إصلاح محدود لسلسلة `0.4.1`. تظل ميزة إكمال الأقواس معطّلة افتراضيًا، ولا يتغير السلوك الحالي إلا عند تفعيل `auto_brackets=True`.
