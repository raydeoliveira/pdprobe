# pdprobe (`pdprobe` / `pdctl`)

[![raydeoliveira/pdprobe MCP server](https://glama.ai/mcp/servers/raydeoliveira/pdprobe/badges/score.svg)](https://glama.ai/mcp/servers/raydeoliveira/pdprobe)

> **Product Hub:** [raymonddeoliveira.com/software#pdprobe](https://www.raymonddeoliveira.com/software#pdprobe) · **Buy pdprobe Pro ($29):** [Polar Checkout](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=en) · **Verified MCP:** [Glama](https://glama.ai/mcp/servers/raydeoliveira/pdprobe) · **Official MCP Registry:** [io.github.raydeoliveira/pdprobe](https://registry.modelcontextprotocol.io/v0.1/servers?search=raydeoliveira/pdprobe) · **Free Core:** `brew install raydeoliveira/tap/pdprobe`

On macOS and Linux, pdprobe reads USB-C Power Delivery contracts from the host and logs voltage and current from a Power-Z KM003C or FNIRSI FNB58. You can also compare six Samsung and Xiaomi charger labels offline. The comparison is free and works with no charger or meter connected.

## Compare a charger with a 3 A or 5 A cable

Does a 5 A cable help if the second port is busy? [Compare 3 A and 5 A cables in your browser](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#en/AD652G/20000) or try the Xiaomi AD652G at 20 V below.

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger AD652G --at-mv 20000
pdprobe audit --charger AD652G --at-mv 20000 --json
```

```text
Xiaomi AD652G | USB-C label limits, offline
  Ports in use   Kind    Voltage   Current   3A cable  5A cable
  USB-C alone    listed 20000 mV  3250 mA  60000 mW  65000 mW
  USB-C + USB-A  listed 20000 mV  2250 mA  45000 mW  45000 mW
Calculated ceilings only. Actual charging depends on device, cable and protocol.
https://www.mi.com/uk/product/xiaomi-65w-gan-charger-type-a-type-c-uk/specs/
```

With USB-A in use, both cables give the same 45 W ceiling on USB-C. With USB-C alone, the 3 A cable limits the calculation to 60 W and the 5 A cable allows the full 65 W rating. To check what a connected laptop actually negotiated, run `pdprobe audit --device host`.

<details>
<summary>Español · Comparar cables con el Samsung de 45 W de Perú</summary>

[Compara los dos cables a 11 V en el navegador](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#es/EP-T4510XBEGCA/11000).

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger EP-T4510XBEGCA --at-mv 11000
```

Busca la fila `pps`. A 11 V, el límite teórico es de 33 W con un cable de 3 A y de 44,55 W con uno de 5 A. Quita `--at-mv 11000` para ver los demás voltajes. La consulta es gratuita y usa la ficha técnica. No mide la potencia que recibe el teléfono.

Para automatizar solicitudes de voltaje con un medidor compatible, [pdprobe Pro cuesta 29 USD en un solo pago](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=es).

</details>

<details>
<summary>Português do Brasil · Conferir a corrente do Samsung de 25 W em duas tensões</summary>

Compare no navegador a corrente a [5,90 V](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#pt-BR/EP-T2510NBPGBR/5900) e a [5,92 V](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#pt-BR/EP-T2510NBPGBR/5920).

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger EP-T2510NBPGBR --at-mv 5900
pdprobe audit --charger EP-T2510NBPGBR --at-mv 5920
```

Na linha `pps`, compare a corrente máxima. A faixa de 3 A vai até 5,90 V. A 5,92 V, o limite cai para 2,25 A. Um cabo de 5 A não muda esse limite. A consulta gratuita usa a ficha técnica e não mede a carga do celular.

Para automatizar pedidos de tensão com um medidor compatível, [o pdprobe Pro custa US$ 29 em pagamento único](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=pt-BR).

</details>

<details>
<summary>العربية · مقارنة كابلين مع شاحن سامسونج بقدرة 45 واط في الخليج</summary>

[قارن بين الكابلين عند جهد 11 فولت في المتصفح](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#ar/EP-T4510XBEGAE/11000).

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger EP-T4510XBEGAE --at-mv 11000
```

في صف `pps` عند جهد 11 فولت، يبلغ الحد النظري 33 واط مع كابل 3 أمبير و44.55 واط مع كابل 5 أمبير. احذف `--at-mv 11000` لعرض بقية نطاقات الجهد. هذه المقارنة مجانية وتعتمد على مواصفات الشاحن ولا تقيس القدرة التي يتلقاها الهاتف.

لأتمتة طلبات الجهد باستخدام جهاز قياس متوافق، يمكنك [شراء pdprobe Pro مقابل 29 دولارًا أمريكيًا تُدفع مرة واحدة](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=ar).

</details>

<details>
<summary>简体中文 · 查看小米 AD652G 双口同时使用时的功率上限</summary>

[在浏览器中查看 20 V 时单口和双口的功率上限](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#zh-CN/AD652G/20000)。

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger AD652G --at-mv 20000
```

看两行最右侧的数值。电压为 20 V 时，单用 USB-C 口，3 A 线和 5 A 线对应的功率上限分别为 60 W 和 65 W。同时使用 USB-A 口时，换哪种线，USB-C 口的上限都是 45 W。此功能免费，结果按厂商规格计算，不能代表手机实际充电功率。

如需配合兼容的测试仪自动请求电压，可[一次性支付 29 美元购买 pdprobe Pro](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=zh-CN)。

</details>

<details>
<summary>Français · Comparer deux câbles avec le chargeur Samsung 45 W vendu en Afrique</summary>

Vérifiez la référence sur le chargeur. Pour le modèle EP-T4510XBEGWW, [comparez les deux câbles à 11 V dans votre navigateur](https://raydeoliveira.github.io/scoop-hardware/pdprobe.html?src=github#fr/EP-T4510XBEGWW/11000).

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit --charger EP-T4510XBEGWW --at-mv 11000
```

À 11 V, la ligne `pps` indique un plafond de 33 W avec un câble de 3 A et de 44,55 W avec un câble de 5 A. Ces valeurs viennent de la fiche technique. Le téléphone peut tirer moins de puissance.

</details>

### Choose the exact model on the label

| Manufacturer specifications | USB-C outputs shown |
|---|---|
| Xiaomi [AD652G, UK](https://www.mi.com/uk/product/xiaomi-65w-gan-charger-type-a-type-c-uk/specs/) and [AD65GEU](https://www.mi.com/global/product/mi-65w-fast-charger-with-gan-tech/specs/) | Listed voltage and current pairs. AD652G shows both port configurations. |
| Samsung [EP-T2510NBPGBR, Brazil](https://www.samsung.com/br/mobile-accessories/25w-power-adapter-black-ep-t2510nbpgbr/) | 25 W model with two overlapping PPS ranges |
| Samsung [EP-T4510XBEGCA, Peru](https://www.samsung.com/pe/mobile-accessories/45w-power-adapter-black-ep-t4510xbegca/), [EP-T4510XBEGAE, Gulf](https://www.samsung.com/ae/mobile-accessories/45w-power-adapter-black-ep-t4510xbegae/) and [EP-T4510XBEGWW, Africa](https://www.samsung.com/africa_en/business/mobile-accessories/45w-power-adapter-ep-t4510xbegww/) | 45 W models with three overlapping PPS ranges |

Omit `--at-mv` to see every rating, with power calculated at the top of each range. To compare at a specific voltage, enter 3300 to 21000 mV in 20 mV steps. Where PPS ranges overlap, the report shows the highest listed PPS current at that voltage. Fixed and PPS rows are separate alternatives.

The calculation multiplies voltage by the lower of the listed current and the cable rating. It uses no hardware. It cannot establish a PD contract, proprietary protocol support, actual charging speed or safe operation. The Xiaomi `listed` rows make no protocol assumption. No physical charger was tested for this comparison.

On macOS 27.3 (arm64, clang), the stripped C17 executable measured 285,552 bytes and `libpdprobe.a` measured 385,304 bytes. The AD652G JSON command above took a median of 4.10 ms over 31 local runs, including process startup.

## Check a connected laptop

Plug a USB-C charger or hub into a Mac or Linux laptop and check the host's active contract.

```bash
brew install raydeoliveira/tap/pdprobe
pdprobe audit
```

```text
Host: Mac16,6 (macos)
Port port0 (Port-USB-C@1) attached=yes role=source
Device: host (unknown)  VBUS=5245mV IBUS=104mA
  Summary: Host is the power source here (output 5245 mV / 104 mA); no sink contract
Port port1 (Port-USB-C@2) attached=no role=inactive
Device: host (unknown)  VBUS=0mV IBUS=0mA
  Summary: Unattached (no active USB-C PD contract)
Port port2 (Port-USB-C@3) attached=no role=inactive
Device: host (unknown)  VBUS=0mV IBUS=0mA
  Summary: Unattached; the controller's PDOs/RDO are retained from an earlier connection
Port port3 (Port-MagSafe 3@1) attached=yes role=sink
Device: host (140W USB-C Power Adapter)  VBUS=20000mV IBUS=4690mA
  PDO #1 Fixed 5.00V @ 2.96A (14.8W)
  PDO #2 Fixed 9.00V @ 2.97A (26.7W)
  PDO #3 Fixed 15.00V @ 2.98A (44.7W)
  PDO #4 Fixed 20.00V @ 4.69A (93.8W)
  Summary: Near source max (93W / 93W max; 0W headroom) (EPR, 5A cable)
```

PDOs and the active RDO are shown only for a port that IOPort reports `ConnectionActive` and FedDetails reports as a sink. `port0` above is the Mac supplying 5 V to an attached device; `port2` still holds an earlier charger's PDOs, which are not shown as a contract. The adapter name and VBUS/IBUS go to the port whose PDO list matches the adapter's `UsbHvcMenu`. The `(EPR, 5A cable)` tags come from PDO fields: the EPR Mode Capable bit in PDO #1 and the 4.69 A offer in PDO #4.

## What It Does / What It Does Not Do

| Target | PDO Audit | Telemetry | Active PD/PPS Trigger | Honest Limits & Notes |
|---|---|---|---|---|
| **Apple Silicon IOKit (`host`, macOS)** | Yes | Yes | No (`exit 3`, read-only) | Live-verified on `Mac16,6`. Masks 64-bit `OSNumber` PDOs `& 0xFFFFFFFF`, scans all 13 slots, redacts `SerialString` unless `--include-serial`. |
| **Linux Host (`host`, `sysfs`)** | Yes | Yes | No (`exit 3`, read-only) | Reads `/sys/class/typec/*/usb_power_delivery`, `ucsi-*` `power_supply`, and `hwmon`. Triggering is unsupported (`exit 3`). |
| **Power-Z KM003C (`0x5fc9:0x0063`)** | Yes | Yes (ADC) | Yes (PD / PPS / EPR-AVS) | USB bulk `PutData` (`0x41`) + CDC-ACM PDM serial trigger (`115200 8N1`). Default safety cap `<= 20000 mV` / `<= 100000 mW` unless `--allow-epr`. |
| **FNIRSI FNB58 (`0x2e3c:0x5558`)** | No (`exit 3`) | Yes (`0x04` 4x15B) | Experimental (`--experimental`) | 64-byte HID + CRC-8 (`poly=0x39, init=0x42`). FNB58 HID does not expose Source PDO tables (`audit` exits `3`). Also maps `0x2e3c:0x0049` and `0x0483:{0x003a,0x003b}`. |
| **Simulator & Fixtures (`--sim` / `--fixture`)** | Yes | Yes | Yes | Exercises real binary/JSON codecs and fault injection across JSON, 64B FNB58 binary, and KM003C `PutData` binary fixtures. |

### Honest Limitations & Hardware Testing Callout

- **Physical Analyzer Verification**: Live Apple Silicon IOKit auditing (`Mac16,6`) and 128 E2E (Tiers 1–5) + ASan/UBSan C unit tests pass on the host. Physical Power-Z KM003C and FNIRSI FNB58 hardware were not attached during automated CI; their binary packet codecs, CRC-8, telemetry streaming, and 5V rollback are verified against deterministic fixtures, `--sim`, and PTY/sysfs harnesses.
- **Hardware Compatibility Reports**: Have a KM003C, FNB58, or multi-port GaN charger? Paste `pdprobe probe --json` and `pdprobe audit` outputs in [GitHub Discussions](https://github.com/raydeoliveira/pdprobe/discussions) so we can expand the verified hardware table.
- **No Read-Only Host Triggering**: macOS `IOKit` and Linux `sysfs` do not permit arbitrary sink voltage negotiation from userspace (`pdprobe trigger --device host` returns `HOST_READ_ONLY`, exit `3`).
- **No FNB58 PDO Table**: FNB58 HID reports expose live telemetry (`0x04`) and experimental `0x85`/`0x86` trigger writes, not Source PDO tables (`pdprobe audit --device fnb58` returns `CAPABILITY_UNSUPPORTED`, exit `3`).
- **No Kernel Extensions**: Ships zero kexts, DriverKit extensions, or stealth `LaunchAgents`.

## Free Core vs. Pro ($29 One-Time)

| Feature | Free Core | Pro ($29 one-time) |
|---|---|---|
| `probe`, `audit` (with bottleneck `diagnostics`), `telemetry` (`--stream` + `summary`) | Included | Included |
| `reset` (emergency revert to safe 5V), `--dry-run`, `--describe`, `--json` | Included | Included |
| Interactive fixed SPR live triggers (`5V–20V`, `<= 100W`, TTY confirm + 5V rollback) | Included | Included |
| `pdprobe mcp` read-only tools & `trigger_pd_pps` with `dry_run: true` | Included | Included |
| Programmable **PPS (`20 mV` stepping)** & **EPR-AVS (`>20V`, up to `48V / 240W`)** triggers | — | Included |
| Unattended / scripted trigger automation (`--yes`, `--from-json -`) | — | Included |
| Live AI-agent MCP hardware writes (`trigger_pd_pps` with `dry_run: false`) | — | Included |

Commercial Pro licenses are one-time perpetual via [Polar.sh](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=en) (3 personal machines, 14-day offline grace cache at `$XDG_CONFIG_HOME/pdprobe/license.json`). The `pdprobe license` commands call the system `curl`; where it is missing they answer `CURL_SPAWN_FAILED`. Nothing else in pdprobe uses the network.

## Install & Uninstall

### Homebrew (macOS arm64 & Linux x86_64)

```bash
brew install raydeoliveira/tap/pdprobe
```

### Linux x86_64 Direct Tarball + Rootless udev Rules

```bash
curl -fLO https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.4/pdprobe-0.3.4-linux-x86_64.tar.gz
curl -fLO https://github.com/raydeoliveira/pdprobe/releases/download/v0.3.4/SHA256SUMS.txt
sha256sum --ignore-missing -c SHA256SUMS.txt
tar -xzf pdprobe-0.3.4-linux-x86_64.tar.gz
sudo install -m 0755 pdprobe-0.3.4-linux-x86_64/pdprobe /usr/local/bin/pdprobe
sudo ln -sf pdprobe /usr/local/bin/pdctl
sudo install -m 0644 pdprobe-0.3.4-linux-x86_64/99-pdprobe.rules /etc/udev/rules.d/99-pdprobe.rules
sudo udevadm control --reload-rules && sudo udevadm trigger
```

### One-Click MCP Bundle & Client Config (Claude / Cursor / Codex)

Download `pdprobe-0.3.4-macos-arm64.mcpb` from [GitHub Releases](https://github.com/raydeoliveira/pdprobe/releases/tag/v0.3.4), or point any MCP client at `pdprobe` installed on your `$PATH`:

```json
{
  "mcpServers": {
    "pdprobe": {
      "command": "pdprobe",
      "args": ["mcp"]
    }
  }
}
```

### Activate Pro on your existing installation

Already using the free version? Keep it installed. The [macOS arm64 and Linux x86_64 downloads](https://github.com/raydeoliveira/pdprobe/releases/tag/v0.3.4) work with the same [Pro license ($29 once)](https://buy.polar.sh/polar_cl_oS3ab3YwDFdjshc4Fd3dTqa6cGsnJKJyHUnlt2fWdQz?utm_source=github&utm_medium=listing&utm_campaign=pdprobe&utm_content=readme&utm_term=en). You can check a charger label or preview a voltage request without a key.

For live PPS requests or scripted triggers, have your password manager supply `PDPROBE_LICENSE_KEY` to the first command. Run both commands as the account that runs pdprobe. Keep the key out of chat and MCP settings.

```bash
pdprobe license activate --json
pdprobe license status --json
```

Check that `data.active` is `true` in the status response. To free up an activation before moving to another computer, run `pdprobe license deactivate` on the old one.

### Clean Uninstall

```bash
# If installed via Homebrew:
brew uninstall pdprobe

# If installed manually, plus state/config cleanup:
rm -f /usr/local/bin/pdprobe /usr/local/bin/pdctl
sudo rm -f /etc/udev/rules.d/99-pdprobe.rules
rm -rf "${XDG_CONFIG_HOME:-$HOME/.config}/pdprobe" "${XDG_STATE_HOME:-$HOME/.local/state}/pdprobe"
```

## AI-Agent `--json`, UNIX Pipes & Stdio MCP

With PDProbe installed, add the [agent instructions](SKILL.md) to your project for inspecting USB-C power profiles and interpreting charger telemetry.

```sh
npx skills add raydeoliveira/pdprobe
```

### 1. Structured `--json` & Pipe Composability

Every subcommand emits `{"schema_version": 1, "ok": ..., "command": "...", "data": ..., "error": ...}` on `stdout`:

```bash
pdprobe probe --json
pdprobe audit --device host --json
pdprobe telemetry --device km003c --sim --count 4 --json

# Pipe upstream audit JSON directly into trigger preview:
pdprobe audit --device km003c --sim --json \
  | pdprobe trigger --from-json - --device km003c --sim --voltage-mv 9000 --dry-run --json
```

### 2. Preview a programmable voltage request

Try a simulated KM003C first. A 9 V PPS request at 3 A produces `"dry_run":true` and `"applied":false` in `data`.

```bash
pdprobe trigger --device km003c --sim --voltage-mv 9000 --current-ma 3000 --mode pps --dry-run --json
```

A live PPS request requires a compatible meter and [Pro activation](#activate-pro-on-your-existing-installation). The host port is read-only.

### 3. Local Stdio MCP Server (`pdprobe mcp`)

`pdprobe mcp` speaks newline-delimited JSON-RPC 2.0 (`protocolVersion: "2025-03-26"`), emits zero stdout bytes for notifications (`notifications/initialized`), and exposes 6 strict `additionalProperties: false` tools (`list_pd_profiles`, `probe_pd_devices`, `audit_pdos`, `read_pd_telemetry`, `trigger_pd_pps`, `reset_pd_safe5v`) with full MCP `annotations` and per-parameter descriptions. Mutating tools default to `dry_run: true`:

```bash
printf '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26"}}\n{"jsonrpc":"2.0","method":"notifications/initialized"}\n{"jsonrpc":"2.0","id":2,"method":"tools/list"}\n' | pdprobe mcp
```

## Safety & Rollback

1. **Probe & Capability Validation**: Active `trigger` reads source PDOs first (when supported) and validates requested voltage/current against negotiated limits.
2. **Default Safety Caps**: Requests above `20000 mV` or `100000 mW` fail closed (`exit 2`) unless `--allow-epr` is passed. FNIRSI FNB58 triggers fail closed unless `--experimental` is passed.
3. **Non-Interactive Guard & Snapshots**: Live writes in non-TTY environments require `--yes` (`exit 2` otherwise). Snapshots (`$XDG_STATE_HOME/pdprobe/snapshot.json`) are written atomically (`O_CREAT | O_EXCL` + `fsync` + `rename`) after `lstat` symlink verification on every path component (`exit 4` on symlink).
4. **Timed Auto-Revert & Signal Cleanup**: Live triggers verify telemetry readback and install non-restarting `sigaction(sa_flags = 0)` + `poll()` handlers (`--confirm-timeout`, default `15s`) to revert to safe 5V on timeout or `SIGINT`/`SIGTERM` (`exit 130`). `pdprobe reset` always reverts to safe 5V in Free Core.
5. **Serial Redaction**: Apple Silicon `AdapterDetails` `SerialString` values are redacted (`serial: null`, `serial_redacted: true`) unless `--include-serial` is passed.

## Exit Codes & CLI Reference

| Code | Meaning |
|---|---|
| `0` | Success |
| `1` | Runtime / I/O / rollback / telemetry verification failure |
| `2` | Usage / invalid flag / PDO out-of-range / missing `--yes` in non-TTY |
| `3` | Hardware or capability unavailable (no device, host trigger unsupported, FNB58 PDO table unsupported) |
| `4` | Permission / entitlement / `lstat` symlink guard / Linux kernel driver busy |
| `5` | Commercial Pro license missing, invalid, or expired (PPS/EPR, scripted `--yes`/`--from-json`, or live `trigger_pd_pps` with `dry_run: false`) |
| `130` | Interrupted (`SIGINT` / `SIGTERM`) after clean safe-5V rollback |

Run `pdprobe --help` for the full option summary and `pdprobe --describe` for the machine-readable JSON manifest (`version: "0.3.4"`).

## License & Support

- **Security**: See `SECURITY.md` for snapshot/cache permissions, key handling, and vulnerability reporting via GitHub Security Advisories (`raydeoliveira/pdprobe`).

Documentation, packaging manifests, Dockerfiles, and skill files in this public distribution repository are licensed under the [MIT License](LICENSE). Compiled release binaries, private source code, and hosted Pro/API services remain proprietary under [COMMERCIAL_LICENSE.md](COMMERCIAL_LICENSE.md).
