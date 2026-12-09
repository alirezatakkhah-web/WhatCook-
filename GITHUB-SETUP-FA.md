# راهنمای بارگذاری WhatCook AI در GitHub

مخزن مقصد این پروژه:
https://github.com/alirezatakkhah-web/WhatCook-

## روش آسان در ویندوز
1. فایل ZIP را Extract کنید.
2. اگر Git نصب نیست، آن را از https://git-scm.com/download/win نصب کنید.
3. وارد پوشه اصلی `whatcook-ai` شوید؛ همان پوشه‌ای که `index.html` و فایل `PUBLISH-TO-GITHUB.bat` در آن قرار دارند.
4. روی `PUBLISH-TO-GITHUB.bat` دوبار کلیک کنید.
5. اگر GitHub صفحه ورود یا تأیید دسترسی باز کرد، مراحل ورود را تکمیل کنید.
6. پس از پیام SUCCESS، فایل‌ها در مخزن GitHub قرار گرفته‌اند.

این اسکریپت دستورات `git init`، `git add .`، `git commit`، تنظیم شاخه `main`، تنظیم remote و `git push` را اجرا می‌کند. اگر remote قبلاً وجود داشته باشد، آدرس آن را به مخزن بالا تغییر می‌دهد.

## اگر Git نام و ایمیل خواست
در Command Prompt این دو دستور را با مشخصات خودتان اجرا کنید:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

سپس اسکریپت را دوباره اجرا کنید.

## انتشار سایت با GitHub Pages
در مخزن GitHub به مسیر Settings > Pages بروید. در بخش Build and deployment، گزینه Deploy from a branch را انتخاب کنید؛ Branch را روی `main` و پوشه را روی `/ (root)` قرار دهید و Save را بزنید.

GitHub Pages فقط فایل‌های استاتیک را اجرا می‌کند؛ PHP اجرا نمی‌شود. بنابراین رابط سایت روی Pages قابل انتشار است، اما تولید دستور غذای واقعی با OpenAI به هاست PHP جداگانه نیاز دارد.

## امنیت کلید API
کلید OpenAI را در فایل‌های HTML یا JavaScript قرار ندهید و هرگز در GitHub بارگذاری نکنید. کلید جدید را فقط به‌صورت متغیر محیطی `OPENAI_API_KEY` در هاست PHP ثبت کنید. اگر کلیدی قبلاً در گفتگو یا مخزن عمومی افشا شده، آن را باطل و کلید جدید بسازید.
