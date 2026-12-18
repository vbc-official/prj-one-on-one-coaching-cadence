<#
.SYNOPSIS
PowerShell runner for standalone skill repository prj-one-on-one-coaching-cadence.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/prj-one-on-one-coaching-cadence'
)

$ErrorActionPreference = 'Stop'
$SkillId = '435'
$SkillSlug = 'prj-one-on-one-coaching-cadence'
$RepoUrl = 'https://github.com/vbc-official/prj-one-on-one-coaching-cadence.git'

$RequiredInputs = @(
    @{ Field = 'Cadence & Duration'; Detail = 'Weekly or biweekly schedule (typically 30-45 minutes) and timezone fit.' },
    @{ Field = 'Direct Report Context'; Detail = 'Role level, tenure, current workload, and stated career goals.' },
    @{ Field = 'Shared Doc Tool'; Detail = 'Where the running 1:1 agenda and action items will live.' },
    @{ Field = 'Current Friction'; Detail = 'Whether meetings feel rushed, status-heavy, or awkward.' }
)
$Checklist = @(
    'Shared 1:1 Running Agenda template with pre-meeting prep prompt.',
    'Time-boxed 30-minute meeting structure.',
    'Library of 10+ coaching and upward-feedback questions.',
    'Monthly Career Growth 1:1 check-in template.'
)

$WorkflowSteps = @(
    @{ Step = 'Establish a Shared Running Agenda Document'; Actions = @('Create a single chronological doc shared between manager and report with sections for Topics, Blockers, Feedback, and Action Items.', 'Set a norm that the direct report adds 2-3 topics at least 4 hours before the meeting.') },
    @{ Step = 'Structure the 30-Minute Weekly Flow'; Actions = @('Allocate 5 min for pulse check/energy, 15 min for the direct report''s agenda and blockers, 5 min for manager context/feedback, and 5 min for action items.', 'Move any pure status updates to async before the call starts.') },
    @{ Step = 'Use High-Leverage Coaching Prompts'; Actions = @('Ask open diagnostic questions: ''Where are you feeling stuck or slowed down?'', ''What decision are you wrestling with?'', ''What am I doing that helps or hinders you?''', 'Listen 70% of the time and resist jumping straight to solving the problem for them.') },
    @{ Step = 'Dedicate Every 4th 1:1 to Career Growth'; Actions = @('Reserve one session per month strictly for skill development, stretch opportunities, and career trajectory.', 'Track 1-2 concrete growth experiments per quarter in the shared doc.') },
    @{ Step = 'Protect the Cadence and Close the Loop'; Actions = @('Never cancel a 1:1 outright; reschedule within the same week if a conflict arises.', 'Review open action items from the previous session at the start or end of each call.') }
)
$Rules = @(
    'Talk-Time Ratio: Direct Report ~60-70%, Manager ~30-40%.',
    'Agenda Ownership Rule: 0% status reporting; 100% blockers, decisions, feedback, and growth.',
    'Cancellation Rule: managers may reschedule a 1:1, never silently skip it.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Running High-Trust 1:1 Meetings Focused on Growth and Blockers'
            Category = 'Operations, Projects & Leadership'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
