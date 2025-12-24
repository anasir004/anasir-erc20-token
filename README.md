# AnasirToken (ATK) – ERC20 Token Project

## Overview

**AnasirToken (ATK)** is an Ethereum ERC20 token developed using Solidity and the OpenZeppelin library. This project demonstrates a full-featured ERC20 token with minting, burning, and capped supply features, as well as ownership control. The project is structured and tested using **Foundry** to ensure reliability and best practices.

This repository serves as both a portfolio piece and a hands-on demonstration of smart contract development, testing, and deployment on an Ethereum testnet.

## Key Features

- **ERC20 Standard**: Fully compliant with OpenZeppelin's ERC20 implementation for security and interoperability.
- **Capped Supply**: The total supply of ATK tokens is capped and cannot exceed the specified maximum.
- **Minting**: Only the contract owner can mint new tokens, up to the maximum cap.
- **Burning**: Token holders can burn their own tokens to reduce the total supply.
- **Ownership Control**: Uses OpenZeppelin’s `Ownable` contract, allowing secure transfer of ownership.
- **Safe Operations**: Prevents minting or burning of zero tokens to avoid unnecessary transactions.
- **Automated Testing**: Includes comprehensive Foundry tests covering minting, burning, transfers, allowances, and ownership.

## Contract Address

Deployed on Ethereum Sepolia Testnet:  
`0x2F7a7C8d06885cF3169947f29a318C127BeE1814`  
[View on Etherscan](https://sepolia.etherscan.io/token/0x2F7a7C8d06885cF3169947f29a318C127BeE1814#writeContract)

## Project Structure

foundry-erc20-f23/
├─ src/
│ └─ AnasirToken.sol # ERC20 token smart contract
├─ test/
│ └─ TestAnasirToken.t.sol # Comprehensive Foundry test suite
├─ script/
│ └─ DeployAnasirToken.s.sol # Deployment script for Sepolia testnet
├─ screenshots/ # Screenshots of deployment, tests, and verification
├─ .gitignore
└─ README.md

### Screenshots

- **Token Minted in Metamask**: `screenshots/AnasirTokenMinted.png`
- **Test Results in VSCode**: `screenshots/AnasirTokenTests.png`
- **Verified Contract on Etherscan**: `screenshots/VerifiedContract.png`
- **Deployment Transaction on Sepolia**: `screenshots/DeploymentToTestnet.png`

These images help illustrate the deployment, verification, and testing processes.

## Limitations

- Minting is centralized to the contract owner. Users cannot mint tokens.
- Burning is limited to token holders; the owner cannot burn others’ tokens.
- Currently deployed on **testnet only**; mainnet deployment requires careful gas and security considerations.
- Does not include advanced features like pausing, snapshots, or governance mechanisms.

## Getting Started

### Prerequisites

- [Foundry](https://github.com/foundry-rs/foundry) for compiling, testing, and deploying.
- [Metamask](https://metamask.io/) wallet connected to Sepolia testnet.
- [VSCode](https://code.visualstudio.com/) or preferred IDE for Solidity development.

### Installation

1. Clone the repository:

```bash
git clone https://github.com/yourusername/foundry-erc20-f23.git
cd foundry-erc20-f23
Install dependencies (if any) and build:

bash
Copy code
forge install
forge build
Run tests:

bash
Copy code
forge test
Deploy to Sepolia using the deployment script:

bash
Copy code
forge script script/DeployAnasirToken.s.sol --broadcast --rpc-url <YOUR_SEPOLIA_RPC_URL>
License
This project is licensed under the MIT License.

Author: Abdurrahman Nasir (anasir004)
GitHub: https://github.com/anasir004
```
