# Experiment 001 - Paid AI Translation

## Objective

Test whether an external AI service can translate
a natural-language instruction for BANDIT using
a machine-payment protocol.

## Input

Language: French

    Lève la main.

## Service

Provider: Alibaba Cloud Model Studio via pay.sh
Model: qwen-mt-lite

API endpoint:

https://translate.alibaba.gateway-402.com/compatible-mode/v1/chat/completions

## Payment

Network: Solana mainnet
Asset: USDC
Method: Direct pay.sh payment channel via Pay CLI

Payment wallet:

ESVziB4LTNBh3mwSs3AZ88M5YMciumfqb7mrdx2yJNhq

The payment wallet is separate from BANDIT's
registered machine DID owner wallet.

## Execution

The request was submitted with Pay CLI using a
JSON request body and the configured local wallet.

The gateway returned a successful model response.

## Result

Input:

    Lève la main.

Output:

    Raise your hand.

Model: qwen-mt-lite
Input tokens: 33
Output tokens: 4
Total tokens: 37

The complete recorded API response is in response.json.

## Payment Evidence

The payment channel was opened with 0.10 USDC.

At settlement:
- 0.000005 USDC was distributed to the recipient.
- 0.099995 USDC was returned to the payment wallet.

These amounts describe the recorded channel settlement.

See transactions.md for transaction references and
verification details.

## Scope

This was a successful direct-payment translation test.

It was NOT executed through an authenticated
peaqOS Scale market order.

The translation was NOT yet connected to BANDIT's
motion controller.

## Verification

The recorded API response, request payload, and Solana payment-channel details are documented in this experiment.

- [Translation request](./request.json)
- [Qwen-MT response](./response.json)
- [Solana transaction records](./transactions.md)
- [Execution evidence](./evidence/)

The translation completed successfully through a direct Solana payment flow. No authenticated peaqOS Scale order or robot motion was executed.
