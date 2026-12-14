# SGP Rewards

[RewardToken](contracts/RewardToken.sol) is an ERC-20 token named **Sagapps Reward (SGP)**.
[PayoutManager](contracts/PayoutManager.sol) lets the administrator distribute SGP from a funded pool.

## 1. Install and compile

This project follows the Hardhat 2 JavaScript lab and uses CommonJS, Hardhat Toolbox,
and Solidity 0.8.24. Use Node.js LTS (tested with 26.15.0) and npm. From the project
root, install the locked dependencies and compile both contracts.

```sh
npm ci
npx hardhat compile
```

Compilation builds the contracts. Deployment creates their addresses on a running blockchain.

## 2. Start the local blockchain

In terminal 1, start one Hardhat node and keep it running. Skip this step if it is already running.

```sh
npx hardhat node
```

The node prints local test accounts and their private keys. **These keys are publicly known.**
Use them only for local testing. Never send real funds to these accounts.

## 3. Deploy both contracts

If you already deployed on the running node, skip to step 4.

In terminal 2, open the project root. For a fresh node, use a new deployment ID so Ignition
keeps the repository's existing deployment records intact.

```sh
DEPLOYMENT_ID="local-$(date +%s)"
npx hardhat ignition deploy ignition/modules/SGPRewards.js --network localhost --deployment-id "$DEPLOYMENT_ID"
```

Keep this terminal open for step 4. The [Ignition module](ignition/modules/SGPRewards.js)
deploys RewardToken first, then passes its address to PayoutManager. By default, account #0
receives **100,000 SGP** and becomes the payout administrator. The pool starts with **0 SGP**.

## 4. Find the contract addresses

Look for **Deployed Addresses** in terminal 2. To display the saved addresses again
in the same shell after step 3, run

```sh
npx hardhat ignition status "$DEPLOYMENT_ID"
```

For a deployment made without a custom ID, use

```sh
npx hardhat ignition status chain-31337
cat ignition/deployments/chain-31337/deployed_addresses.json
```

| Ignition entry | Which address to use |
| --- | --- |
| `SGPRewards#RewardToken` | Import this address into MetaMask to display SGP. |
| `SGPRewards#PayoutManager` | Send SGP here to fund the payout pool. |

**After a node restart**, the local chain starts empty. Ignition's saved files remain on disk.
Repeat step 3 with a fresh ID and use the addresses from that run.

## 5. View SGP in MetaMask

Use the MetaMask browser extension on the same computer as the node.

1. Open the network selector and add a custom network using the settings below.
2. Switch to **Hardhat Local**.
3. In a separate test wallet, import account #0 using the local test key printed in terminal 1.
4. Select **Import tokens**, then **Custom token**. Paste the RewardToken address from step 4.
5. Confirm the symbol is `SGP` and the token uses `18` decimals, then import it.

| Network setting | Value |
| --- | --- |
| Network name | Hardhat Local |
| RPC URL | `http://127.0.0.1:8545` |
| Chain ID | `31337` |
| Currency symbol | `ETH` |
| Block explorer | Leave blank |

Before any transfers, account #0 should show **100,000 SGP**. The separate ETH balance
pays for local transaction fees.

## 6. Fund the payout pool (optional)

From account #0 on Hardhat Local, select **SGP** and send a test amount to the
PayoutManager address from the same deployment. For example, sending 100 SGP leaves
99,900 SGP in the deployer's wallet and 100 SGP in the pool. Only the administrator
can call `payout` to distribute tokens from the pool.
