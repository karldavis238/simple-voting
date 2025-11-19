**Simple Voting Smart Contract**

A minimal and secure voting system built using the Clarity smart contract language on the Stacks blockchain.
This contract enables proposal creation, voter registration, and vote casting while maintaining transparency and immutability.

---

**Features**
**Create proposals** with a unique ID and description
**Register voters** with on-chain authentication
**Cast votes** for valid proposals
**View results** and proposal details
Protection against **double voting**
Ensures only registered voters can participate

---

**Contract Structure**

The contract includes:

**Data Maps**

  * `proposals` — stores proposal details and vote count
  * `voters` — stores voter registration status and voting activity

  **Functions**

  * `add-proposal` — adds a new proposal
  * `register-voter` — registers a voter
  * `vote` — casts a vote for a proposal
  * Read-only functions for retrieving proposals, voters, and results

---

**How It Works**

1. **Admin creates proposals** using `add-proposal`.
2. **Voters register** using `register-voter` before voting.
3. **Registered voters cast votes** via the `vote` function.
4. **Results are public** and can be viewed through read-only queries.

---

**Installation**

1. Clone the repository:

   ```bash
   git clone https://github.com/your-username/simple-voting.git
   ```
2. Navigate into the project:

   ```bash
   cd simple-voting
   ```

---

**Usage**

Deploy the smart contract using the Stacks CLI or within the Stacks testnet development tools.

Example command:

```bash
clarity-cli execute ./contracts/simple-voting.clar
```

---

**Testing**

Write and run tests using Clarinet:

```bash
clarinet test
```

---

**Folder Structure**

```
/contracts
   └── simple-voting.clar
/tests
   └── simple-voting_test.js
README.md
```

---

**Future Enhancements**

* Proposal expiration deadlines
* Vote delegation
* Advanced result reporting
* Extended testing suite

---

**License**

This project is open-sourced under the MIT License.

---

