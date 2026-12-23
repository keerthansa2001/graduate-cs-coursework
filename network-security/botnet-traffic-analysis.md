# Botnet traffic: defensive network investigation

**Context:** Graduate Wireshark exercise using an instructor-provided network capture. This is a summary of defensive observations, not a botnet implementation.

## Investigation

- Used conversation summaries to identify a hub-and-spoke communication pattern between several suspicious hosts and a common endpoint.
- Examined protocol classification and packet metadata to identify IRC as the suspected command-and-control channel.
- Correlated endpoint communications with indications of compromised legacy operating systems.
- Reviewed connection patterns for unusual discovery activity, repeated failed connections and DNS traffic.
- Compared activity across suspected endpoints to distinguish coordinated behavior from isolated anomalies.

## Findings and limitations

The report identified four suspected compromised hosts communicating with a common controller. Legacy operating-system information and repeated network discovery activity reinforced that hypothesis. The raw capture is not included, so indicators cannot be revalidated from this repository. Passwords, commands, product keys, addresses, and packet screenshots from the submitted exercise are intentionally omitted.

## Defensive recommendations

Correlate network telemetry with authorized asset inventory and endpoint logs, investigate unusual internal scanning patterns, restrict unnecessary outbound protocols, isolate compromised hosts, and prioritize patching unsupported systems.
