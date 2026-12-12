# Firewall Testing Methodology

## Objective

Define a repeatable process for validating firewall behavior in the isolated pfSense lab.

## Scope

- pfSense firewall VM.
- Authorized test client VM.
- Isolated virtual WAN and LAN networks.
- Only lab systems owned or authorized for testing.

## Planned Test Cases

| Test ID | Test Description | Expected Result | Status |
|---|---|---|---|
| TC-01 | Verify firewall console access | Console is accessible to the administrator | Pending |
| TC-02 | Verify WAN and LAN assignments | Interfaces match the planned topology | Pending |
| TC-03 | Verify authorized LAN connectivity | Approved traffic succeeds | Pending |
| TC-04 | Verify blocked inbound traffic | Unapproved traffic is blocked | Pending |
| TC-05 | Verify management access restriction | Only trusted lab clients can manage pfSense | Pending |
| TC-06 | Review firewall logs | Relevant events are recorded | Pending |

## Evidence Collection

- Record the test ID and objective.
- Capture the observed result.
- Use sanitized screenshots where useful.
- Remove credentials and sensitive network details.
- Do not publish real configuration backups.

## Test Result Status

Status: Test cases prepared. Execution will begin only after the virtual lab is installed and configured.
