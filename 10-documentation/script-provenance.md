# Script Provenance

## HTTP Encoding Investigation

- Original filename: http-encode2.py
- Origin: Researcher-developed experimental script
- Supporting evidence: HTTP results CSV, Suricata event
  records and original SHA-256 manifest.

## EICAR Investigation

- Test material: Standard EICAR antivirus test file.
- Defensive configuration: Custom Suricata signature.
- Supporting evidence: Before-and-after event records,
  signature configurations and integrity manifest.

## Reconnaissance Investigation

- Tool: Nmap
- Official source: https://nmap.org/
- Supporting evidence: Firewall logs, Suricata records
  and Wazuh validation results.

## TCP Fast Open Investigation

- Original filename: tfo.py
- Origin: Third-party research script by Dennis Chow.
- Attribution: Reference [10] in the research report.
- Supporting evidence: Native Suricata alerts,
  signature definitions and Wazuh monitoring records.

## Victim Application

- Filename: http-server.ps1
- Origin: Researcher-developed PowerShell HTTP listener.
- Supporting evidence: Application request logs and
  SHA-256 integrity records.

## Availability and Integrity

Original experimental scripts are retained in the
laboratory environment. Their inclusion in this document
does not imply that their source files are included in
this repository.

Original integrity manifests are preserved as historical
records. Some reference files retained outside this
repository or paths from the original laboratory systems.

Any outstanding source materials required for assessment
should be provided through a lecturer-approved arrangement.
