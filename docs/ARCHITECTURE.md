# Etherbox Architecture

Etherbox is a smart contract protocol for creating token distribution boxes.

Each box represents a token allocation created by a wallet. The creator defines:

- token address
- amount per claim
- total number of claims
- access type (public or private)

---

## 📁 Contract Structure

```text
contracts/
├── core/
│   ├── Etherbox.sol
│   ├── Box.sol
│   └── Claim.sol
├── extensions/
│   ├── AntiSybil.sol
│   └── Whitelist.sol
├── libraries/
│   ├── BoxLib.sol
│   └── ValidationLib.sol
├── interfaces/
│   ├── IERC20.sol
│   └── IEtherbox.sol
└── mocks/
    └── MockERC20.sol
🔹 Core Contracts
Etherbox.sol

Main entry point.

Responsible for:

creating boxes
handling claims
exposing data
Box.sol

Stores all box data and shared validation logic.

Claim.sol

Handles:

claim execution
double-claim protection
whitelist checks
anti-sybil checks
🔹 Extensions
Whitelist.sol

Used for private boxes.

Stores:

mapping(bytes32 => mapping(address => bool))
AntiSybil.sol

Placeholder logic for public box protection.

Can later be connected to:

off-chain scoring
signatures
external systems
🔹 Libraries
BoxLib.sol

Contains:

box struct
helper functions
ValidationLib.sol

Reusable validation logic:

zero address
zero amount
recipient limits

---