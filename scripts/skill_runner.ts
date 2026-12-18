import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
