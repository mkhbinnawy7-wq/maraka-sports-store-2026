# ماركة للمعدات الرياضية — MARAKA Store

متجر إلكتروني عربي (RTL) مبني بـ **React + TypeScript + Vite** وقاعدة بيانات **Supabase**.

## الهيكل

```
src/                    كود الواجهة (App.tsx, lib.ts, styles.css)
supabase/schema.sql     الجداول + الدوال + سياسات الأمان + تخزين الصور
supabase/seed.sql       منتجات تجريبية (اختياري)
supabase/make_owner.sql تسجيل حساب المالك
.github/workflows/      نشر تلقائي على GitHub Pages
```

## 1) إعداد Supabase

1. أنشئ مشروعاً في https://supabase.com
2. **SQL Editor**: شغّل `supabase/schema.sql` كاملاً، ثم `supabase/seed.sql` (اختياري).
3. **Authentication > Users > Add user**: أنشئ حساب المالك (بريد + كلمة مرور، فعّل Auto Confirm).
4. عدّل البريد والاسم في `supabase/make_owner.sql` ثم شغّله. هذا الربط هو ما يعطي الحساب صلاحية الإدارة.
5. **Authentication > Sign In / Providers**: عطّل تسجيل المستخدمين الجدد (Allow new users to sign up).
6. **Project Settings > API**: انسخ `Project URL` و `anon public key`.

## 2) التشغيل محلياً

```bash
cp .env.example .env     # ضع القيمتين من Supabase
npm install
npm run dev
```

## 3) رفع المشروع إلى GitHub

```bash
git init
git add .
git commit -m "Initial commit: MARAKA store"
git branch -M main
git remote add origin https://github.com/<USERNAME>/maraka-sports-store.git
git push -u origin main
```

الملف `.env` مستثنى من الرفع عبر `.gitignore`، فلن تُرفع مفاتيحك.

## 4) النشر على GitHub Pages (رابط عام)

1. في المستودع: **Settings > Secrets and variables > Actions > New repository secret** وأضف:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
2. **Settings > Pages > Source**: اختر **GitHub Actions**.
3. أي `git push` إلى `main` يبني الموقع وينشره تلقائياً. الرابط: `https://<USERNAME>.github.io/maraka-sports-store/`

بديل: Cloudflare Pages (Build command: `npm run build`، Output: `dist`، مع نفس متغيري البيئة).

## كيف تعمل الأمور

- **الطلبات** تمر عبر دالة `place_order` في قاعدة البيانات: الأسعار ورسوم التوصيل تُقرأ من القاعدة (لا من المتصفح)، والمخزون يُخصم ويُسجّل في `InventoryLog` ضمن العملية نفسها.
- **الزائر** يقرأ المنتجات النشطة ويرسل استفساراً فقط. لا يستطيع إدخال طلبات أو تعديل أي جدول مباشرة.
- **المالك** (حساب مسجّل في جدول `Owner`) فقط يدير المنتجات والطلبات والمخزون والإعدادات ويرفع الصور.
- الدفع الإلكتروني في هذه النسخة يسجّل الطريقة والحالة فقط، بلا بوابة دفع حقيقية.
- إلغاء طلب من لوحة الإدارة لا يُرجع المخزون تلقائياً؛ عدّل الكمية يدوياً من تبويب المخزون.
