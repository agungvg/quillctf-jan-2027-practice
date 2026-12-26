# Cheat-sheet — one-bug, one-number methodology

QuillCTF format (verified on the official page, 26 Dec 2026): each contract
does one small job, its comments state what should happen, exactly one bug
breaks that promise, and the answer is one number (e.g. max ETH extractable).
Your copy has your own amounts (player number), so compute, never copy.
20 tries per contract; unreadable answers don't burn a try. Any tool allowed,
AI included — but top 10 must explain every bug in their own words by 31 Jan,
so understand each solve before submitting the number.

## The 15-minute loop (per contract)

1. **Read the promise first.** Comments/NatSpec = the invariant. Write it in
   one line: "nobody can X", "only Y can Z", "every A is backed by B".
2. **Map value flow.** Where does ETH/token enter, sit, leave? Who can call
   each exit? What state gates each exit?
3. **Map authority.** Every state variable that decides money: who can write
   it, through which functions, with what checks? Missing check = candidate.
4. **Diff promise vs code.** The bug is the single place code diverges from
   the comment. If you find two, one is intended behaviour — re-read.
5. **Compute the max, exactly.** Answer is usually a maximum, not "some".
   Check caps: balance, percentage left behind (warm-up left 1/10), rounding
   direction, whether repeating the attack pays more or less (geometric
   series vs one-shot). Watch units: wei vs ether, whole tokens vs 18dp.
6. **Prove it in Foundry before burning a try.** Reproduce with your player
   amounts, assert the exact final balance. If the test asserts it, the
   number is right. Only then submit.
7. **Log it.** One line per contract: bug class, line, attack steps, number,
   formula. This log becomes the top-10 write-up (due 31 Jan) verbatim.

## Bug-class checklist (scan in this order)

| # | Class | Tell |
|---|-------|------|
| 1 | Access control | setter/init/handOver with no `msg.sender` check (warm-up bug; 26 of QuillAudits' 318 High/Critical findings) |
| 2 | Reentrancy | external call before state update; `receive()` can re-enter; also read-only (price read during callback) |
| 3 | Accounting / rounding | shares priced on live balance, donation moves price, first-depositor inflation, division truncates toward attacker |
| 4 | Oracle manipulation | spot price from pool reserves/balances, no TWAP; swap or donate, borrow, unwind |
| 5 | Signature flaws | no nonce (replay), no domain/chainId, `ecrecover` returns `address(0)`, malleable `s` |
| 6 | Delegatecall / proxy | unprotected fallback, storage-layout collision, logic contract initialisable |
| 7 | Weak randomness | `blockhash`, `block.timestamp`, `prevrandao` computable in the same tx by a helper contract |
| 8 | Token quirks | fee-on-transfer, rebasing, no-return-value, ERC777 hooks: credited amount ≠ received amount |
| 9 | Flash-loan power | voting/quorum/price read from current balance, no snapshot or lock |
| 10 | Encoding collisions | `abi.encodePacked` with two variable-length fields; hash key ≠ claimed-flag key |
| + | tx.origin auth, unchecked call return, selfdestruct force-feed, array-length underflow (pre-0.8), approval race, front-running a claim, `msg.value` reused in a loop (multicall/batch) |

## Number traps

- **Repeatability:** can the attack loop? If each pass leaves a fraction,
  the max is the first pass or the series limit — decide which the question
  asks ("largest single payment" vs "largest total").
- **Your own money counts:** profit = final − start. Deposit-then-drain
  answers include your deposit if the question asks total taken.
- **Caps bind:** pool balance, borrow cap, percentage, integer division
  floor. The max is often a cap, not the formula result.
- **Player-number amounts:** amounts are personalised. Recompute with your
  numbers; keep the formula, swap the inputs.
- **Tries are cheap but not free:** 20 tries, ties broken by who got there
  first. A Foundry proof first, submit once, move on. Speed matters only
  after correctness.

## Practice set map (this repo)

1 Reentrancy · 2 Unprotected initialize · 3 Share inflation (rounding) ·
4 Spot-oracle manipulation · 5 Signature replay · 6 Delegatecall takeover ·
7 Predictable randomness · 8 Fee-on-transfer accounting ·
9 Flash-loan governance · 10 encodePacked collision.
Contracts 1–5 mirror the 100-point half, 6–10 the 200-point half.
Solutions are kept separate in `solutions/SOLUTIONS.md` — cold attempt first.
