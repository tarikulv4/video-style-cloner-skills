<div align="center">

# 🎬 video-style-cloner

**যেকোনো রেফারেন্স রিলের স্টাইল হুবহু কপি করে আপনার সাধারণ Talking-head ভিডিওকে প্রো-লেভেল রিলে পরিণত করুন — সরাসরি Claude দিয়ে!**

Turn raw talking-head footage into ready-to-post vertical reels (Instagram Reels, TikTok, YouTube Shorts) matched to any reference video's editing style.

<br />

[![Claude Skill](https://img.shields.io/badge/Claude.ai-Custom%20Skill-D97757?style=for-the-badge&logo=anthropic&logoColor=white)](./skill/)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Supported-111827?style=for-the-badge)](./install.sh)
[![One-Click Install](https://img.shields.io/badge/Install-1%20Command-16A34A?style=for-the-badge)](#-এক-ক্লিকে-ইনস্টল-করুন-one-click-install)
[![Bangla Guide](https://img.shields.io/badge/PDF%20Guide-বাংলা-2563EB?style=for-the-badge)](./pdf-guide/ReelPilot-Guide-Bangla.pdf)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](./LICENSE)

<br />

[🎬 ডেমো ভিডিও দেখুন](#-এই-স্কিল-দিয়ে-কী-বানাতে-পারবেন-reference-videos) · [⚡ এক-ক্লিকে ইনস্টল](#-এক-ক্লিকে-ইনস্টল-করুন-one-click-install) · [📁 ফোল্ডার পরিচিতি](#-রিপোজিটরি-স্ট্রাকচার-folder-structure) · [📘 বাংলা PDF গাইড](./pdf-guide/ReelPilot-Guide-Bangla.pdf) · [🚀 ব্যবহারের নিয়ম](#-কীভাবে-ব্যবহার-করবেন-how-to-use)

</div>

---

## 🎬 এই স্কিল দিয়ে কী বানাতে পারবেন (Reference Videos)

নিচের ভিডিও দুটি দেখলেই বুঝতে পারবেন **video-style-cloner** আপনার সাধারণ র-ফুটেজকে কীভাবে অ্যানিমেটেড ক্যাপশন, মোশন গ্রাফিক্স, জুম কাট, কালার গ্রেড ও সাউন্ড ইফেক্টসহ প্রফেশনাল রিলে রূপান্তর করে:

| 🔥 Before vs After (সম্পূর্ণ এডিটিং শোকেস) | 🎯 Final Edited Reel (বাস্তব আউটপুট উদাহরণ) |
| :---: | :---: |
| <a href="./reference-videos/before-after-demo.mp4"><img src="./reference-videos/preview-before-after.gif" alt="Before vs After Demo Preview" width="340" /></a> | <a href="./reference-videos/example-edit.mp4"><img src="./reference-videos/preview-example-edit.gif" alt="Example Edited Reel Preview" width="240" /></a> |
| **[▶️ পুরো ভিডিওটি দেখুন (before-after-demo.mp4)](./reference-videos/before-after-demo.mp4)**<br><sub>৩৭ সেকেন্ড · সাধারণ র-ফুটেজ বনাম Claude দিয়ে এডিট করা আউটপুট</sub> | **[▶️ পুরো ভিডিওটি দেখুন (example-edit.mp4)](./reference-videos/example-edit.mp4)**<br><sub>২৮ সেকেন্ড · অ্যানিমেটেড সাবটাইটেল, কার্ড, রেটিং পিল ও সাউন্ড ইফেক্ট</sub> |

> 💡 **টিপস:** উপরের GIF প্রিভিউ বা লিংকে ক্লিক করে সরাসরি ফুল-কোয়ালিটি `.mp4` রেফারেন্স ভিডিওগুলো দেখতে বা ডাউনলোড করতে পারবেন।

---

## 📁 রিপোজিটরি স্ট্রাকচার (Folder Structure)

সহজে বোঝার জন্য প্রতিটি জিনিস আলাদা ফোল্ডারে সাজানো হয়েছে:

```text
video-style-cloner-skills/
│
├── 📁 skill/                               # ১️⃣ মূল Claude স্কিল ফোল্ডার
│   ├── video-style-cloner/                 # Claude Code-এর জন্য আনপ্যাক করা স্কিল
│   │   ├── SKILL.md                        # মূল স্কিল নির্দেশনা (name: video-style-cloner)
│   │   ├── assets/fonts/                   # ইন্টার ও আনবাউন্ডেড ফন্টসমূহ
│   │   ├── scripts/                        # পাইথন রেন্ডার, গ্রাফিক্স, মাস্ক ও ট্রান্সক্রিপশন স্ক্রিপ্ট
│   │   └── reference/                      # এডিট নোটস রেফারেন্স
│   └── video-style-cloner-skill.zip        # Claude.ai অ্যাপে সরাসরি আপলোড করার ZIP ফাইল
│
├── 📁 reference-videos/                    # ২️⃣ রেফারেন্স ও ডেমো ভিডিও ফোল্ডার
│   ├── before-after-demo.mp4               # Before vs After তুলনামূলক ডেমো ভিডিও
│   ├── example-edit.mp4                    # এই স্কিল দিয়ে এডিট করা বাস্তব রিল
│   ├── preview-before-after.gif            # README লাইভ প্রিভিউ (Before/After)
│   └── preview-example-edit.gif            # README লাইভ প্রিভিউ (Example Edit)
│
├── 📁 pdf-guide/                           # ৩️⃣ বাংলা ইউজার গাইড (PDF)
│   └── ReelPilot-Guide-Bangla.pdf          # ধাপে ধাপে ৬ পৃষ্ঠার পূর্ণাঙ্গ বাংলা নির্দেশিকা
│
├── install.sh                              # macOS / Linux এক-ক্লিক অটো-ইনস্টলার
├── install.ps1                             # Windows PowerShell এক-ক্লিক অটো-ইনস্টলার
├── LICENSE                                 # MIT লাইসেন্স
└── README.md                               # আপনি এখন এই পেজে আছেন
```

| ফোল্ডার | ভেতরে কী আছে | কার জন্য |
| :--- | :--- | :--- |
| **[`skill/`](./skill/)** | `video-style-cloner/` ফোল্ডার ও `video-style-cloner-skill.zip` | Claude Code ও Claude.ai ওয়েব/ডেস্কটপ অ্যাপে ইনস্টল করার জন্য |
| **[`reference-videos/`](./reference-videos/)** | `before-after-demo.mp4` এবং `example-edit.mp4` | স্কিলটির আউটপুট কোয়ালিটি দেখতে ও রেফারেন্স হিসেবে ব্যবহার করতে |
| **[`pdf-guide/`](./pdf-guide/)** | `ReelPilot-Guide-Bangla.pdf` (৬ পৃষ্ঠা) | বাংলায় ধাপে ধাপে সম্পূর্ণ সেটআপ ও ব্যবহারবিধি পড়ার জন্য |

---

## ⚡ এক-ক্লিকে ইনস্টল করুন (One-Click Install)

### 🟢 Option A: Claude Code — এক কমান্ডেই অটো ইনস্টল (সুপারিশকৃত)

নিচের যেকোনো একটি কমান্ড কপি করে Terminal / PowerShell-এ পেস্ট করে Enter চাপুন। এটি অটোমেটিক্যালি আপনার Claude-এ **`video-style-cloner`** স্কিলটি ইনস্টল করে দেবে:

#### **Windows (PowerShell)**
```powershell
irm https://raw.githubusercontent.com/tarikulv4/video-style-cloner-skills/main/install.ps1 | iex
```

#### **macOS / Linux (Terminal)**
```bash
curl -fsSL https://raw.githubusercontent.com/tarikulv4/video-style-cloner-skills/main/install.sh | bash
```

> ✅ ইনস্টল হয়ে গেলে Claude Code খুলে জিজ্ঞাসা করুন: **`What skills do you have?`** — তালিকায় `video-style-cloner` দেখতে পাবেন!

---

### 🟣 Option B: Claude.ai ওয়েব / ডেস্কটপ অ্যাপে ইনস্টল

1. **[`skill/video-style-cloner-skill.zip`](./skill/video-style-cloner-skill.zip)** ফাইলটি ডাউনলোড করুন (ফাইলটি আনজিপ করবেন না)।
2. Claude.ai খুলে যান: **`Settings` → `Capabilities` → `Skills`**
3. **`Upload skill`** বাটনে ক্লিক করে ডাউনলোড করা `.zip` ফাইলটি সিলেক্ট করুন।
4. **`Code execution`** অপশনটি চালু (`ON`) আছে কিনা নিশ্চিত করুন।

> ⚠️ **নোট:** বড় বা ফুল-লেংথ ভিডিও রেন্ডারের জন্য **Claude Code** ব্যবহার করা সবচেয়ে ভালো, কারণ এতে ভিডিও আপনার নিজের কম্পিউটারেই রেন্ডার হয়।

---

## 🚀 কীভাবে ব্যবহার করবেন (How to Use)

### ১. প্রজেক্ট ফোল্ডার তৈরি করুন
আপনার কম্পিউটারে নতুন একটি ফোল্ডার (যেমন `my-reel/`) বানিয়ে ভেতরে ৩টি সাব-ফোল্ডার রাখুন:

```text
my-reel/
├── raw/          # আপনার সাধারণ (raw) Talking-head ভিডিও
├── reference/    # একটি রেফারেন্স রিল, যার স্টাইল আপনি কপি করতে চান
└── broll/        # (ঐচ্ছিক) আপনার নিজের স্ক্রিন রেকর্ডিং বা B-roll ক্লিপ
```

### ২. Claude Code চালু করে প্রম্পট দিন
`my-reel/` ফোল্ডারের ভেতরে Terminal খুলে `claude` লিখে Enter দিন, তারপর নিচের প্রম্পটটি দিন:

```text
Edit my reel with video-style-cloner. Raw footage is in raw/, the style reference is in reference/ and my B-roll is in broll/.
```

### ৩. সহজ কথায় পরিবর্তন করতে বলুন
প্ল্যান দেখে পছন্দ হলে `"looks good"` লিখুন। পরে কোনো কিছু বদলাতে চাইলে সরাসরি লিখতে পারেন:
- `Make the subtitles bigger.` *(সাবটাইটেল আরও বড় করো)*
- `Cut the pause at 0:12.` *(০:১২ সেকেন্ডের বিরতি কেটে দাও)*
- `Put dashboard.mp4 when I say "my results".` *(নির্দিষ্ট কথায় নিজের B-roll বসাও)*
- `Less zoom, it feels too fast.` *(জুম একটু কমাও)*

কাজ শেষ হলে আপনার ফোল্ডারে **`final_edit.mp4`** এবং **`EDIT_NOTES.md`** তৈরি হয়ে যাবে!

---

## ✨ মূল ফিচারসমূহ (What It Does)

- **🎨 স্টাইল ক্লোনিং:** রেফারেন্স ভিডিওর ক্যাপশন, কালার, জুম, গ্রাফিক্স এবং সাউন্ড ইফেক্ট বিশ্লেষণ করে একই স্টাইলে এডিট করে।
- **💬 অ্যানিমেটেড সাবটাইটেল:** কথার সাথে সময় মিলিয়ে বোল্ড দুই-লাইনের কিওয়ার্ড পপ-ইন ক্যাপশন।
- **⚡ মোশন গ্রাফিক্স:** টাইমড কার্ড, রেটিং পিল, প্রশ্নবোধক চিহ্ন, প্রগ্রেস বার ও চ্যাট বাবল।
- **🎥 জুম "কাট":** একটানা নেওয়া সিঙ্গেল-টেক শটকে দ্রুত ও প্রাণবন্ত রাখতে স্মুথ পুশ ও পাঞ্চ-ইন জুম।
- **🎞️ আপনার নিজের B-roll:** `broll/` ফোল্ডার থেকে মানানসই জায়গায় আপনার ক্লিপগুলো বসিয়ে দেয় (AI B-roll বানায় না)।
- **🔊 কালার গ্রেড ও সাউন্ড ইফেক্ট:** গ্রাফিক্সের সাথে whoosh, pop ও hit SFX এবং পরিষ্কার ভয়েস অডিও।

---

## 📘 বিস্তারিত বাংলা গাইড

ধাপে ধাপে ইনস্টলেশন, ফোল্ডার সেটআপ এবং ট্রাবলশুটিং জানতে পড়ুন:
👉 **[`pdf-guide/ReelPilot-Guide-Bangla.pdf`](./pdf-guide/ReelPilot-Guide-Bangla.pdf)**

---

## 🛠️ সমস্যার সমাধান (Quick Troubleshooting)

| সমস্যা | সমাধান |
| :--- | :--- |
| `ffmpeg not found` এরর দেখাচ্ছে | Claude-কে বলুন এটি ইনস্টল করে দিতে (macOS: `brew install ffmpeg`)। |
| সাবটাইটেলে ভুল বানান এসেছে | Claude-কে সঠিক বানানটি লিখে দিলে ক্যাপশন ঠিক করে আবার রেন্ডার করবে। |
| এডিটটি রেফারেন্সের মতো লাগছে না | আপনার ভিডিওর মতো একই ফ্রেমিংয়ের রেফারেন্স ব্যবহার করুন এবং কী বাদ পড়েছে স্পষ্ট করে বলুন। |
| গ্রাফিক্সে সংখ্যা (Numbers) দেখাচ্ছে না | স্কিলটি মনগড়া সংখ্যা বানায় না; আসল পরিসংখ্যান দেখাতে চাইলে প্রম্পটে লিখে দিন। |

---

<div align="center">

Made with ❤️ for creators by **[tarikulv4](https://github.com/tarikulv4/video-style-cloner-skills)**  
⭐ এই রিপোজিটরিটি কাজে লাগলে একটি **Star** দিতে ভুলবেন না!

</div>
