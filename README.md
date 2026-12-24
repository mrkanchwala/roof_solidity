# ROOF Solidity

ROOF was formerly SAFU. Folder and package names in the code still say `safu`.

ROOF is a staking pool that pays people back when their crypto is stolen. A user stakes, names the wallet they want covered, and if that wallet is robbed the pool pays out by fixed rules in code, with no vote.

This repo is an early test version of that idea, written in Solidity with Foundry. Stakes are in ETH and earn Lido staking yield while they wait.

**The current, more advanced pools live in two other repos, and both are under a Hashlock security audit now:**

- [roof_multichain](https://github.com/mrkanchwala/roof_multichain): the Stellar pool (Soroban), with USDC stakes, rules set as settings, and Circle CCTP adapters so users on Ethereum and Solana can stake. Its rules: [docs/DESIGN.md](https://github.com/mrkanchwala/roof_multichain/blob/main/docs/DESIGN.md).
- [roof_solana](https://github.com/mrkanchwala/roof_solana): the Solana pool (Anchor), with USDC stakes and the same rules. Its rules: [How it works](https://github.com/mrkanchwala/roof_solana#how-it-works).

Those rules are the standard. Where this test version differs from them, the newer pools win.

## How this version works

1. **Stake:** anyone can stake between 0.01 and 0.75 ETH. The pool wraps it into wstETH through Lido, so the stake earns yield.
2. **Cover:** each stake covers one wallet. A covered wallet can be paid up to 15x, 10x or 5x its stake, depending on its tier.
3. **Wait:** a stake has to be 90 days old before a claim on it can be paid.
4. **Claim:** each claim carries a signature from the pool's oracle key. The tier is part of that signature, so it cannot be changed.
5. **Payout:** the payout streams to the victim over 45 days, under a daily cap on how much can leave the pool (5%, 3% or 1% a day, depending on how much of the pool is already promised).
6. **Forfeit:** submitting a claim forfeits the stake, so faking a theft costs the stake itself.
7. **Overrides:** the owner can cancel a false claim, and a 2-of-2 override can fix a wrong decision.

## Build and test

Requires [Foundry](https://book.getfoundry.sh/).

```sh
git clone --recurse-submodules https://github.com/mrkanchwala/roof_solidity
cd roof_solidity
forge build
forge test
```

The test suite runs 75 tests with mocked Lido and Curve contracts, so it needs no network access.

## License

Business Source License 1.1. See [LICENSE](LICENSE).
