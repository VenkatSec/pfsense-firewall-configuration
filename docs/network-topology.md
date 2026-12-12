# Network Topology

## Purpose

This document describes the planned isolated virtual network for the pfSense firewall lab.

## Proposed Design

1. Virtual WAN network: upstream connectivity for the firewall.
2. pfSense firewall: routes and filters traffic between WAN and LAN.
3. Isolated LAN network: private lab segment.
4. Test client VM: used to verify permitted and blocked traffic.

## Security Boundaries

- Keep the lab isolated from unrelated networks.
- Do not bridge the test LAN to a production network.
- Do not expose pfSense management access to the public internet.
- Use example addressing only until the actual lab is configured.

## Implementation Status

Status: Proposed design only. Virtual interfaces and IP addressing have not yet been configured.

## Validation Plan

- Verify WAN and LAN interface assignments.
- Confirm the test client receives the intended network settings.
- Test permitted connectivity.
- Test blocked connectivity.
- Record sanitized evidence.
