<a name="readme-top"></a>
<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)
[![Release](https://img.shields.io/github/v/release/ghahremany/tor-control-panel-improved?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/releases)
[![Stars](https://img.shields.io/github/stars/ghahremany/tor-control-panel-improved?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/stargazers)
[![Downloads](https://img.shields.io/github/downloads/ghahremany/tor-control-panel-improved/total?style=for-the-badge)](https://github.com/ghahremany/tor-control-panel-improved/releases)

</div>

<div align="center">
  <a href="https://github.com/ghahremany/tor-control-panel-improved"><img src="images/common/tcp-logo.png" alt="لوگو" width="80" height="80"></a>
  <h3 align="center">Tor Control Panel — نسخهٔ بهبودیافته</h3>
  <p align="center">
    رابط گرافیکی قابل‌حمل ویندوز برای Tor Expert Bundle · رفع باگ، امکانات جدید و ترجمهٔ کامل فارسی
    <br /><br />
    زبان:
	  <a href="https://github.com/ghahremany/tor-control-panel-improved/blob/main/README.md#readme-top">English</a> ·
      <a href="https://github.com/ghahremany/tor-control-panel-improved#readme-top">فارسی</a> ·
      <a href="https://github.com/ghahremany/tor-control-panel-improved/blob/main/README.ru.md#readme-top">Русский</a>
  </p>
</div>

> **این یک فورک جامعه‌محور است** از [abysshint/tor-control-panel](https://github.com/abysshint/tor-control-panel).
> این پروژه مستقل است و با The Tor Project **هیچ وابستگی ندارد**.

## فهرست مطالب

* [مرور کلی](#مرور-کلی)
* [چه چیزهای جدید در این نسخه](#چه-چیزهای-جدید-در-این-نسخه)
* [پیشنیازهای سیستم](#پیشنیازهای-سیستم)
* [امکانات برنامه](#امکانات-برنامه)
* [تصاویر](#تصاویر)
* [دانلود](#دانلود)
* [ساخت پروژه](#ساخت-پروژه)
* [حریم خصوصی](#حریم-خصوصی)
* [مجوز](#مجوز)
* [پیوندها](#پیوندها)

## مرور کلی
<u>Tor Control Panel</u> (TCP) یک ابزار رابط گرافیکی رایگان و ساده برای پیکربندی، مدیریت و پایش [Tor Expert Bundle](https://www.torproject.org/download/tor/) روی ویندوز است. برنامه با ویرایش فایل‌های پیکربندی، خواندن حافظهٔ محلی descriptorها و ارسال درخواست/دریافت پاسخ از طریق پورت کنترل Tor کار می‌کند. رابط آن شفاف و شهودی است و به شما کمک می‌کند با حداقل تلاش بیشتر از شبکهٔ Tor بهره ببرید.

این فورک همان فلسفهٔ قابل‌حمل و بدون نصب‌کنندهٔ نسخهٔ اصلی را حفظ می‌کند و مجموعه‌ای از اصلاحات درستی، امکانات کاربردی و یک ترجمهٔ کامل فارسی به آن اضافه کرده است.

## چه چیزهای جدید در این نسخه
* **قفل کردن مدار فعلی** — مدار خروجی در حال استفاده قفل می‌شود و تایمر بیکار آن را تغییر نمی‌دهد (درخواست شده در issue شمارهٔ [#38](https://github.com/abysshint/tor-control-panel/issues/38) نسخهٔ اصلی).
* **دانلود پس‌زمینهٔ فهرست پل** — دریافت فهرست پل از هر URL عبر پراکسی/SOCKS پیکربندی‌شده، با تشخیص تغییر و راه‌اندازی مجدد Tor فقط وقتی فهرست واقعاً عوض شده باشد (issue شمارهٔ [#16](https://github.com/abysshint/tor-control-panel/issues/16)).
* **احترام به `MaxCircuitDirtiness`** — تایمر بیکار حالا مدار خروجی را وقتی جریان فعالی وجود ندارد می‌چرخاند و فاصلهٔ زمانی هنگام تغییر تنظیمات اعمال می‌شود.
* **جداسازی جریان بر اساس مقصد** — افزودن اختیاری `IsolateDestAddr IsolateDestPort` به پورت SOCKS، به‌علاوهٔ `AutomapHostsOnResolve` برای نگاشت نام `.onion`.
* **ترجمهٔ کامل فارسی (فارسی)** — همهٔ پیام‌های رابط و جدول نام کشورها.
* **رفع باگ‌های استحکام** — ۱۲ باگ کوچک اما واقعی اصلاح شده (مدیریت BOM، مقایسهٔ CIDR، تجزیهٔ هدف، اعتبارسنجی هش، بررسی مرزها، اجرای فرایند و موارد دیگر).
* **«تغییر مدار» مستقل از پراکسی** — تغییر مدار دیگر به تنظیم HTTP پراکسی وابسته نیست.
* **منوی سینی سیستم واضح‌تر** — گزینه‌های شبکه در زیرmenu مستقل خود گروه‌بندی شده‌اند.

برای تاریخچهٔ فنی کامل به [IMPROVEMENTS.md](IMPROVEMENTS.md) و برای diff دقیق نسبت به نسخهٔ اصلی به [improvements.patch](docs/downloads/improvements.patch) مراجعه کنید.

<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## پیشنیازهای سیستم
* سیستم‌عامل: ویندوز ۷ و بالاتر
* نسخهٔ Tor: ۰.۴.۹ یا جدیدتر (نسخهٔ ۰.۴.۸ در سپتامبر ۲۰۲۶ به پایان عمر خود رسید)

> نکته: برنامه روی ویندوز XP و Vista اجرا می‌شود، اما `tor` و pluggable transportهای بستهٔ رسمی Tor Expert Bundle دیگر این سیستم‌عامل‌ها را پشتیبانی نمی‌کنند.

<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## امکانات برنامه
* اتصال به شبکهٔ Tor از طریق پل و پراکسی
* انتخاب گره‌ها نه فقط بر اساس کشور، بلکه بر اساس هش، نشانی IP و ماسک CIDR
* بازنشانی گره‌های Guard
* پویش رله‌ها برای بررسی دسترس‌پذیری پورت و اندازه‌گیری ping
* مدیریت سرویس‌های پیازی (Onion)
* استفاده از گره‌های Entry منتخب به‌عنوان Vanguard
* افزودن و پیکربندی pluggable transportها
* استخراج داده‌های نمایش‌داده‌شده به‌صورت فهرست متنی
* ذخیره و بارگذاری فهرست‌های Entry، Middle، Exit و Exclude
* انتخاب خودکار گره‌ها بر اساس تنظیمات کاربر
* اجرای چند نسخهٔ برنامه با پروفایل‌های مختلف
* نمایش گزارش Tor و ذخیرهٔ آن در فایل
* پیکربندی Tor برای کار در حالت سرور (Exit Node، Relay و Bridge)
* مشاهدهٔ اطلاعات همهٔ گره‌های consensus فعلی (نام مستعار، IP، کشور، نسخه، وزن consensus، ping و…)
* پالایش، جستجو و مرتب‌سازی گره‌ها
* مشاهده و بستن مدارها / اتصالات فعال
* نمایش آمار ترافیک به‌صورت نمودار و عدد
* مدیریت راحت پل‌ها (ذخیرهٔ موقت، حذف نامناسب‌ها، انتخاب اولویت‌دار)
* قابل‌حمل: بدون نصب‌کننده، هر جایی که اجرا شود کار می‌کند
* پوسته‌های بصری
* رابط چندزبانه (English، فارسی، Deutsch، 中文، Español، Русский) با امکان افزودن ترجمهٔ جدید

<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## تصاویر
<table border="0">
  <tr align="center">
    <td><img src="images/english/tcp-options-general.png" alt="تنظیمات — عمومی"></td>
    <td><img src="images/english/tcp-options-network.png" alt="تنظیمات — شبکه"></td>
    <td><img src="images/english/tcp-options-filter.png" alt="تنظیمات — پالایه"></td>
    <td><img src="images/english/tcp-options-server.png" alt="تنظیمات — سرور"></td>
  </tr>
  <tr align="center">
    <td><img src="images/english/tcp-circuits.png" alt="مدارها و جریان‌ها"></td>
    <td colspan="2"><img src="images/english/tcp-status.png" alt="وضعیت و ترافیک"></td>
    <td><img src="images/english/tcp-relays.png" alt="فهرست رله‌ها"></td>
  </tr>
  <tr align="center">
    <td><img src="images/english/tcp-options-hs.png" alt="تنظیمات — سرویس‌های پیازی"></td>
    <td><img src="images/english/tcp-options-lists.png" alt="تنظیمات — فهرست‌ها"></td>
    <td><img src="images/english/tcp-options-other.png" alt="تنظیمات — متفرقه"></td>
    <td><img src="images/english/tcp-log.png" alt="گزارش‌ها"></td>
  </tr>
</table>

### تصاویر نمونه — امکانات جدید چطور به نظر می‌رسند
تصاویر زیر **تصاویر نمونه (mockup)** هستند (از طراحی رابط ساخته شده‌اند، نه از اجرای واقعی برنامه) و عناصر جدید این فورک را نشان می‌دهند.

<table border="0">
  <tr align="center">
    <td><img src="docs/assets/mockup-tray-menu.png" alt="تصویر نمونهٔ منوی سینی"></td>
    <td><img src="docs/assets/mockup-network-options.png" alt="تصویر نمونهٔ گزینه‌های شبکه"></td>
  </tr>
  <tr align="center">
    <td><img src="docs/assets/mockup-bridge-download.png" alt="تصویر نمونهٔ دریافت فهرست پل"></td>
    <td><img src="docs/assets/mockup-fa-ui.png" alt="تصویر نمونهٔ رابط فارسی"></td>
  </tr>
</table>
<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## دانلود
آخرین نسخه در GitHub منتشر می‌شود:

* **ریلیزها:** <https://github.com/ghahremany/tor-control-panel-improved/releases>
* **سورس (ZIP):** <https://github.com/ghahremany/tor-control-panel-improved/archive/refs/heads/main.zip>
* **سورس (TGZ):** <https://github.com/ghahremany/tor-control-panel-improved/archive/refs/heads/main.tar.gz>
* **پچ تغییرات:** [docs/downloads/improvements.patch](docs/downloads/improvements.patch)

فایل اجرایی از پیش‌ساختهٔ ویندوز (`exe`) در مخزن منتشر نمی‌شود: TCP یک برنامهٔ Delphi/VCL است و باید با Delphi 11.3 CE روی ویندوز کامپایل شود. بنابراین ریلیز شامل سورس کامل، پچ و اسکریپت تک‌فرمانی ساخت (`build.bat` / `build.ps1`) است. جزئیات را در [ساخت پروژه](#ساخت-پروژه) ببینید.

<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## ساخت پروژه
1. IDE [Delphi 11.3 CE](https://www.embarcadero.com/en/products/delphi/starter/free-download) را نصب کنید.
   > هشدار! ساخت پروژه با نسخه‌های دیگر Delphi آزمایش نشده و ممکن است به نتایج غیرمنتظره بینجامد.
2. کتابخانهٔ Delphi [Ararat Synapse](https://sourceforge.net/p/synalist/code/HEAD/tree/trunk/) را دانلود و نصب کنید.
   * پوشه‌ای به نام **Synapse** بسازید و فایل‌های `synalist-code-r000-trunk.zip` را در آن استخراج کنید، مثلاً `C:\Program Files (x86)\Embarcadero\Studio\22.0\source\Synapse`.
   * در گزینه‌های Delphi مسیر `$(BDS)\source\Synapse` را به **Library path** و **Browsing path** برای پلتفرم‌های ۳۲ و ۶۴ بیتی ویندوز اضافه کنید: `[Tools] → [Options] → [Language] → [Delphi] → [Library]`.
3. ساخت با یک فرمان از ریشهٔ مخزن:

   ```bat
   build.bat Win32 Release
   :: یا: build.bat Win64 Release
   ```

   این اسکریپت `rsvars.bat` را پیدا می‌کند، MSBuild را روی `source\TorControlPanel.dproj` اجرا می‌کند و خروجی را به `TorControlPanel-Improved-<platform>-<config>.exe` کپی می‌کند.

   همچنین می‌توانید `source\TorControlPanel.dproj` را در IDE باز کنید، پلتفرم را انتخاب کنید و **Run** را بزنید.
4. [Tor Expert Bundle](https://www.torproject.org/download/tor/) را کنار فایل اجرایی استخراج کنید. TCP به‌صورت خودکار `tor.exe` را پیدا می‌کند — بدون نصب‌کننده، بدون رجیستری، کاملاً قابل‌حمل.

<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>

## حریم خصوصی
برنامه به داده‌های ارسالی کاربر دسترسی مستقیم ندارد، به حقوق مدیر نیاز ندارد، هیچ تنظیم سیستم‌عاملی (از جمله پراکسی سیستم) را تغییر نمی‌دهد و هیچ آمار استفاده‌ای جمع‌آوری نمی‌کند. برنامه فقط با پورت کنترل Tor روی `127.0.0.1` صحبت می‌کند و فایل‌های محلی را می‌خواند.

## مجوز
این برنامه نرم‌افزار آزاد است و تحت [مجوز MIT](LICENSE) توزیع می‌شود. پروژهٔ اصلی حق نشر © 2020-2026 abysshint و مشارکت‌کنندگان است.

## پیوندها
* [پروژهٔ اصلی](https://github.com/abysshint/tor-control-panel)
* [راهنمای Tor](https://man.archlinux.org/man/tor.1)
* [مشخصات و پیشنهادهای Tor](https://gitlab.torproject.org/tpo/core/torspec)
* [سرور توزیعٔ Tor Project](https://dist.torproject.org/)
* [بایگانی فایل‌های Tor Project](https://archive.torproject.org/tor-package-archive/)
* [پایگاه‌داده‌های تازهٔ GeoIP](https://tpo.pages.torproject.net/network-health/metrics/geoip-data/)
* [نسخهٔ فعلی Tor Expert Bundle](https://www.torproject.org/download/tor/)
<p align="right">[<a href="#readme-top">↑ بازگشت به بالا</a>]</p>
