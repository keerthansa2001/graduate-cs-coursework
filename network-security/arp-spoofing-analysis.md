# ARP spoofing: packet-trace investigation

**Context:** Graduate network-security lab; instructor-supplied packet capture examined using Wireshark. The original capture and assignment questions are not redistributed.

## Investigation

- Reviewed IPv4 statistics and conversation distribution to infer the likely observation point. Traffic was heavily concentrated on one endpoint; this suggested host-local capture rather than broad network visibility, although traffic concentration alone is not conclusive.
- Used ICMP redirect and ARP records to identify the gateway and compare expected IP-to-MAC bindings.
- Located conflicting ARP claims for the gateway and examined sender/target fields and Wireshark duplicate-address warnings.
- Correlated the directed forged ARP claims with the likely victim and the gateway identity.

## Findings and limitations

The report documented conflicting gateway bindings consistent with ARP spoofing targeting a specific host. A duplicate-IP warning and forged replies establish suspicious activity; proving successful interception or changed victim cache requires corroborating traffic or endpoint evidence. The raw PCAP was not included in the portfolio archive, so findings have not been independently revalidated.

## Defensive recommendations

Monitor unexpected changes to gateway MAC bindings, compare alerts to trusted inventory, review switch-port logs, use supported dynamic ARP inspection and DHCP snooping, and isolate suspected compromised endpoints according to incident-response procedures.
