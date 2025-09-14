# Bounty Board DApp

A fully decentralized freelance marketplace built on the Ethereum blockchain. This project allows users to post tasks (bounties) and reward contributors with a custom ERC20 token, all managed by secure and transparent smart contracts.

## Key Features
- **Custom ERC20 Token (`BountyToken`):** A mintable token built on the OpenZeppelin standard, used as the currency for the platform.
- **Role-Based Access Control:** The `BountyToken` contract uses `AccessControl` to ensure only the owner can mint new tokens.
- **Bounty Posting:** Users can post new tasks, setting a description and a reward amount.
- **Secure Escrow:** The platform uses the ERC20 `approve`/`transferFrom` pattern to securely lock the reward tokens when a bounty is posted.
- **On-Chain Submissions:** Workers can submit a link to their completed work, which is stored on the blockchain.
- **Trustless Payouts:** The original poster can approve a submission, which triggers the smart contract to automatically and securely transfer the token reward to the worker.
- **Real-Time UI:** The frontend uses Web3.js to listen for on-chain events, updating the list of bounties in real-time.

## Contracts Overview
This project consists of two main smart contracts:
1.  **`BountyToken.sol`**: A standard, mintable ERC20 token contract inheriting from OpenZeppelin's `ERC20` and `AccessControl` contracts.
2.  **`BountyBoard.sol`**: The main marketplace contract that manages the creation, submission, and approval of bounties.

## 📊 Contract Stats
- Token: **BountyToken (BTK)**
- Standard: **ERC20**
- Access Roles: **Admin + Minter**
- Bounties: Stored in `mapping(uint => Bounty)`
- Security:
  - Requires token allowance before posting
  - Prevents double approval (once a bounty is closed, it stays closed)

## Technologies Used
- **Solidity:** For smart contract development.
- **OpenZeppelin Contracts:** For secure, standard implementations of ERC20 and AccessControl.
- **Remix IDE:** For development and testing.
- **MetaMask:** As the wallet for interacting with the DApp.
- **HTML/CSS & JavaScript:** For the frontend user interface.
- **Web3.js:** To connect the frontend to the Ethereum blockchain.

## How It Works (User Flow)
1.  The owner of the `BountyToken` contract mints tokens and distributes them to users.
2.  A user ("Poster") who wants a task done first calls `approve()` on the `BountyToken` contract to give the `BountyBoard` contract permission to use their tokens.
3.  The Poster then calls `postBounty()` on the `BountyBoard` contract.
4.  Another user ("Worker") sees the bounty and calls `submitWork()` with a link to their solution.
5.  The Poster reviews the work and calls `approveSubmission()`.
6.  The `BountyBoard` contract then automatically calls `transferFrom()` on the `BountyToken` contract, moving the reward from the Poster's address to the Worker's address.