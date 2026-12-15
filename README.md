# IDS Evasion and Defensive Hardening Using Suricata

## Project Overview

This repository contains supporting experimental evidence,
defensive configurations and validation results for the
Network Security CA2 research assignment.

The research investigates the detection capabilities and
limitations of Suricata, supported by nftables firewall
controls and centralised Wazuh monitoring.

## Author

- Aakash Ravisankar
- MSc Applied Cybersecurity
- Technological University Dublin
- Module: Network Security
- Academic Year: 2026/2027

## Laboratory Environment

| Component | Technology |
|---|---|
| Testing environment | Kali Linux on WSL2 |
| IDS gateway | Ubuntu Linux |
| Network IDS | Suricata 8.0.3 |
| Centralised monitoring | Wazuh 4.14.10 |
| Firewall | nftables |
| Victim environment | Windows 11 |
| Application | PowerShell HTTP listener |
| Virtualisation | Oracle VirtualBox |

## Research Investigations

### 1. HTTP Encoding

The investigation examined Suricata detection consistency
across raw and encoded HTTP requests.

- 100 HTTP requests received successful responses.
- 100 corresponding Suricata alerts were recorded.
- Detection results were independently validated using
  preserved event records and Wazuh monitoring.

### 2. EICAR Signature Coverage

The investigation evaluated file-content detection before
and after introducing a custom Suricata signature.

The initial EICAR test did not generate the expected alert.
Following signature hardening, the test generated an alert
under SID 1000003.

An unrelated JSON upload was also evaluated as a benign
comparison.

### 3. Reconnaissance and Firewall Monitoring

The investigation examined reconnaissance visibility,
firewall enforcement and centralised monitoring.

The recorded results demonstrate complementary visibility
provided by Suricata, nftables and Wazuh.

Two live firewall alerts were recorded under Wazuh rule
100110. Recorded-event validation separately demonstrated
the correlation behaviour of rule 100111.

### 4. TCP Fast Open

The investigation evaluated native Suricata protocol
anomaly detection during TCP Fast Open testing.

Nine native Suricata alerts were recorded, with nine
corresponding alerts visible in Wazuh.

The results establish protocol anomaly visibility but do
not establish successful covert-channel data recovery.

## Repository Structure

| Directory | Contents |
|---|---|
| 01-environment | Baseline evidence, configurations and performance records |
| 02-http-encoding | HTTP results, Suricata events and integrity records |
| 03-eicar | Before-and-after detection evidence and custom signatures |
| 04-recon-firewall | Firewall monitoring evidence |
| 05-tcp-fast-open | Native protocol alerts and signature definitions |
| 06-configurations | Preserved defensive configuration snapshots |
| 07-victim-application | HTTP listener and application request logs |
| 08-wazuh-validation | Centralised monitoring validation summaries |
| 09-figures | Supporting figures extracted from the research report |
| 10-documentation | Supporting documentation and evidence provenance |

## Evidence Integrity

SHA-256 hashes were used to verify selected experimental
records, defensive configurations and report figures.

Original integrity manifests are retained alongside the
corresponding evidence wherever available.

Configuration snapshots are identified separately from
historical experimental evidence.

## Research Scope

All experiments were conducted within an authorised
academic laboratory environment.

The findings are specific to the tested environment,
configuration and observation periods.

## References and Attribution

Third-party tools, rulesets and research resources are
acknowledged in the accompanying research report and
supporting documentation.

## Repository Access

This repository is intended for academic assessment and
authorised review.

