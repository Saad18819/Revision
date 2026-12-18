# PersonalVault

Day 1 Foundry drill — a minimal ETH vault built from scratch to practice custom errors, Checks-Effects-Interactions (CEI), access control, deployment scripts, and Foundry testing.

## Features
- **ETH Deposits (`deposit()`):** Tracks per-user balances and reverts with a custom error on `0` ETH.
- **Safe Withdrawals (`withdraw(uint256)`):** Follows the Checks-Effects-Interactions pattern and reverts on insufficient balance or failed ETH transfer.
- **Access Control:** Owner-only guard (`emergencyWithdrawAll()` / pause toggle).
- **Test Coverage:** Revert tests, access-control tests, and fuzz testing (`testFuzz_DepositAndWithdraw`).

## Project Structure
- `src/PersonalVault.sol` — Core vault contract
- `script/DeployPersonalVault.s.sol` — Deployment script
- `test/PersonalVaultTest.t.sol` — Unit, revert, access-control, and fuzz tests

## Usage

### Build
```bash
forge build

### Test
forge test

### Verbose Test Output
forge test -vvvv
