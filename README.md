# Ink Agent — Ink Passport

A read-only agent for Ink (chain 57073). Paste any wallet address and ask in natural
language about its Ink history. The agent reads public Blockscout explorer data and
builds a shareable **Ink Passport**: first transaction, tenure, transaction count,
token transfers, ETH balance, NFT collections, badges and a transparent activity score.

- No wallet connection, no signing, no custody, no seed phrases — ever.
- Static site, no backend, no API keys. Data: Ink Explorer public API.
- Score is a documented heuristic, not an official Ink metric or airdrop estimate.

## Run locally
Open `index.html`, or serve the folder with any static host (Vercel / GitHub Pages / Netlify).

## Roadmap
- Agent actions with user-approved session keys (spending limits, expiry)
- Tydro / Nado position reads
- xStocks portfolio view
- Onchain passport badge mint

## v2: Passport badge mint

`InkPassportBadge.sol` is a free, soulbound ERC-721 (one per wallet, score recorded onchain, onchain SVG metadata). Users mint from their own wallets and pay only gas. Live badge contract on Ink: `0x7E0cEEC2d9Be89B9B558D5D23fbDFe55Be962088` (deployed by the builder wallet). App: https://dainagon89.github.io/ink-agent-passport/
