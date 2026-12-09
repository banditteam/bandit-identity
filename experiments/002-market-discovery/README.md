# Experiment 002 - peaqOS Machine Market Discovery

## Objective

Verify that BANDIT can programmatically discover
machine services through the public peaqOS
orchestration catalog.

## Infrastructure

API base:

https://orchestration.peaq.xyz/api/v1

Public endpoints investigated:

- /market/services
- /skills
- /market/adapter-credential-stack?providerKey=pay-sh

## Agent

BANDIT Agent v0.1

Implementation:

../../agent/bandit-agent-v01.ps1

## Input

    Lève la main.

Requested capability:

    translation

## Discovery Result

Provider: pay.sh

Selected service:

pay-sh:solana-foundation-google-translate:post-v3-projects-projectsid-locations-locationsid

Execution mode: native
Integration status: setup-required
Payment network: Solana
Payment rail: MPP

The catalog advertises multiple supported payment
tokens, including USDC.

## Skills Registry

Discovered skill:

    pay-sh-google-translation

Label:

    pay.sh Translation

Integration status:

    setup-required

## Adapter Metadata

Provider: pay.sh
Supported networks: Base, Solana
Supported payment rails: x402, MPP
Credential requirement: False (adapter metadata)

Specific service configuration and payment
authorization may still be necessary.

## Output

The agent generated a machine-readable discovery
plan saved in discovery.json.

## Important Distinction

This test verified public catalog discovery and
service metadata retrieval.

It did not:
- Authenticate BANDIT's DID with Scale.
- Pair an agent to the machine.
- Create a paid Market order.
- Execute a translation API request.
- Execute a robot motion.

The Google Cloud Translation catalog entry is
separate from the Qwen-MT direct-payment test.

## Next Steps

- Build reusable capability-to-service matching.
- Prepare secure machine onboarding and agent pairing.
- Add authenticated orders after Scale reopens.
- Connect service responses to BANDIT's controllers.