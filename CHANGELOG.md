# Changelog

## 0.3.5

- On Linux, `pdprobe audit --device host --json` now reads POWER-Z KM003C bus voltage from `in0_input` (VBUS). The previous channel, `in1_input`, reports VCC1.

## 0.3.4

- Pro links in the CLI now tell Polar that checkout started in PDProbe. The link contains no device readings or license key. Run `pdprobe license status --json` to see the link on a free installation.

## 0.3.2

- Compare 3 A and 5 A cable limits for six Xiaomi and Samsung USB-C chargers with `pdprobe audit --charger AD652G --at-mv 20000`. Check how sharing a port changes the AD652G rating or compare Samsung PPS ranges at a specific voltage.
- Call `audit_pdos` with `charger` and optional `at_mv` for the same offline calculation. Each report links to the manufacturer. The CLI rejects label reports as trigger input.
- Try the examples in English, Spanish, Brazilian Portuguese, Arabic or Simplified Chinese. They use published specifications and require no hardware or license.

## 0.3.1

- **MCP `2025-03-26` Tool Metadata & Annotations**: Upgraded `pdprobe mcp` to `protocolVersion: "2025-03-26"`, added full MCP `annotations` (`title`, `readOnlyHint`, `destructiveHint`, `idempotentHint`, `openWorldHint`) on all 6 tools, added `description` and `examples` metadata to every schema parameter, and enriched tool descriptions with return-shape, safety-cap, Pro-license, and error behavior disclosures.
- **Deterministic Staging Fix**: Preserved `$stage_dir` in `scripts/package_release.sh` so `.mcpb` packing and `server.json` sync read the freshly built release directory directly.

## 0.3.0

Fixes from an adversarial QA pass. Every item below has a unit or e2e test; none of them was run on a physical KM003C or FNB58, or on a Linux machine with USB-C hardware attached.

### Trigger, revert and reset
- An `apply_trigger` error after the request may have reached the meter (for example `SERIAL_TIMEOUT` once `pd req` was written) now reverts to 5 V and checks the readback; a revert that fails reports `ROLLBACK_FAILED` (exit 1). The KM003C PDM serial path sends `reset` before `pdm close` once `pd req` was written.
- `reverted` and `safe_5v` are `true` only when VBUS reads back within 5000 ± 500 mV. Otherwise the command exits 1 (`RESET_UNVERIFIED`), reports `reverted: false`, and keeps the snapshot. Trigger results carry `verified`; `triggered_vbus_mv` is `null` unless the triggered voltage read back within tolerance.
- `reset` talks to the meter before it resolves the state directory, so an unusable snapshot path is a warning instead of a refusal. `reset` never asks for confirmation; `--yes` is accepted and ignored.
- The confirmation prompt guards SIGHUP and SIGQUIT as well as SIGINT and SIGTERM (revert, then exit 130), discards type-ahead before prompting, treats EOF or a hang-up as "not confirmed", and confirms only on a whole `y` or `yes` line.
- New `--revert-after <s>` (MCP `revert_after_sec`, 1–86400): hold the verified trigger for `<s>` seconds, then revert to a verified 5 V. `--confirm-timeout` together with `--yes` or `--revert-after` is rejected with `CONFLICTING_FLAGS` (exit 2); MCP rejects `confirm_timeout_sec` with `yes` or `revert_after_sec` (`CONFLICTING_PARAMETERS`). A signal during an MCP trigger reverts, answers the call, and stops the server (exit 130).
- An omitted `--current-ma` matches the PDO on voltage alone and requests min(PDO limit, 3000 mA); 0.2.0 asked for 3000 mA and failed with `PDO_MISMATCH` on a 20 V / 2.25 A PDO. PPS and AVS currents must be multiples of 50 mA and fixed-PDO currents multiples of 10 mA (`CURRENT_STEP`, exit 2), so the reported current is the encoded one.
- Every trigger, dry runs included, is checked against the PDOs read from the meter. The FNB58 does not report Source PDOs, so `trigger --device fnb58` now exits 3 (`PDO_UNAVAILABLE`) even with `--experimental`.
- The simulator has fault knobs (`apply_timeout`, `reset_stuck`, `telemetry_lost`) so these failure paths run through the real CLI.

### Decoding and audit
- KM003C PD capture: chunked extended messages are reassembled (chunk requests are skipped); `EPR_Request` is accepted as the active RDO; Source_Capabilities sent by a port in the sink role no longer replace the charger's; an undecodable message or object is flagged (`decode_error`, per-port `decode_errors`) instead of failing the whole capture; reserved APDO subtypes and an RDO position outside the PDO list are flagged; battery RDOs report `op_power_mw` / `max_power_mw` in 250 mW units.
- macOS host audit: a port's PDOs and RDO are used only when IOPort reports `ConnectionActive` and FedDetails reports the port as a sink. Each port reports `power_role` (`sink`, `source`, `inactive`, `unverified`), `connection_active`, and `retained_contract`. The adapter name and VBUS/IBUS go to the port whose PDO list matches the adapter's `UsbHvcMenu`, else to the only live sink.
- Diagnostics: `has_epr` comes only from the EPR Mode Capable bit, an EPR AVS APDO, or a fixed PDO above 20 V; `cable_5a_capable` only from an offer above 3000 mA; a PPS APDO no longer raises `max_source_mw` above the largest fixed PDO.
- Linux sysfs: `usb_power_delivery` values with unit suffixes (`5000mV`, `3000mA`, `60000mW`, `140W`) parse exactly; bare numbers still parse.

### Telemetry
- Sample timestamps come from the host monotonic clock, and mAh/mWh are integrated over the real time between reads for every device; samples that arrive in one read (the FNB58 packs 4 per HID report) are spread evenly over that read's interval. 0.2.0 used synthetic adapter timestamps (10 ms steps for KM003C and simulator samples) and reported 0.0 mWh for those captures.
- `--interval-ms`, the pause between meter reads, applies to batch reads as well (default 0; 10 ms with `--stream`); 0.2.0 ignored it without `--stream`. Batch JSON carries `count` and `requested_count`, and a capture that ends short of `--count` prints a warning on stderr (0.2.0 returned one `--device host` sample whatever `--count` said). MCP `read_pd_telemetry` uses the same capture and reports `requested_count`.

### Inputs and the CLI/MCP contract
- An empty `--fixture` or MCP `"fixture": ""` is a usage error (exit 2) instead of falling through to live hardware. A fixture must be a regular file of at most 1 MiB (opened non-blocking and checked with `fstat`), so a FIFO cannot hang the CLI or the MCP server.
- A repeated flag (including `-y` with `--yes`) is `DUPLICATE_FLAG` (exit 2); a JSON object with a duplicate key is rejected as malformed (exit 2 for `--from-json`, `-32700` over MCP).
- The parser is table-driven. `--help` and `--describe` are generated from the same table (flag types, bounds, defaults, per-command side-effect class, tier, exit codes), and `--help --json` emits a JSON envelope.
- JSON output validates UTF-8 (invalid bytes become U+FFFD; DEL is escaped). Human output replaces control and invalid bytes in device strings with `?`.
- A closed stdout is detected on every path. Commands other than `reset` are refused before any side effect; a result that cannot be written exits non-zero (1 when the command itself succeeded) with `STDOUT_WRITE_FAILED` on stderr. `reset` still runs.
- MCP: JSON-RPC batches are accepted (at most 64 messages; an empty array is one `-32600` error; notifications get no reply), `"id": null` is rejected with `-32600`, ids are escaped, and enum arguments are checked exactly (`"device": "auto"` is refused by `trigger_pd_pps` and `reset_pd_safe5v`).

### License (Pro)
- When the 14-day grace lapses, pdprobe asks Polar's `/validate` with the cached key and activation id and refreshes `validated_epoch`; it drops to Free only on a non-granted answer, or when offline past the grace window.
- `license activate` with the key already activated on this machine validates instead of consuming a new activation; it falls back to `/activate` only on HTTP 404.
- Polar error details reach the user (`<what> (HTTP <n>): <detail>`). Answers up to 64 KiB parse (0.2.0 failed above 4 KiB); larger answers fail with `POLAR_RESPONSE_TOO_LARGE`.
- The cache (schema 2) requires the key and the activation id and carries an HMAC-SHA256 over the key, activation id, validation and expiry times, and a machine identifier. An edited, copied, or future-dated cache is not trusted offline: pdprobe asks the server. A 0.2.x cache is migrated by one online validation on first use, so the first Pro check after upgrading needs network access.
- A `PDPROBE_LICENSE_KEY` that differs from the cached key is validated online once per process and is never written to the cache.
- `PDPROBE_POLAR_API_URL` and `PDPROBE_POLAR_ORG_ID` are read only by test builds (`-DPDPROBE_TEST_HOOKS`); release builds always talk to `https://api.polar.sh`.
- A commercial build without a license port fails closed (`LICENSE_REQUIRED`) for Pro triggers.
- A `curl` that exits before reading the request no longer ends pdprobe with `SIGPIPE`. With the Linux x86-64 build in a container that has no `curl`, `license activate` exited 141 and printed nothing; it now answers `CURL_SPAWN_FAILED` with the hint to install `curl` (exit 1). A `curl` exit status of 127 is reported the same way.

### Tests and sizes
- Test paths are built with a checked `snprintf` helper and every unit run uses its own `mkdtemp` root, so a long `TMPDIR` or two concurrent `make test` runs no longer abort the suite.
- 31 unit suites (140 test functions; 0.2.0: 16 / 72) and 128 e2e cases (0.2.0: 124) pass under ASan/UBSan for the commercial and OSS editions on macOS.
- On Linux the same unit suites pass for both editions and 112 of the 128 e2e cases pass (2 need macOS IOKit; the 14 documentation checks were not run there). This was a Debian 12 x86-64 container with GCC 12.2, emulated on Apple Silicon, running as an unprivileged user.
- The Linux build compiles again with GCC 12: `-Werror=format-truncation` rejected the rollback error message in `control_revert.c`, which is now bounded to fit its buffer.
- The macOS binary declares macOS 14.0 as the oldest version it runs on (`-mmacosx-version-min=14.0`); the 0.2.0 binary was stamped with the build host's version, 27.2. It was built and tested on macOS 27.3 only.
- Stripped macOS arm64 release binary: 269,072 bytes (0.2.0: 217,264). `libpdprobe.a`: 369,304 bytes (0.2.0: 307,472).

## 0.2.0
- **Charger & Cable Bottleneck Diagnostics (`audit_diag.c`)**: `pdprobe audit` (human `Summary:` + JSON/MCP `diagnostics` object) computes `negotiated_mw`, `max_source_mw`, `headroom_mw`, `has_pps`, `has_epr`, `cable_5a_capable`, `bottleneck` (`unattached`, `legacy_5v_only`, `cable_or_source_3a_cap`, `idle`, `below_source_max`, `none`), and plain-English verdict.
- **Telemetry Session Summaries**: `pdprobe telemetry` and MCP `read_pd_telemetry` now include single-pass min/avg/max VBUS/IBUS/Power and total mAh/mWh in both JSON (`summary`) and multi-sample human footers.
- **Expanded Free Core & Actionable Exit 5**: Interactive fixed SPR (`5V–20V`, `<= 100W`, TTY confirmation + 5V rollback) is now Free Core to lower real-world dongle testing friction; Pro ($29) gates programmable PPS/EPR-AVS, unattended `--yes`/`--from-json` scripting, and live MCP `trigger_pd_pps` (`dry_run: false`), with direct Polar checkout URL in exit-5 error hints.
- **Discoverability & Glama Container**: Added checksum-verified `Dockerfile` (`ENTRYPOINT ["pdprobe", "mcp"]`), `debian:bookworm-slim` (GLIBC 2.36) portable `linux-x86_64` tarball builds, and public-repo install/MCP instructions (measured `217,264`-byte macOS binary, `307,472`-byte `libpdprobe.a`).

## 0.1.0
- **Core, Codecs & Fixtures (M1)**: Clean-room C17 Ports & Adapters implementation (`libpdprobe.a`, `pdprobe`, `pdctl` symlink), USB-PD 3.0/3.1/3.2 PDO/APDO/EPR/RDO bitfield codec, Power-Z KM003C `PutData`/`AdcData_TypeDef`/PD packet/PDM serial codecs, FNIRSI FNB58 64-byte HID + CRC-8 (`poly=0x39, init=0x42`) telemetry & experimental `0x85`/`0x86` codecs, 1024-slot O(1) telemetry ring buffer, deterministic JSON & binary fixtures, and ASan/UBSan test suites.
- **Hardware Adapters & Safety Rollback (M2)**: Live Apple Silicon `IOKit` host auditing (`AppleSmartBattery` 13-slot `& 0xFFFFFFFF` PDO scan, `IOPort`, `AdapterDetails` with `SerialString` redaction), macOS `IOHIDManager`/`IOUSBLib`/CDC-ACM adapters, Linux `sysfs`/`hidraw`/`usbfs` (`USBDEVFS_DISCONNECT`)/`/dev/ttyACM*` adapters, `lstat`-guarded atomic snapshots, `<= 20V / <= 100W` default safety cap (`--allow-epr`), `--experimental` FNB58 gate, non-TTY `--yes` gate, and non-restarting `sigaction(sa_flags=0)` + `poll()` auto-revert to safe 5V.
- **Dual CLI, Polar Licensing & MCP Server (M3)**: 7 CLI subcommands (`probe`, `audit`, `telemetry`, `trigger`, `reset`, `license`, `mcp`), `--json` (`schema_version: 1`) envelope, `--describe`, `--version --json`, `--from-json -` UNIX pipe composability, Polar.sh activation/deactivation with 14-day offline grace and `-DOSS_EDITION` compile seam, and local stdio JSON-RPC 2.0 MCP server (`2024-11-05`) with 6 `additionalProperties: false` tools and `dry_run: true` defaults.
- **Docs, Skill, Manifest & Commercial Packaging (M4/M5)**: Grounded `README.md` (measured `216,992`-byte stripped release binary, `301,184`-byte `libpdprobe.a`), `SKILL.md`, `server.json` (`2025-12-11` MCP schema), `packaging/polar/PRODUCT_LISTING.md` (`$29` perpetual Pro vs Free Core), `packaging/homebrew/pdprobe.rb`, `packaging/udev/99-pdprobe.rules`, `packaging/llms.txt`, and `ZERO_AR_DATE=1` deterministic `scripts/package_release.sh`.
- **Tier 5 Adversarial Hardening (M5)**: Extended KM003C `0xC1` PutData packet & multi-packet reassembly support, strict Polar loopback URL authority validation, bounded non-stream `--json` telemetry (`<= 4096` samples with overflow check), fail-closed `license deactivate` on unreadable caches, strict `--from-json` `"data"` object validation, `1..15` PDO index alignment, `\u0000` JSON string NUL-escape rejection, ref-counted signal arming, FNB58 binary reset 5V readback, UB-free clamping & `FIXTURE_RANGE` validation for telemetry integers (`sim_pd_wire.c`, `fixture_json.c`), guaranteed `-32600` JSON-RPC error fallback on 1 MiB response buffer overflow (`mcp_server.c`), and 124 E2E tests (Tiers 1–5).
