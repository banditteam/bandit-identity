# BANDIT Agent v0.1

A lightweight PowerShell prototype for discovering machine
services through the public peaqOS Machine Market catalog.

## Purpose

BANDIT is a Solana-native machine with a registered peaqOS DID.

The agent explores how a machine can identify external
services and retrieve the information required to use them.

## Current Features

- Connects to the public peaqOS orchestration catalog.
- Identifies translation services.
- Selects a Solana-compatible service.
- Retrieves service metadata.
- Extracts payment rail, network, and provider information.
- Produces a structured JSON execution plan.

## Requirements

- Windows PowerShell
- Internet connection
- Public peaqOS Machine Market API

No API key is required for public catalog access.

## Usage

Run:

    .\bandit-agent-v01.ps1 -Instruction "Lève la main."

Expected discovery:

- Provider: pay.sh
- Service: Google Cloud Translation
- Network: Solana
- Payment protocol: MPP
- Integration: setup-required

The JSON execution plan is saved as:

    $HOME\bandit-agent-discovery.json

## Limitations

This version performs deterministic, rule-based
service selection.

It does not authenticate as BANDIT's machine identity,
pair an agent, purchase a service, or perform translation.

The discovery result must not be interpreted as a
completed peaqOS Machine Market order.

Native Scale ordering is pending partner availability.

## Next Milestone

Connect language translation results to a validated
BANDIT motion controller in simulation.

Authenticated ordering and payment will be integrated
when peaqOS Scale becomes available.