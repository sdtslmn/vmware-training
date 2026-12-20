# Exam preparation

This section helps you prepare for the VMware Certified Professional exams on VCF. It teaches the skills behind the exams and gives you a plan, checklists and self-check questions. It does not contain real exam questions, and it never will.

!!! note "Check the official exam guide first"
    Exam codes, objectives, question counts, passing scores and prices change. Download the current exam guide from the Broadcom site before you start, and treat it as the source of truth. At the time of writing the codes were 2V0-17.25 (VCP-VCF Administrator) and 2V0-13.25 (VCP-VCF Architect).

## Which exam

| Exam | For | Focus |
|---|---|---|
| VCP-VCF Administrator | Admins who run the platform | Install, configure, operate, troubleshoot |
| VCP-VCF Architect | Designers and senior engineers | Requirements, design decisions, sizing, risk |

If you are new, start with the administrator exam. The architect exam assumes that you can already do everything in it.

## What is in this section

1. [Study plan](study-plan.md): a 10-week plan with weekly hours and outputs
2. [Administrator checklist](admin-checklist.md): skills to prove in your lab, mapped to this guide
3. [Architect checklist](architect-checklist.md): design skills mapped to the pro pages
4. [Self-check questions](self-check.md): original practice questions with answers and reasons
5. [Sample exam](sample-exam.md): 30 original questions in 60 minutes, with an [answer key](sample-exam-answers.md)
6. [Exam day](exam-day.md): booking, time use, and how to read questions

## The method in one paragraph

Take the official objective list, do each objective in a lab, and explain it in two sentences without notes. Where you cannot, read the official documentation for that item, then do it again. Reading alone does not pass these exams, because many questions describe a situation and ask what you would do.

## Where this guide helps most

```mermaid
flowchart LR
    G[Exam guide objectives] --> L[Lab each task]
    L --> S[Script it with PowerCLI]
    S --> Q[Self-check questions]
    Q --> W[Weak areas back to the docs]
    W --> L
```

Scripting a task is a good test: if you can do it by hand and with PowerCLI, you understand it.
