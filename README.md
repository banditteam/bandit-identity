# BANDIT | On-Chain Machine Identity

Official decentralized machine identity and public metadata for BANDIT, an open-source, community-built physical meme humanoid.

![BANDIT](assets/bandit.png)

## Machine Identity

- **Name:** BANDIT
- **Type:** Humanoid Robot
- **Home Chain:** Solana Mainnet
- **Identity Protocol:** peaqOS
- **Status:** Registered and active
- **Registration Date:** November 2, 2026
- **Subscription:** Basic

## Official Machine Registration

[View BANDIT on peaq Machine Explorer](https://machines.peaq.xyz/machine/110591867174769515640969131871712719393190994968120611912378001608474481855991)

## Official Links

- [Website](https://getbandit.bot/)
- [X](https://x.com/Banditdotbot)
- [GitHub](https://github.com/banditteam)

## Open-Source Repositories

| Repository | Purpose |
|---|---|
| [bandit-robotics](https://github.com/banditteam/bandit-robotics) | Robotics simulation, control, locomotion and learning |
| [bandit-simarena-integration](https://github.com/banditteam/bandit-simarena-integration) | Browser simulation integration |
| [bandit-motion-studio](https://github.com/banditteam/bandit-motion-studio) | No-code motion creation |
| [bandit-description](https://github.com/banditteam/bandit-description) | URDF, meshes and textures |
| [bandit-design](https://github.com/banditteam/bandit-design) | Character and hardware design |

## Public Identity Files

- [Machine metadata](metadata/bandit-profile.json)
- [DID document snapshot](did/did.json)
- [On-chain registration](registration/machine.json)
- [Peaq Announcement](https://x.com/peaq/status/2122385200575320234)


## Machine Market & Agent Experiments

Beyond its on-chain identity, BANDIT is exploring how autonomous machines can discover and consume external services through peaqOS.

We are documenting early experiments with service discovery, machine payments, and agent-driven interactions.

**Current progress:**
- **Paid AI Translation:** Successfully tested Qwen-MT Lite using a direct Solana USDC payment channel.
- **Machine Market Discovery:** Built Bandit Agent v0.1, which queries the public peaqOS catalog, discovers available translation services, and generates structured execution plans.
- **Next:** Connect translated instructions to BANDIT's motion controller and prepare for native peaqOS Scale integration.

These experiments are separate from BANDIT's existing on-chain identity registration. Native peaqOS Scale ordering remains pending availability.

**Resources:**
- [Agent prototype](./agent/)
- [Experiment #001 — Paid AI Translation](./experiments/001-paid-translation/)
- [Experiment #002 — Machine Market Discovery](./experiments/002-market-discovery/)
