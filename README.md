<div dir="rtl">

# ⌨️ فینگلیش | Finglish

**با کیبورد انگلیسی، فارسی تایپ کن!**

بدون نیاز به حفظ کردن جای حروف فارسی روی کیبورد؛ هر حرف انگلیسی، معادل فارسی خودش را می‌نویسد:
`s` → س ، `r` → ر ، `m` → م … و ترکیب‌هایی مثل `sh` → ش و `zh` → ژ همان لحظه تبدیل می‌شوند. ✨

> 💡 ایده و طراحی: **آرشام تاجیک** ([@ArshamTajik](https://github.com/ArshamTajik))

## 📥 Download

[**⬇️ Download Finglish Keyboard (ZIP)**](https://github.com/ArshamTajik/Finglish-Keyboard/archive/refs/heads/main.zip)

---

## 🎯 چطور کار می‌کند؟

این پروژه دو بخش دارد:

| بخش | کار |
|---|---|
| 📄 `Finglish.klc` | خود کیبورد؛ به زبان‌های ویندوز اضافه می‌شود و هر کلید را به حرف فارسی تبدیل می‌کند |
| ⚡ `Finglish-Digraphs.ahk` | اسکریپت کوچکی که حروف ترکیبی (`sh`، `zh` و …) را فوری تبدیل می‌کند |

---

## 🔤 جدول حروف

**حروف تکی:**

| کلید | ساده | Shift | AltGr |
|:---:|:---:|:---:|:---:|
| A | ا | آ | َ |
| B | ب | نیم‌فاصله | |
| C | چ | ث | |
| D | د | ض | ذ |
| E | ع | ء | ِ |
| F | ف | | |
| G | گ | غ | |
| H | ه | ح | ه (بدون تبدیل) |
| I / Y | ی | ئ | ي |
| J | ج | | |
| K | ک | | ك |
| L | ل | | |
| M | م | | |
| N | ن | | |
| O / U | و | ؤ | ُ |
| P | پ | | |
| Q | ق | غ | |
| R | ر | ﷼ | |
| S | س | ص | ث |
| T | ت | ط | ة |
| V / W | و | ؤ | |
| X | خ | | |
| Z | ز | ظ | ذ |

**حروف ترکیبی:** ⚡

| تایپ کن | نتیجه |
|:---:|:---:|
| `sh` | ش |
| `zh` | ژ |
| `kh` | خ |
| `gh` | ق |
| `ch` | چ |

**بقیه:**
- 🔢 اعداد فارسی‌اند (۱۲۳)؛ با AltGr انگلیسی می‌شوند.
- ␣ <kbd>Shift</kbd>+<kbd>Space</kbd> ← نیم‌فاصله
- ✏️ اعراب روی AltGr: فتحه، کسره، ضمه؛ تشدید با AltGr+<kbd>=</kbd>
- 🔣 علامت‌ها فارسی‌اند: ، ؛ ؟ « »

> 📌 **AltGr** یعنی کلید **Alt سمت راست** کیبورد.

> 📌 هر کلید **دقیقاً یک حرف** می‌نویسد؛ پس `salam` می‌شود «سالام» و برای «سلام» باید `slam` بزنید.

---

## ↩️ وقتی تبدیل نمی‌خواهی (مثلاً «سه»)

دو راه داری:
1. **درست بعد از تبدیل، <kbd>Backspace</kbd> بزن** ← «ش» برمی‌گردد به «سه» 🪄
2. یا از اول، «ه» را با <kbd>AltGr</kbd>+<kbd>H</kbd> بزن.

---

</div>

## 📥 Requirements (What to download)

| App | Why | Link |
|---|---|---|
| **Microsoft Keyboard Layout Creator 1.4** (MSKLC) | Builds & installs the keyboard | [Microsoft Download Center](https://www.microsoft.com/en-us/download/details.aspx?id=102134) |
| **.NET Framework 3.5** | Required by MSKLC | Built into Windows → *Turn Windows features on or off* |
| **AutoHotkey v2** ⚠️ *not v1* | Runs the digraph script | [autohotkey.com/download/ahk-v2.exe](https://www.autohotkey.com/download/ahk-v2.exe) |

## 🛠️ Installation

**1. Keyboard layout**
1. Install **MSKLC** (see troubleshooting below if you get stuck).
2. Open MSKLC → `File` → `Load Source File` → select `Finglish.klc`.
3. `Project` → `Build DLL and Setup Package`.
4. Open the output folder (`Documents\Finglish`) → run **`setup.exe`** → restart Windows.
5. `Settings` → `Time & language` → `Language & region` → **Persian** → `Language options` → make sure **Persian - Finglish** is listed (or `Add a keyboard`).
6. Switch keyboards with <kbd>Win</kbd> + <kbd>Space</kbd>.

**2. Digraph script**
1. Install **AutoHotkey v2**.
2. Put `Finglish-Digraphs.ahk` somewhere permanent (e.g. `Documents\Finglish`).
3. Double-click it → a green **H** icon appears in the system tray.
4. **Auto-start:** press <kbd>Win</kbd>+<kbd>R</kbd> → type `shell:startup` → place a **shortcut** of the script in that folder.

<div dir="rtl">

---

## 🧯 مشکلات رایج و راه‌حل

<details>
<summary>❓ <b>فایل MSKLC را اجرا می‌کنم، فقط Extract می‌کند و هی می‌پرسد Replace کنم؟</b></summary>

<br>

فایل دانلودی فقط فایل‌های نصب را **باز (Extract)** می‌کند؛ پیام «already contains processed file» یعنی قبلاً این کار انجام شده. 
برو داخل پوشهٔ `C:\MSKLC` و فایلی را که نوعش **Windows Installer** است (یا `setup.exe`) اجرا کن.
</details>

<details>
<summary>❓ <b>نصب کردم ولی برنامه را پیدا نمی‌کنم!</b></summary>

<br>

در منوی استارت دنبال **Microsoft Keyboard Layout Creator 1.4** بگرد، یا مستقیم برو به: 
`C:\Program Files (x86)\Microsoft Keyboard Layout Creator 1.4\MSKLC.exe` 
اگر این مسیر وجود نداشت، یعنی نصب کامل نشده ← **.NET Framework 3.5** را فعال کن و دوباره نصب کن.
</details>

<details>
<summary>❓ <b>موقع Build کلی WARNING داد!</b></summary>

<br>

نگران نباش 😌 هشدارهای «already defined more than once» (یک حرف روی دو کلید) و «code page» (اعداد فارسی) **عادی‌اند** و مشکلی ایجاد نمی‌کنند. فقط اگر **ERROR** دیدی، Issue باز کن.
</details>

<details>
<summary>❓ <b>بعد از Build پنجره را بستم؛ setup.exe کجاست؟</b></summary>

<br>

<kbd>Win</kbd>+<kbd>R</kbd> ← `%USERPROFILE%\Documents\Finglish` 
اگر نبود، کنار همان فایل `Finglish.klc` دنبال پوشهٔ **Finglish** بگرد.
</details>

<details>
<summary>❓ <b>اسکریپت خطای «requires AutoHotkey v2» یا «does not contain a recognized action» می‌دهد</b></summary>

<br>

یعنی فایل با **نسخهٔ قدیمی (v1)** اجرا شده:
- AutoHotkey **v2** را نصب کن.
- اگر باز همان بود: راست‌کلیک روی فایل ← `Open with` ← `C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe` و تیک **Always**.
- نسخهٔ v1 را از `Settings → Apps` حذف کن.
</details>

<details>
<summary>❓ <b>اسکریپت را اجرا کردم ولی هیچ پنجره‌ای باز نشد!</b></summary>

<br>

کاملاً طبیعی است ✅ اسکریپت بی‌صدا پشت صحنه کار می‌کند؛ تنها نشانه‌اش آیکون **H** سبز کنار ساعت است (شاید زیر فلش **^** پنهان باشد).
</details>

<details>
<summary>❓ <b><code>sh</code> را می‌زنم ولی «ش» نمی‌شود</b></summary>

<br>

1. مطمئن شو آیکون **H** کنار ساعت هست.
2. مطمئن شو کیبورد روی **Persian - Finglish** است (<kbd>Win</kbd>+<kbd>Space</kbd>).
3. کلیدهای <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Shift</kbd>+<kbd>D</kbd> را بزن تا وضعیت اسکریپت نمایش داده شود و عکسش را در Issue بفرست.
</details>

<details>
<summary>❓ <b>هر بار باید اسکریپت را دستی روشن کنم؟</b></summary>

<br>

نه! یک میان‌بر از فایل را در پوشهٔ `shell:startup` بگذار تا با ویندوز اجرا شود. 
⚠️ فایل اصلی را بعد از ساختن میان‌بر جابه‌جا نکن.
</details>

<details>
<summary>❓ <b>چرا نیم‌فاصله روی Shift+B هم هست؟</b></summary>

<br>

ویندوز اجازه نمی‌دهد خودِ کیبورد روی کلید Space چیزی جز فاصله بگذارد. برای همین <kbd>Shift</kbd>+<kbd>Space</kbd> را اسکریپت انجام می‌دهد و <kbd>Shift</kbd>+<kbd>B</kbd> بدون اسکریپت هم کار می‌کند.
</details>

---

## 📁 فایل‌های پروژه

```
Finglish/
├── Finglish.klc            ← کیبورد (با MSKLC باز و Build کنید)
├── Finglish-Digraphs.ahk   ← اسکریپت حروف ترکیبی (با AutoHotkey v2 اجرا کنید)
├── README.md
└── LICENSE
```

---

## 🤝 مشارکت

ایده، باگ یا پیشنهاد داری؟ 🙌 یک **Issue** باز کن یا **Pull Request** بفرست.

اگر این پروژه به کارت آمد، یک ⭐ بده!

---

## 📜 مجوز

این پروژه تحت مجوز **MIT** منتشر شده است؛ استفاده، تغییر و انتشار آن آزاد است، به شرط حفظ نام سازنده. جزئیات در فایل [LICENSE](LICENSE).

</div>
