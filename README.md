# hysteria2-vpn-scaffold

Minimal private scaffold for a disposable AWS Hysteria2 exit node and a Mac
Hiddify client.

This is intentionally small:

- OpenTofu creates one ARM EC2 instance, DNS, and the required firewall rules.
- Cloud-init installs Hysteria2 and starts `hysteria-server.service`.
- The Mac client is Hiddify in VPN mode with China routing.
- Secrets and OpenTofu state stay local and uncommitted.

## Requirements

- AWS credentials on the machine running OpenTofu.
- A Route53 hosted zone for the VPN domain.
- Nix, or local installs of `opentofu` and `aws`.
- macOS for the Hiddify helper scripts.

## Configure

```bash
cp infra/terraform.tfvars.example infra/terraform.tfvars
$EDITOR infra/terraform.tfvars
```

Create a stable password. Keep it in a password manager and pass it through the
environment, not through a committed file:

```bash
export TF_VAR_hysteria_password="$(openssl rand -base64 32 | tr -d '=+/' | cut -c1-32)"
```

The password is still present in local OpenTofu state and EC2 user-data. Treat
state as private.

## Deploy

```bash
nix develop
tofu -chdir=infra init
tofu -chdir=infra plan
tofu -chdir=infra apply
```

## Mac Client

Install Hiddify:

```bash
./scripts/install-hiddify-mac
```

Copy the Hysteria2 share URI:

```bash
./scripts/copy-hiddify-uri
```

In Hiddify:

1. Add profile from Clipboard.
2. Settings -> General -> Language -> English.
3. Settings -> Routing -> Region -> China.
4. Settings -> Routing -> Bypass LAN -> on.
5. Settings -> Inbound -> Service mode -> VPN.
6. Keep Strict routing on.
7. Home -> Connect.

Expected routing:

```text
LAN/private IPs -> direct
China traffic   -> direct
Everything else -> Hysteria2
```

## Smoke Test

After connecting Hiddify:

```bash
curl -4 https://checkip.amazonaws.com
curl -I https://www.google.com
curl -I https://www.baidu.com
```

Use browser checks like `https://ip111.cn` for a more user-visible routing view.

## Destroy

```bash
tofu -chdir=infra destroy
```

Destroying removes the EC2 instance, root EBS volume, security group, and DNS
record. The same client URI keeps working after recreate if the hostname and
password stay the same.

---

[For AI agents](https://jjpcodes.com/agents/hysteria2-vpn-scaffold/)
