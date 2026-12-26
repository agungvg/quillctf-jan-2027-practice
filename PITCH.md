# Pitch — Practice Vault (QuillCTF Jan 2027 prep)

**One line:** I built the contest before the contest — 10 original one-bug
Solidity contracts in QuillCTF's exact format, every answer proven by a
Foundry exploit test, plus a playable score tracker.

**Why this shape:** QuillCTF January 2027 is 10 small contracts, one bug
each, one numerical answer each, 20 tries, personalised amounts. The skill
that wins is not "find a bug" but "compute the exact maximum and be able to
explain it" (top 10 write a write-up; anyone who can't explain is removed).
So the prep set trains exactly that: promise → bug → exact number → proof.

**What's in it:**
- 10 original contracts, 1–5 at 100-point difficulty, 6–10 at 200, covering
  reentrancy, unprotected initialize, share inflation, spot-oracle
  manipulation, signature replay, delegatecall takeover, predictable
  randomness, fee-on-transfer accounting, flash-loan governance and
  encodePacked collisions.
- Foundry exploit PoCs asserting each exact answer (`forge test`, 10/10,
  zero dependencies).
- Solutions kept in a separate folder so cold attempts stay honest.
- Methodology cheat-sheet (15-minute loop, bug-class checklist, number traps)
  and a WIB timebox plan for both waves.
- Playable score tracker: 20 tries per contract, 1,500-point scale,
  countdown to 16 Jan 12:30 WIB, downloadable share-card PNG, mobile-first.

**Fit:** smart-contract security is my lane — bug-bounty hunting with
runnable PoCs is my daily work. The contest is free, solo, open to every
country, AI tools explicitly allowed, and the top-five prize that matters
most is the paid-internship interview with the QuillAudits audit team
(remote, up to $300/month), on top of $250 in stablecoin prizes.

**Honest limits:** this is prep, not entry. Registration (free QuillShield
account, player name on 16 Jan) is a personal tap still to make. Nothing
from the live contest is in this repo, and per the rules nothing from the
live contest will be shared until it ends.
