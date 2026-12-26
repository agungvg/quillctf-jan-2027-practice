# Timebox plan — QuillCTF January 2027 (all times WIB, UTC+7)

Official schedule (shield.quillaudits.com/ctf, verified 26 Dec 2026; page
states Dubai time, converted here): contracts 1–5 open Sat 16 Jan 09:30
Dubai = **12:30 WIB**; contracts 6–10 open Sat 23 Jan **12:30 WIB**; points
close Thu 28 Jan 22:30 Dubai = **Fri 29 Jan 01:30 WIB**. Top-10 write-ups
due 31 Jan, winners 3 Feb, prizes paid by 28 Feb (stablecoin; wallet address
by 17 Feb). Prizes $100/$75/$50/$25; top 5 get a paid-internship interview
(remote, up to 3 places, up to $300/mo). Solo, one account, any tool incl.
AI, no sharing answers/scripts/write-ups until the contest ends.

## Before 16 Jan (prep, ~3 sessions)

- [ ] Lyso tap: create free QuillShield account (email only, no wallet).
      NOT done by agent — registration needs his tap.
- [ ] Session 1 (60–90 min): practice 1–5 cold, 15 min each, score on the
      tracker page. Then read solutions, re-derive each number by formula.
- [ ] Session 2 (60–90 min): practice 6–10 cold, 20 min each.
- [ ] Session 3 (30 min): warm-up contract on the official page + set up
      Foundry scratch project with the cheat-sheet loop ready to paste.
- [ ] Confirm player name choice for 16 Jan (name + rank + points are public).

## Wave 1 — Sat 16 Jan, from 12:30 WIB (contracts 1–5, 100 pts each)

Ties break by who reached the points first, so wave-1 speed has real value.

| Block | Plan |
|-------|------|
| 12:30–12:40 | Log in, pick player name, note player number, save all 5 contracts + questions locally |
| 12:40–14:10 | Sprint: 15–18 min per contract, easiest-looking first. Read promise → bug → formula → Foundry proof → submit → log one line |
| 14:10–14:30 | Break. Re-check any unsolved with the bug-class checklist top-down |
| 14:30–16:00 | Second pass on unsolved; use tries only for near-miss numbers (unit/rounding variants), never blind guessing |
| Evening | Stop. Write the 5 one-line logs into write-up draft form while fresh |

Goal: 500/500 on day 1. If stuck >45 min on one contract, park it — the
window is 12 days, wave 2 is worth double.

## Between waves — 17–22 Jan (light)

- 20 min/day max: revisit parked wave-1 contracts, re-run practice 6–10
  formulas from memory. No sharing anything (rule 7).
- Prepare write-up skeleton (`SUBMISSION-DRAFT.md`) so 31 Jan is fill-in.

## Wave 2 — Sat 23 Jan, from 12:30 WIB (contracts 6–10, 200 pts each)

This half decides the ranking (1,000 of 1,500 points).

| Block | Plan |
|-------|------|
| 12:30–12:40 | Save all 5 contracts + questions, rank by familiarity of bug class |
| 12:40–15:40 | Deep pass: 30–36 min per contract, Foundry proof mandatory before submit (numbers here are trickier: caps, series, units) |
| 15:40–16:10 | Break, checklist re-scan on unsolved |
| 16:10–18:00 | Second pass; park anything still stuck, note exact blocker |
| 24–27 Jan | One focused session per parked contract; fresh eyes beat marathon |
| 28 Jan evening | Final check before 01:30 WIB close: every solved number submitted, tries not wasted |

## After the close

- 29 Jan: top-10 email arrives if qualified. Write-up due **31 Jan** —
  expand the per-contract log lines, own words, bug + how the number was
  derived. Anyone who can't explain is removed from the table.
- 3 Feb: winners named. If top 4: reply with stablecoin wallet address by
  17 Feb (never a private key/seed — they never ask). Paid by 28 Feb.
- If top 5: internship interview prep — bring the write-up and this repo.

## Hard rules reminder

One person, one account, play alone. Attack only the given contracts, never
the website/servers/other players. No sharing answers, scripts or write-ups
until after 28 Jan. This prep repo contains only original practice contracts
written before the event — nothing from the live contest goes in it.
