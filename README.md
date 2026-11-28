# Hardened Self-Defending CTF Engine

Arsitektur pertahanan berlapis untuk infrastruktur CTF berbasis kontainer (ARM64/AMD64):

- **Kernel Sandboxing:** gVisor (`runsc`) dengan root filesystem `read-only` dan `cap_drop: ALL`.
- **Network Egress Isolation:** `nftables` pada bridge khusus `br-ctf` untuk memblokir *reverse shell* dan *lateral movement*.
- **Web Application Firewall (WAF):** OWASP ModSecurity CRS (`Paranoia Level 2`).
- **Intrusion Prevention System (IPS):** CrowdSec dengan bouncer `nftables` otomatis.

## Cara Menjalankan
```bash
./scripts/setup.sh
