# Example Firewall Security Policy

## Important

This is an illustrative policy for documentation. It has not been imported into or tested on pfSense.

## Example Network Segments

- WAN: External or upstream virtual network.
- LAN: Trusted isolated lab network.
- Management: Access restricted to an authorized administrator.

## Example Policy

| Priority | Source | Destination | Protocol/Port | Action |
|---|---|---|---|---|
| 1 | Trusted administrator | Firewall LAN address | HTTPS (TCP 443) | Allow |
| 2 | Trusted LAN clients | Approved services | As required | Allow |
| 3 | Untrusted WAN sources | Protected LAN | Any | Block |
| 4 | Untrusted sources | Firewall management | Any | Block |

## Review Requirements

- Confirm interface assignments before applying rules.
- Confirm the management rule does not lock out the administrator.
- Review rule order and default deny behavior.
- Enable appropriate logging.
- Test each policy using authorized lab systems.

## Status

Example only. No real firewall configuration has been created or deployed.
