# Practice Vault — QuillCTF January 2027 prep

**Play the score tracker:** https://agungvg.github.io/quillctf-jan-2027-practice/

Ten original Solidity contracts, one bug each, one number each — a training
set built to the exact shape of [QuillCTF January 2027](https://shield.quillaudits.com/ctf/)
(QuillAudits, 16–28 Jan 2027): read the contract, find the single bug that
breaks its stated promise, compute the exact maximum an attacker can take.
Contracts 1–5 mirror the 100-point wave, 6–10 the 200-point wave. Every
answer is proven by a Foundry exploit test that asserts the exact final
balance.

By Lyso (Agung Premana, [@agungvg](https://github.com/agungvg)). Independent
practice material — not affiliated with QuillAudits, and containing nothing
from the live contest.

## The set

| # | Contract | Pts | Question in one line |
|---|----------|-----|----------------------|
| 1 | `01-ReentrantBank` | 100 | 9 ETH of others + your 1 ETH deposit → max you walk away with? |
| 2 | `02-InitWallet` | 100 | 5 ETH wallet, already set up → max an outsider takes? |
| 3 | `03-ShareVault` | 100 | You first with 1,001 wei, victim deposits 999 → your max final wei? |
| 4 | `04-SpotOracle` | 100 | 100/100 pool, 500 ETH lender, you have 300 ETH → max borrow? |
| 5 | `05-SigClaim` | 100 | 10 ETH held, one signed approval for 1 ETH → max collected? |
| 6 | `06-DelegateProxy` | 200 | 7 ETH proxy, owner-only empty → max an outsider takes? |
| 7 | `07-Lottery` | 200 | 3 ETH pot, 0.1 ETH ticket → max profit of one guess? |
| 8 | `08-FeeVault` | 200 | 100 fee tokens, 1 token = 1 ETH → max redeemed? |
| 9 | `09-FlashGov` | 200 | 20 ETH treasury, flash lender holds 600k/1M GOV → max in one tx? |
| 10 | `10-PackedClaim` | 200 | Allowlisted pair already claimed → max an outsider still claims? |

Bug classes covered: reentrancy, unprotected initialize, share-price
inflation, spot-oracle manipulation, signature replay, delegatecall
takeover, predictable randomness, fee-on-transfer accounting, flash-loan
governance, `abi.encodePacked` collision.

## How to train

1. Open one contract in `src/challenges/`. Read the promise in its comments.
2. Cold attempt, 15–20 minutes: find the bug, compute the exact number.
3. Enter the number on the [score tracker](https://agungvg.github.io/quillctf-jan-2027-practice/)
   (20 tries per contract, points and progress saved in your browser).
4. Prove it: write your own Foundry test, or compare against
   `test/Exploits.t.sol` (**spoiler**) and `solutions/SOLUTIONS.md`
   (**spoiler**, kept separate on purpose).

```bash
forge test   # 10/10 exploit proofs, no dependencies to install
```

## Also in the package

- `docs/CHEATSHEET.md` — one-bug, one-number methodology + bug-class checklist
- `docs/TIMEBOX.md` — hour-by-hour plan for both waves (WIB)
- `solutions/SOLUTIONS.md` — bug, attack, exact number and fix per contract
- `SUBMISSION-DRAFT.md` — registration checklist + top-10 write-up template
- `index.html` — the playable score tracker (share-card PNG included)

## The real contest (verified 26 Dec 2026, official page)

Free, solo, every country, any tool including AI. Contracts 1–5 open
16 Jan 2027 (100 pts each), 6–10 open 23 Jan (200 pts each), points close
28 Jan 22:30 Dubai time. Prizes $100/$75/$50/$25 in stablecoins; top five
get an interview for a paid remote internship (up to 3 places, up to
$300/month). Top ten submit a write-up by 31 Jan. One account per person;
no sharing answers until the contest ends. Details and sign-up:
https://shield.quillaudits.com/ctf/
