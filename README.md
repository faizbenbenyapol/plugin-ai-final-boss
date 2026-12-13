<div align="center">

# plugin-ai-final-boss

**Trust me bro, I'm the final boss.**

ปลั๊กอิน Claude Code ทั้งหมดรวมอยู่ที่นี่ แต่ละตัวปลดล็อกความสามารถคนละด้าน ทั้งจัดระเบียบงานโค้ด ออกแบบ UI ไม่ให้ดูเหมือน AI และจดทุกความคืบหน้าลง Obsidian เลือกติดตั้งเฉพาะตัวที่ต้องการได้ ไม่ต้องลงทั้งชุด

[![check](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/check.yml/badge.svg)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/check.yml)
[![release](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/release.yml/badge.svg)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/release.yml)
[![plugins](https://img.shields.io/badge/plugins-5-111111)](#ปลั๊กอิน)
[![Claude Code](https://img.shields.io/badge/Claude_Code-marketplace-5a4fcf)](https://code.claude.com/docs/en/plugins)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

[ปลั๊กอิน](#ปลั๊กอิน) · [ติดตั้ง](#ติดตั้ง) · [ใช้ด้วยกัน](#ใช้ด้วยกัน) · [เวอร์ชันและ-release](#เวอร์ชันและ-release) · [เพิ่มปลั๊กอิน](CONTRIBUTING.md) · [English](#english)

</div>

---

## ปลั๊กอิน

| | ปลั๊กอิน | ทำอะไร | เวอร์ชัน |
| --- | --- | --- | --- |
| 01 | **[agentic-engineering](plugins/agentic-engineering)** <br><sub>ตัวหลัก</sub> | AI เขียนโค้ดแบบมีหลักฐานตามวงจร SDLC ตั้งโจทย์ร่วมก่อนลงมือ ถามก่อนเดา ตรวจบนของจริงก่อนบอกว่าเสร็จ ประหยัดโควตา Pro และสอนคุณไปพร้อมงาน | [![agentic-engineering](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/faizbenbenyapol/plugin-ai-final-boss/main/plugins/agentic-engineering/.claude-plugin/plugin.json&query=%24.version&label=&prefix=v&color=d97757)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=agentic-engineering&expanded=true) |
| 02 | **[plugin-kill-generic-ui](plugins/plugin-kill-generic-ui)** | ออกแบบหรือเก็บงาน UX/UI ให้มีตัวตน ไม่หน้าตาเหมือนเว็บที่ AI ทำ มี critique, audit และคำสั่งย่อยปรับทีละแกน | [![plugin-kill-generic-ui](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/faizbenbenyapol/plugin-ai-final-boss/main/plugins/plugin-kill-generic-ui/.claude-plugin/plugin.json&query=%24.version&label=&prefix=v&color=0f766e)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=plugin-kill-generic-ui&expanded=true) |
| 03 | **[quota-saver](plugins/quota-saver)** | ประหยัดโควตา Claude ให้ Claude เป็นหัวหน้า ส่งงานโค้ดที่สเปกชัดให้ opencode เป็นลูกน้องทำแทนด้วย API key ของคุณเอง | [![quota-saver](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/faizbenbenyapol/plugin-ai-final-boss/main/plugins/quota-saver/.claude-plugin/plugin.json&query=%24.version&label=&prefix=v&color=b45309)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=quota-saver&expanded=true) |
| 04 | **[no-goldfish-memory](plugins/no-goldfish-memory)** | เลิกมีความจำปลาทอง AI จดสถานะงาน ภาพรวมระบบ การบ้าน และคู่มือส่งมอบลง Obsidian กลับมาวันไหนก็ไม่ต้องถามซ้ำ (ถ้าไม่ได้ใช้ Obsidian ไม่ต้องลง) | [![no-goldfish-memory](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/faizbenbenyapol/plugin-ai-final-boss/main/plugins/no-goldfish-memory/.claude-plugin/plugin.json&query=%24.version&label=&prefix=v&color=7c3aed)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=no-goldfish-memory&expanded=true) |
| 05 | **[thai-comment-police](plugins/thai-comment-police)** | ตำรวจคอมเมนต์ไทย Claude ต้องใส่คอมเมนต์ภาษาไทยให้คลาสและฟังก์ชันที่อ่านชื่อแล้วยังไม่รู้เรื่อง และห้ามแถมฟีเจอร์ ไฟล์ หรือ dependency ที่ไม่ได้ขอ | [![thai-comment-police](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/faizbenbenyapol/plugin-ai-final-boss/main/plugins/thai-comment-police/.claude-plugin/plugin.json&query=%24.version&label=&prefix=v&color=0f766e)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=thai-comment-police&expanded=true) |

กดชื่อปลั๊กอินเพื่ออ่านรายละเอียด คำสั่ง และประวัติการเปลี่ยนของตัวนั้น

## ติดตั้ง

**Claude Code** เพิ่ม marketplace ครั้งเดียว แล้วเลือกติดตั้งเฉพาะตัวที่อยากได้

```bash
claude plugin marketplace add faizbenbenyapol/plugin-ai-final-boss

claude plugin install agentic-engineering@ai-final-boss
claude plugin install plugin-kill-generic-ui@ai-final-boss
claude plugin install quota-saver@ai-final-boss
claude plugin install no-goldfish-memory@ai-final-boss
claude plugin install thai-comment-police@ai-final-boss
```

หรือพิมพ์ใน session: `/plugin marketplace add faizbenbenyapol/plugin-ai-final-boss` แล้วเลือกจากเมนู `/plugin`

**แอป Claude (desktop)** ดาวน์โหลดไฟล์ `<ปลั๊กอิน>-vX.Y.Z.plugin` ของตัวที่ต้องการจากหน้า [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases) แล้วเปิดไฟล์ในแอป

**อัปเดต** `claude plugin marketplace update ai-final-boss` ดึงรายชื่อล่าสุด แล้ว `claude plugin update <ปลั๊กอิน>@ai-final-boss` อัปเดตตัวที่ติดตั้งไว้

**ลองจากโฟลเดอร์ในเครื่อง** `claude --plugin-dir ./plugins/<ปลั๊กอิน>`

## ใช้ด้วยกัน

ทุกตัวใช้เดี่ยวได้ แต่ถ้าติดตั้งคู่กับ agentic-engineering จะต่อกันเองโดยไม่ต้องตั้งค่า

```mermaid
flowchart LR
    AE[agentic-engineering<br/>ตัวหลัก]
    UI[plugin-kill-generic-ui]
    QS[quota-saver]
    GM[no-goldfish-memory]
    AE -- งาน UI --> UI
    AE -- งานโค้ดที่สเปกชัด --> QS
    AE -- จบทุก slice / พักงาน / ส่งมอบ --> GM
```

- **งาน UI** agentic-engineering ส่งต่อแนวทางออกแบบให้ plugin-kill-generic-ui
- **งานที่ส่งลูกน้องได้** เช่นเขียนเทสตามสเปก หรือ boilerplate ส่งให้ quota-saver ทำด้วย opencode ส่วนการรีวิวยังเป็น Claude เสมอ
- **ความจำข้ามวัน** ทุกครั้งที่จบ slice พักงาน หรือส่งมอบ no-goldfish-memory จดลง vault ของ Obsidian ให้คุณเปิดอ่านเอง

## โครงสร้าง repo

```
plugin-ai-final-boss/
├── .claude-plugin/
│   └── marketplace.json        รายชื่อปลั๊กอินทั้งหมด (marketplace ชื่อ ai-final-boss)
├── plugins/
│   ├── agentic-engineering/    หนึ่งโฟลเดอร์ต่อหนึ่งปลั๊กอิน
│   ├── plugin-kill-generic-ui/
│   ├── quota-saver/
│   ├── no-goldfish-memory/
│   └── thai-comment-police/
│       ├── .claude-plugin/plugin.json   ชื่อและเวอร์ชันของปลั๊กอินตัวนี้
│       ├── skills/ hooks/ agents/       ของที่ปลั๊กอินใช้ตอนทำงาน
│       └── README.md                    คู่มือและประวัติการเปลี่ยน
├── scripts/                    check, build-plugin, release-notes, new-plugin
└── .github/workflows/          check (ทุก PR) และ release (หลัง merge)
```

## เวอร์ชันและ release

ปลั๊กอินแต่ละตัวมีเวอร์ชันของตัวเองตาม [Semantic Versioning](https://semver.org) และออก release แยกกัน

- **tag** เป็นรูป `<ปลั๊กอิน>-vX.Y.Z` เช่น `agentic-engineering-v0.19.1`
- **release** ทุกเวอร์ชันมี GitHub Release พร้อมโน้ตและไฟล์ `.plugin` สำหรับแอป Claude ดูเฉพาะตัวที่สนใจได้ด้วยการค้นชื่อในหน้า [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases)
- **อัตโนมัติ** ขยับ `version` ใน `plugin.json` เขียนโน้ต แล้ว merge เข้า `main` workflow `release` ออก tag และ release ให้เอง
- **ประวัติเดิม** ย้ายมาจาก repo เดิมของแต่ละตัวพร้อมประวัติ commit ครบ tag ของเวอร์ชันเก่าเปลี่ยนชื่อเป็นรูปเดียวกัน

## เพิ่มปลั๊กอินหรือออกเวอร์ชันใหม่

ดู [CONTRIBUTING.md](CONTRIBUTING.md) สั้น ๆ คือ `scripts/new-plugin.sh <ชื่อ> "<คำอธิบาย>"` สร้างโครงให้ แล้ว `scripts/check.sh` ตรวจกฎก่อนเปิด PR

---

## English

**Trust me bro, I'm the final boss.** All of my Claude Code plugins in one marketplace. Install only the ones you want.

| Plugin | What it does |
| --- | --- |
| [agentic-engineering](plugins/agentic-engineering) (flagship) | Evidence-based coding workflow across the SDLC. Agrees on the spec first, asks instead of guessing, verifies on the real thing, saves Claude Pro quota, and teaches you as it goes. |
| [plugin-kill-generic-ui](plugins/plugin-kill-generic-ui) | Designs or cleans up UX/UI so it has its own identity instead of looking AI-generated. |
| [quota-saver](plugins/quota-saver) | Saves Claude quota: Claude leads, opencode does well-specified coding tasks on your own API key. |
| [no-goldfish-memory](plugins/no-goldfish-memory) | Cures goldfish memory: the AI keeps project status, system overview, and handoff notes in Obsidian so you never ask twice. |
| [thai-comment-police](plugins/thai-comment-police) | Comment police: Claude writes Thai comments only where code needs explaining, and never adds features, files, or dependencies you did not ask for. |

```bash
claude plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
claude plugin install agentic-engineering@ai-final-boss
```

Each plugin is versioned independently with tags like `agentic-engineering-v0.19.1`. Every release ships a `.plugin` file for the Claude desktop app. The plugins are written for Thai-speaking users.

## License

[MIT](LICENSE). Some plugins include third-party material under its own license, listed in that plugin's folder (see `plugins/plugin-kill-generic-ui/skills/plugin-kill-generic-ui/licenses/`).
