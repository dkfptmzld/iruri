# iruri — operations platform for senior-education instructors

**Live app:** https://dkfptmzld.github.io/iruri/ · **License:** MIT

iruri runs the day-to-day operations of **Iruri**, a senior sports, recreation and cognitive-activity education center in Korea. Instructors travel between senior centers and welfare facilities to teach older adults. iruri gives them one phone-friendly app for everything that used to live in spreadsheets and chat messages.

> 한국어 요약: 어르신 스포츠·레크레이션·인지활동 강사들이 쓰는 업무 시스템입니다. 수업기록표 제출, 월말 정산, 자격증 발급, 수업 계획서, 업무 매뉴얼을 휴대폰 하나로 처리합니다.

## Screenshots

**Monthly settlement (admin view, sample data)**

<img src="docs/screenshots/settlement-detail.png" alt="Admin settlement view: one instructor's class log, attendance by week and automatic pay calculation" width="760">

<img src="docs/screenshots/settlement-compare.png" alt="All-instructor comparison: lessons, tuition, rate, 3.3% tax, final pay and margin" width="760">

*Each instructor's class log for the month, with attendance by week, flows into pay: rate (percent or fixed per class), 3.3% withholding, expenses and final pay. The comparison table totals the whole month. Names, centers, amounts and account numbers here are made-up sample data.*

**Other screens**

<p>
  <img src="docs/screenshots/login.png" alt="Instructor app sign-in on a phone" width="240">
  <img src="docs/screenshots/guide.png" alt="Step-by-step guide for instructors and admins" width="520">
</p>
<p>
  <img src="docs/screenshots/lesson-plan.png" alt="Lesson plan and program log tool" width="380">
  <img src="docs/screenshots/course-home.png" alt="Remote lifelong-education course homepage" width="380">
</p>

*Left to right: instructor sign-in (PWA on a phone), the built-in guide, the lesson-plan tool, and the course homepage.*

## Why it exists

Korea became a super-aged society in 2024. Thousands of small providers now send instructors into senior centers, but commercial software is built for schools and gyms, not for instructors who teach in a different facility every day. Most of these providers still run on paper forms and spreadsheets, and month-end payroll settlement is slow and error-prone.

iruri was built to fix that for one center first. It is designed so other small providers can run it too.

## Features

| Area | What it does | File |
|---|---|---|
| Class logs & settlement | Instructors submit class records from the field. Monthly payroll settlement is calculated automatically. Includes receipts upload, admin review, monthly snapshots and push notifications. | `adjustment-system.html` |
| Recreation planning | Builds lesson plans for senior tool-based recreation sessions | `recreation-plan.html` |
| Certificates | Issues completion certificates for certification courses | `certificate.html` |
| Instructor manual & guide | Onboarding manual and step-by-step app guide | `manual.html`, `guide.html` |
| Course homepage | Landing page and my-page for the remote lifelong-education program | `home/` |

- **Installable PWA**: works on phones, with an update notice driven by `version.json`
- **Admin mode** on both desktop and mobile
- **Backend**: Supabase (Postgres with row-level security, see `supabase/migrations/`), moving over from Google Apps Script (`gas/`), with nightly backups

## Tech stack

Plain HTML/CSS/JavaScript (no build step) · Supabase · Google Apps Script (legacy and backups) · Firebase Cloud Messaging · GitHub Pages

## Run your own copy

1. Fork this repository and enable GitHub Pages on `main`.
2. Create a Supabase project and apply the SQL files in `supabase/migrations/` in order.
3. Replace the Supabase URL/anon key and Firebase web config with your own. Never commit server keys (`service_role`, FCM private keys). See `SECURITY-SETUP.md`.
4. Change the center name, logos and pay rules to match your organization.

Making these settings into a single config file is on the roadmap.

## Status

Under active development since April 2026: 470+ merged pull requests across 19 major versions, used daily by Iruri instructors.

## Related

- [dogu-inji](https://github.com/dkfptmzld/dogu-inji): an offline teaching kit for senior cognitive activities, run from a USB stick where there is no internet.

## License

Code is released under the [MIT License](LICENSE). The Iruri name, logos and partner organizations' marks belong to their owners and are not covered by this license.
