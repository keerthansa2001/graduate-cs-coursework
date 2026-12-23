# Defensive source-code audit: DNS relay and embedded networking

**Context:** Graduate code-review lab involving a Java DNS relay and an embedded TCP/IP stack. Original third-party source and instructor-provided excerpts are not redistributed.

## Methodology

Traced DNS request handling, response parsing and cache updates, then reviewed the embedded stack's random-number and TCP initial-sequence-number generation.

## Findings recorded in the submitted analysis

| Area | Concern | Defensive improvement |
|---|---|---|
| DNS response validation | Missing source-address checks | Match response to the intended resolver and outstanding query |
| DNS transaction matching | Missing transaction-ID and query-name checks | Correlate responses with the exact outstanding query |
| DNS caching | Entries retained without an effective expiration policy | Enforce bounded caching based on TTL |
| Embedded network stack | Predictable random values and sequence generation | Use secure randomness and standards-compliant sequence-number generation |

These observations concern the versions examined for class, not claims about current upstream software. No penetration testing or exploitation was performed as part of this portfolio edition; original code is not bundled and findings were not independently rerun.

The audit highlights the importance of validating untrusted network inputs, preserving protocol invariants and reviewing cache lifetime and randomness assumptions.
