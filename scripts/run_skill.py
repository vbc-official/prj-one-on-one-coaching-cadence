#!/usr/bin/env python3
"""Python runner and input validator for prj-one-on-one-coaching-cadence."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "435",
  "slug": "prj-one-on-one-coaching-cadence",
  "title": "Running High-Trust 1:1 Meetings Focused on Growth and Blockers",
  "description": "Structures recurring manager-report 1:1 meetings using shared agendas, coaching questions, blocker removal, and career development check-ins instead of status updates.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Cadence & Duration",
      "detail": "Weekly or biweekly schedule (typically 30-45 minutes) and timezone fit."
    },
    {
      "field": "Direct Report Context",
      "detail": "Role level, tenure, current workload, and stated career goals."
    },
    {
      "field": "Shared Doc Tool",
      "detail": "Where the running 1:1 agenda and action items will live."
    },
    {
      "field": "Current Friction",
      "detail": "Whether meetings feel rushed, status-heavy, or awkward."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Establish a Shared Running Agenda Document",
      "actions": [
        "Create a single chronological doc shared between manager and report with sections for Topics, Blockers, Feedback, and Action Items.",
        "Set a norm that the direct report adds 2-3 topics at least 4 hours before the meeting."
      ]
    },
    {
      "stepTitle": "Structure the 30-Minute Weekly Flow",
      "actions": [
        "Allocate 5 min for pulse check/energy, 15 min for the direct report's agenda and blockers, 5 min for manager context/feedback, and 5 min for action items.",
        "Move any pure status updates to async before the call starts."
      ]
    },
    {
      "stepTitle": "Use High-Leverage Coaching Prompts",
      "actions": [
        "Ask open diagnostic questions: 'Where are you feeling stuck or slowed down?', 'What decision are you wrestling with?', 'What am I doing that helps or hinders you?'",
        "Listen 70% of the time and resist jumping straight to solving the problem for them."
      ]
    },
    {
      "stepTitle": "Dedicate Every 4th 1:1 to Career Growth",
      "actions": [
        "Reserve one session per month strictly for skill development, stretch opportunities, and career trajectory.",
        "Track 1-2 concrete growth experiments per quarter in the shared doc."
      ]
    },
    {
      "stepTitle": "Protect the Cadence and Close the Loop",
      "actions": [
        "Never cancel a 1:1 outright; reschedule within the same week if a conflict arises.",
        "Review open action items from the previous session at the start or end of each call."
      ]
    }
  ],
  "rules": [
    "Talk-Time Ratio: Direct Report ~60-70%, Manager ~30-40%.",
    "Agenda Ownership Rule: 0% status reporting; 100% blockers, decisions, feedback, and growth.",
    "Cancellation Rule: managers may reschedule a 1:1, never silently skip it."
  ],
  "pitfalls": [
    "Turning the 1:1 into a mini status meeting because neither party prepared an agenda.",
    "Canceling 1:1s repeatedly during crunch periods, which signals that people matter less than tasks.",
    "Saving critical performance feedback for the annual review instead of addressing it live in 1:1s."
  ],
  "checklist": [
    "Shared 1:1 Running Agenda template with pre-meeting prep prompt.",
    "Time-boxed 30-minute meeting structure.",
    "Library of 10+ coaching and upward-feedback questions.",
    "Monthly Career Growth 1:1 check-in template."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
