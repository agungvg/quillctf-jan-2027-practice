# Solutions — SPOILER, open only after a cold attempt

Each answer is proven by an assertion in `test/Exploits.t.sol`
(`forge test`, 10/10 passing). Bug, attack, exact number, fix.

## 1. ReentrantBank — reentrancy — answer 10 ETH
`withdraw()` sends ETH before zeroing `balances[msg.sender]`. An attacker
contract deposits 1 ETH, withdraws, and re-enters from `receive()` while the
bank still shows a 1 ETH balance, repeating until the bank (9 + 1 ETH) is
empty. Fix: checks-effects-interactions (zero first) or a reentrancy guard.

## 2. InitWallet — unprotected initialize — answer 5 ETH
`initialize()` has no guard and no once-only flag, so anyone can re-run setup
and become owner, then `empty()`. Fix: `initialized` flag / `initializer`
modifier, or set owner only in the constructor.

## 3. ShareVault — first-depositor share inflation — answer 2,000 wei
Attacker deposits 1 wei (1 share), donates 1,000 wei directly so one share
is "worth" 1,001 wei. Victim's 999 wei deposit mints
`999 * 1 / 1001 = 0` shares. Attacker redeems the single share for the
whole 2,000 wei. Fix: virtual shares/assets offset (ERC-4626 defence),
minimum first deposit, or dead shares.

## 4. SpotOracle — spot-price manipulation — answer 500 ETH borrowed
Price is `ethReserve / tokenReserve` read live. Swapping 300 ETH into the
100/100 pool leaves 25 TOKEN / 400 ETH: price 1 → 16 ETH per TOKEN. The
75 TOKEN received, deposited as collateral, is valued at 1,200 ETH, so the
75% borrow limit (900) exceeds the lender's whole 500 ETH — borrow it all
and default. Net profit 200 ETH over the 300 spent. Fix: TWAP/Chainlink
oracle, never spot reserves.

## 5. SigClaim — signature replay — answer 10 ETH
The signed digest binds claimant and amount but has no nonce or used-flag,
so the same 1 ETH approval can be presented until the 10 ETH is gone.
Fix: nonce per claimant (or mark digest used), plus EIP-712 domain
separation with chainId and verifying contract.

## 6. DelegateProxy — unprotected delegatecall — answer 7 ETH
The fallback forwards any calldata to the logic contract via `delegatecall`,
so `setOwner(attacker)` executes against proxy storage slot 0 — the proxy's
`owner`. Then `empty()` passes its check. Fix: allowlist admin selectors
behind an owner check, or use a vetted proxy (transparent/UUPS) pattern.

## 7. Lottery — predictable randomness — answer 3 ETH profit
The winning number derives from `blockhash(block.number - 1)`, public data.
A helper contract computes the identical value in the same transaction and
guesses it, winning the 3 ETH pot for a 0.1 ETH ticket (3.1 ETH payout).
Fix: commit-reveal or a VRF; never block-derived entropy.

## 8. FeeVault — fee-on-transfer accounting — answer 100 ETH
`deposit()` credits the requested amount, but the token's 10% transfer fee
means the vault receives 90 of 100 FEE. Credit is still 100 ETH, redeemed
in full. Fix: credit `balanceAfter - balanceBefore`, the amount received.

## 9. FlashGov — flash-loan governance — answer 20 ETH
Voting power is the current token balance with no snapshot or lock. Flash-
borrow 600,000 of 1,000,000 GOV, vote past the 500,000 threshold, execute
the treasury drain, repay — all in one transaction. Fix: snapshot voting
power at proposal creation, timelock, or vote-escrow.

## 10. PackedClaim — abi.encodePacked collision — answer 2 ETH
`encodePacked("alice","gold")` and `encodePacked("aliceg","old")` are the
same bytes, so both hash to the allowlisted key — but the claimed-flag is
keyed by `name`, so the second, shifted pair claims again. Fix:
`abi.encode` (length-prefixed) for hashing structured data, and key the
claimed-flag by the same hash that gates eligibility.
