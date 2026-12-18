# Running High-Trust 1:1 Meetings Focused on Growth and Blockers (Tổ chức họp 1:1 tin cậy cao tập trung vào phát triển và gỡ vướng)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-one-on-one-coaching-cadence` | **License:** MIT

- **EN:** Structures recurring manager-report 1:1 meetings using shared agendas, coaching questions, blocker removal, and career development check-ins instead of status updates.
- **VI:** **Tổ chức họp 1:1 tin cậy cao tập trung vào phát triển và gỡ vướng** - Cấu trúc các buổi họp 1:1 định kỳ giữa quản lý và nhân viên bằng agenda dùng chung, câu hỏi khai vấn, tháo gỡ rào cản và định hướng nghề nghiệp thay vì báo cáo tiến độ.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Running High-Trust 1:1 Meetings Focused on Growth and Blockers** (**Tổ chức họp 1:1 tin cậy cao tập trung vào phát triển và gỡ vướng**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Recurring 1:1s have devolved into boring project status readouts that could have been an async Slack message.
- A manager is scaling their team (5-8+ direct reports) and needs a sustainable, high-impact 1:1 system.
- Rebuilding psychological safety and career momentum with a disengaged or overwhelmed teammate.

**Sample Prompts (EN / VI):**
- *"Use `prj-one-on-one-coaching-cadence` to execute Running High-Trust 1:1 Meetings Focused on Growth and Blockers for my current project."*
- *"Áp dụng skill `prj-one-on-one-coaching-cadence` (Tổ chức họp 1:1 tin cậy cao tập trung vào phát triển và gỡ vướng) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Running High-Trust 1:1 Meetings Focused on Growth and Blockers."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- The 1:1 belongs to the direct report: they own the agenda, while the manager brings coaching, context, and blocker removal.
- Never use 1:1 time for routine task status that belongs in the project tracker or async standup.
- Separate tactical weekly check-ins from dedicated monthly career growth conversations so development never gets crowded out.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Cadence & Duration** | Weekly or biweekly schedule (typically 30-45 minutes) and timezone fit. |
| **Direct Report Context** | Role level, tenure, current workload, and stated career goals. |
| **Shared Doc Tool** | Where the running 1:1 agenda and action items will live. |
| **Current Friction** | Whether meetings feel rushed, status-heavy, or awkward. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Cadence & Duration": "<Weekly or biweekly schedule (typically 30-45 min>",
  "Direct Report Context": "<Role level, tenure, current workload, and stated>",
  "Shared Doc Tool": "<Where the running 1:1 agenda and action items wi>",
  "Current Friction": "<Whether meetings feel rushed, status-heavy, or a>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Establish a Shared Running Agenda Document
  - Create a single chronological doc shared between manager and report with sections for Topics, Blockers, Feedback, and Action Items.
  - Set a norm that the direct report adds 2-3 topics at least 4 hours before the meeting.

### Step 2: Structure the 30-Minute Weekly Flow
  - Allocate 5 min for pulse check/energy, 15 min for the direct report's agenda and blockers, 5 min for manager context/feedback, and 5 min for action items.
  - Move any pure status updates to async before the call starts.

### Step 3: Use High-Leverage Coaching Prompts
  - Ask open diagnostic questions: 'Where are you feeling stuck or slowed down?', 'What decision are you wrestling with?', 'What am I doing that helps or hinders you?'
  - Listen 70% of the time and resist jumping straight to solving the problem for them.

### Step 4: Dedicate Every 4th 1:1 to Career Growth
  - Reserve one session per month strictly for skill development, stretch opportunities, and career trajectory.
  - Track 1-2 concrete growth experiments per quarter in the shared doc.

### Step 5: Protect the Cadence and Close the Loop
  - Never cancel a 1:1 outright; reschedule within the same week if a conflict arises.
  - Review open action items from the previous session at the start or end of each call.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Talk-Time Ratio: Direct Report ~60-70%, Manager ~30-40%.
- Agenda Ownership Rule: 0% status reporting; 100% blockers, decisions, feedback, and growth.
- Cancellation Rule: managers may reschedule a 1:1, never silently skip it.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Turning the 1:1 into a mini status meeting because neither party prepared an agenda.
- [!] Canceling 1:1s repeatedly during crunch periods, which signals that people matter less than tasks.
- [!] Saving critical performance feedback for the annual review instead of addressing it live in 1:1s.

### Verification Checklist
- [ ] Shared 1:1 Running Agenda template with pre-meeting prep prompt.
- [ ] Time-boxed 30-minute meeting structure.
- [ ] Library of 10+ coaching and upward-feedback questions.
- [ ] Monthly Career Growth 1:1 check-in template.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-one-on-one-coaching-cadence.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-one-on-one-coaching-cadence` (Windows) or `~/.gemini/config/plugins/prj-one-on-one-coaching-cadence` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-one-on-one-coaching-cadence/` into `.agents/skills/prj-one-on-one-coaching-cadence` or `.claude/skills/prj-one-on-one-coaching-cadence`.

### Repository Layout / Cấu trúc tệp
```text
prj-one-on-one-coaching-cadence/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-one-on-one-coaching-cadence/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
