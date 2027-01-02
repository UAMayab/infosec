# Course Policies — Cybersecurity, Spring 2027

Anahuac Mayab University · Information Technology and Digital Business Engineering
Semester: January 11 – May 7, 2027 · Professor Miguel A. Guirao Aguilera

This page collects every course policy in one place. The grading scheme, schedule and workshops are in the [course README](README.md). If a university regulation and this page disagree, the university regulation applies.

## Contents

- [Ethical and legal use](#ethical-and-legal-use)
- [Academic integrity](#academic-integrity)
- [How to use AI in this class](#how-to-use-ai-in-this-class)
- [Deadlines, absences, attendance and appointments](#deadlines-absences-attendance-and-appointments)
- [Assessments and teams](#assessments-and-teams)
- [Required setup](#required-setup)

---

## Ethical and legal use

You are learning skills that are a crime when used without permission. Accessing, scanning or attacking a computer system that is not yours and that you are not authorized to test is illegal in Mexico and in almost every other country, even if "you were only curious" and even if you cause no damage. What separates a penetration tester from a criminal is **written authorization and a defined scope**. In this course:

- **Attack only your own lab.** Every scan, exploit, capture or crack targets only the virtual machines you build or receive for this course, inside your own lab environment. Never aim a tool at the university network, a classmate's computer, a website, or any address on the internet that this course did not give you.
- **No real-world harm.** Do not use course tools or malware samples against real people or organizations, and do not release anything you build here outside your lab.
- **Stay in scope in exams and CTFs.** A target list is a boundary. Anything not on it is off limits, even if it is reachable.
- **Protect what you find.** If you ever come across real credentials, personal data or a real vulnerability while working, stop, do not use it, and tell me. Report it, never exploit it.
- **Break the rule, fail the item.** Testing a system outside the course scope scores 0 for that item and is reported under the university's regulations.

## Academic integrity

Your work is yours, and you must be able to prove it live. Besides the token and AI rules above:

- **Do not share tokens, session logs, reports, flags or exam environments**, inside or outside your team, and do not use anyone else's.
- **Do not fabricate evidence.** A screenshot, log or token that was edited, copied or produced without really doing the work is fabrication.
- **Cite your sources.** Text, code, commands or payloads taken from a book, a website or an AI must be named as such in your report.
- **Consequence.** Sharing, copying or fabricating scores 0 for the whole item for everyone involved, and the case is reported under the university's regulations. The live checks (micro-checks, exam questions, defenses) exist so that honest work is easy to show and dishonest work is easy to see.

## How to use AI in this class

Think of AI as a co-pilot, never the pilot. Use it the way you would use a good teaching assistant: to explain a concept in different words, to suggest what to try next when you are stuck, to help you read an error message, to quiz you before an exam, and to challenge your reasoning. Do not use it to do the work for you. Pasting a task into an AI and submitting what comes back, or running commands you could not explain, is autopilot, and it leaves you with a grade but no skill. A simple test before you submit anything: can you explain every line of it to me, live, in your own terminal, without the AI? If not, you are not done. AI also gets security wrong with total confidence, with invented flags, outdated syntax and missing countermeasures, so treat every answer as a claim to test in your own lab, never as a fact. Tell me how you used it: every lab report includes a **Critique the AI** section (find two mistakes or missing countermeasures in an AI answer and prove one in your lab) and ends with a short AI-use note on what you asked, what you verified, and what the AI got wrong. In this class that is not a confession, it is part of the skill. The course is built so that the work only counts if you can do it and explain it yourself: personal lab tokens, random checks in class, and live practicals.

## Deadlines, absences, attendance and appointments

- **Lab deadline.** Labs are due on **Sundays at 23:59** (Mérida time). Brightspace shows the exact date of each lab.
- **No late submissions.** A deadline is final.
- **No re-submissions.** Your first submission is the one that is graded.
- **Absent = 0.** If you are absent for a live quiz, a micro-check call, an exam or a defense, you get a 0 for it.
- **Justified absences.** If your absence is justified under the university policy, you get a new opportunity for the missed item, following the university's procedure and documentation requirements.
- **Attendance.** Attendance is taken **at the end of each class**, so stay until the end. The class is delivered online: join with the meeting link in Brightspace, from your section's classroom or from anywhere else. Attendance follows the Anáhuac Mayab university regulations. Live activities (quizzes, micro-checks, exams, defenses) cannot be made up outside the rule above, so being in class is part of your grade.
- **Camera on.** Keep your camera on in every class, wherever you join from.
- **Grade questions.** If you think an item was graded wrongly, email me within **5 days** of receiving the grade, say which item and which rubric line you dispute, and attach your evidence (report, token, session log). Grades are not discussed in class or in the corridors, and a question is not a negotiation: it is a review of your evidence against the rubric. Formal appeals follow the university procedure.
- **Appointments.** Office hours are by appointment only. Email miguel.guirao@anahuac.mx with the subject "Cybersecurity – appointment", your name, your team, and what you want to talk about. For lab problems, include the command you ran and the exact error message. I answer within 2 working days.

## Assessments and teams

How each graded piece works (labs, micro-checks, weekly quizzes, exams) and how teams work are described in the [Grading section of the README](README.md#grading), together with the weights and points.

## Required setup

Your computer must run **Ubuntu Linux or Kali Linux** as the host operating system. Labs run in virtual environments on that host, and no lab is graded on any other setup. Requirements and instructions: [Create/Update your Lab Environment](lab_environment/README.md).
