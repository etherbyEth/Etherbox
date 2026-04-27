
```md
# Etherbox Flow

## 1. Creating a Box

The creator selects:

- token
- amount per wallet
- number of claims
- public or private access

Frontend converts a readable ID into `bytes32`:

```ts
const boxId = ethers.id("my-box-id");

User approves tokens and creates the box.

2. Public Boxes

Anyone can claim if:

box exists
box is active
claims remain
wallet hasn't claimed before
wallet passes anti-sybil check
3. Private Boxes

Only whitelisted wallets can claim.

Whitelist is defined during creation.

4. Claim Process

When user claims:

Validate box
Check access rules
Check claim status
Mark as claimed
Transfer tokens
5. Events

Emitted events:

BoxCreated
BoxClaimed
WalletWhitelisted
SybilStatusUpdated

---