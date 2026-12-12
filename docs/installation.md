# pfSense Installation Guide

## Purpose

This document will record the installation process for pfSense Community Edition in an isolated virtual lab.

## Prerequisites

- A supported hypervisor.
- A verified pfSense installation image.
- Sufficient available RAM and disk space.
- Two virtual network interfaces for the firewall VM.
- An isolated virtual LAN for the test client.

## Planned Installation Steps

1. Verify hypervisor availability and system resources.
2. Obtain the installer from the official pfSense source.
3. Create a virtual machine for pfSense.
4. Configure separate WAN and LAN virtual interfaces.
5. Install pfSense using the official installation process.
6. Verify console access and interface assignments.
7. Record sanitized installation evidence.

## Security Notes

- Use an isolated virtual network for testing.
- Never publish installation credentials or configuration backups.
- Do not expose the management interface to the public internet.
- Keep actual network details out of public screenshots.

## Installation Status

Status: Not started. Hypervisor availability and system resources must be verified before installation.
