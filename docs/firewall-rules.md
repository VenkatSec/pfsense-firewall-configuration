# Firewall Rules and Security Policy

## Purpose

This document will describe the planned firewall policies for the isolated pfSense lab.

## Security Principles

- Default deny for unsolicited inbound traffic.
- Apply least-privilege access.
- Allow only required services between network segments.
- Restrict firewall administration to trusted lab clients.
- Review and document every rule.

## Planned Rule Matrix

| ID | Source | Destination | Service | Action | Status |
|---|---|---|---|---|---|
| FW-01 | Trusted LAN | Firewall management | HTTPS | Planned allow | Not configured |
| FW-02 | LAN client | Approved destination | Required services | Planned allow | Not configured |
| FW-03 | Untrusted source | Protected LAN | Any | Planned block | Not configured |
| FW-04 | Any | Firewall management | Any other source | Planned block | Not configured |

## Rule Validation

- Confirm each rule has a documented purpose.
- Verify rule order and matching behavior.
- Test permitted traffic from an authorized client.
- Test blocked traffic within the isolated lab.
- Review firewall logs and record sanitized evidence.

## Implementation Status

Status: Planned policies only. No firewall rules have been configured or tested.
