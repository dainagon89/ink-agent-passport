# Deploy the Ink Passport Badge (v2)

Goal: deploy `InkPassportBadge.sol` from your builder wallet on Ink mainnet,
then point the app at it. Cost is gas only (a few cents). One badge per
wallet, soulbound, free mint.

## 1. Deploy with Remix

1. Open https://remix.ethereum.org
2. Create a new file `InkPassportBadge.sol` and paste the contract code
   from this repo.
3. Solidity Compiler tab: compiler `0.8.20` or newer, click
   "Compile InkPassportBadge.sol". It should compile with no errors.
4. Deploy & Run tab:
   - Environment: **Injected Provider** (your wallet)
   - Make sure the wallet is on the **Ink** network (chain 57073) and the
     account shown is your builder wallet
     `0x4128F1A04767F1856db4f1588F8250F9ED948D12`.
     The deployer becomes the onchain `builder` of the contract, so this
     account matters.
   - Contract: `InkPassportBadge`, click **Deploy**, confirm in wallet.
5. Copy the deployed contract address from Remix (Deployed Contracts
   section) or from the transaction on https://explorer.inkonchain.com

## 2. Point the app at the contract

1. In this repo on GitHub, open `index.html` and click the pencil (edit).
2. Find the line:

   ```js
   const BADGE_CONTRACT=""; // set after deploying InkPassportBadge.sol on Ink
   ```

3. Paste the contract address between the quotes, e.g.
   `const BADGE_CONTRACT="0x1234...";`
4. Commit changes. GitHub Pages redeploys in a minute or two.

## 3. Test

1. Open https://dainagon89.github.io/ink-agent-passport/
2. Load your wallet, build the passport, click
   "Mint my Passport badge". Confirm in wallet (gas only, value 0).
3. Check the badge on the explorer under your address (NFT tab).

## 4. Resubmit the benefit form (new milestone)

Submit https://tally.so/r/rDB4yM again with the same answers, updating:

- Contract addresses field: the badge contract address, noting users mint
  from their own wallets and pay their own gas (points follow the
  fee-paying wallet), one soulbound badge per wallet, free mint.
- Traction numbers if they changed.
