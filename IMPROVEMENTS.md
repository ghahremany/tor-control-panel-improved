# Tor Control Panel — Improvement Batches

This document describes the changes applied on top of `main`
(commit `7bdb827`, version `2.6.5.15` in progress).

> **Build note:** the project is a Delphi/Object Pascal VCL application. It must be
> compiled with **Delphi 11.3 CE** and the **Ararat Synapse** library (see
> `README.md` → *Project build*). All changes below were made by static review and
> were **not** compiled in this environment (no Delphi/Synapse on Linux), so a test
> build is required. Everything is source-only.

---

## Batch 1 — commit `42ba965`

### 1. New feature — "Lock current circuit"

Implements feature request [#38](https://github.com/abysshint/tor-control-panel/issues/38).

A new menu item **"Lock current circuit"** was added to the drop-down menu of the
`Change Circuit` button. While the lock is active:

* the `Change Circuit` tray menu item is disabled (the split button stays clickable
  so the drop-down can still be opened to unlock);
* the automatic rotation timer no longer closes the circuit;
* the state is shown in the tray hint and persisted in `settings.ini`
  (`[Circuits] LockCircuit=1`);
* clicking `Change Circuit` while locked shows a notification instead of changing
  the circuit.

### 2. Bug fixes (12)

All in `source/Functions.pas` unless noted.

| # | Function | Problem | Fix |
|---|----------|---------|-----|
| 1 | `CheckFileEncoding` | `SetLength(Hdr, 2)` followed by `ReadBuffer(Hdr[1], 3)` wrote past the end of the string, and the UTF-8 BOM comparison (`'BBEFBF'`) could never match. The BOM check was effectively dead and the overrun could corrupt the heap. | Read 3 bytes into a `Byte` array and compare with the real UTF-8 BOM `EF BB BF`. |
| 2 | `SetSettings(MenuControl)` | Saved menu settings under the key `mi…` while `GetSettings(MenuControl)` read the key `…` (prefix stripped). Menu options were therefore never restored. | Use the `mi` prefix when saving, matching the reader. |
| 3 | `StrToHex` | `IntToHex(Integer(c), 2)` returns more than 2 digits for characters > 255, breaking the fixed-width hex encoding used by `HexToStr`, `Crypt`/`Decrypt` and `FileGetString(…, True)`. | Mask to a byte: `IntToHex(Ord(c) and $FF, 2)`. |
| 4 | `ExtractDomain` | `Pos('.$', Result)` searches for the literal two-character sequence `.$` and never matches, so a trailing root dot was never stripped from host names. | Strip a trailing `.` explicitly. |
| 5 | `TryParseTarget` | Same malformed `Pos('.$', …)` test; for `.exit` targets without a separating dot the host name lost one character. | Test the character immediately before the 40-character fingerprint and slice accordingly. |
| 6 | `ValidHash(HashStr, HashLength)` | Indexed `HashStr[1..HashLength]` without checking the actual length (out-of-bounds read for short input). | Return `False` when `Length(HashStr) < HashLength`. |
| 7 | `BytesFormat` | `Prefixes[i]` could be indexed out of bounds for absurdly large values. | Clamp `i` to `High(Prefixes)`. |
| 8 | `ExecuteProcess` | `PROCESS_INFORMATION` was not initialized; when `CreateProcess` failed the code still called `CloseHandle(PI.hThread)` on garbage, and the read pipe handle leaked. | Zero-fill `PI`, close `hThread` only on success, close `hStdOutRead` on failure. |
| 9 | `GetPeData` | Reading a truncated / non-PE file could raise a read error and propagate out of `GetFileID`. | Check the file size before every read and reject negative `_lfanew`. |
| 10 | `FileGetString` | `BlockRead(F, Buf[0], 0)` on an empty file accessed `Buf[0]` of a zero-length array. | Skip the read when the file size is zero. |
| 11 | `DeleteFiles` | `SearchRec.Name[1]` was read without checking for an empty name. | Guard with `SearchRec.Name <> ''`. |
| 12 | `IpToMask` | Invalid / non-IPv4 input produced uninitialized octets; the `SetLength` call was dead code. | Validate `IsIPv4` and `Mask <= 32`, remove the dead `SetLength`. |

---

## Batch 2 — commit `5605cd8`

### 3. New feature — download the bridge list from a URL

Implements feature request [#16](https://github.com/abysshint/tor-control-panel/issues/16).

A new menu item **"Download bridges from a file by link…"** was added to the
`Get bridges` submenu (`miGetBridges`). It asks for a URL (persisted as
`[Network] BridgesUrl`), downloads it in a background thread
(`TBridgeListDownloadThread`, modelled on the existing `TSendHttpThread`), and:

* keeps only lines that are valid bridge lines (`ValidBridge`);
* compares the result against `[Network] BridgesUrlHash` — **Tor is restarted only
  when the list actually changed**;
* applies the list through `SaveBridgesData` (so `settings.ini` and the Tor config
  are updated) and shows a balloon with the outcome.

The download honours the existing proxy selection (`miCheckIpProxyAuto` /
`miCheckIpProxySocks` / `miCheckIpProxyHttp`), i.e. it can go direct, through the
SOCKS port or through the HTTP tunnel port.

New translation IDs: `711`–`717`.

### 4. "MaxCircuitDirtiness" now actually does something

Issue [#38.2](https://github.com/abysshint/tor-control-panel/issues/38) reports that
*"Change a circuit that exists more than N seconds"* is ineffective.

* `tmUpdateIp` (whose interval already equals `udMaxCircuitDirtiness`) now closes the
  current exit circuit when it fires — **but only if the circuit has no active
  streams**, so downloads and other long-lived connections are never interrupted.
* The rotation is skipped entirely while **Lock current circuit** is active.
* The timer interval is re-applied when the options are saved, so changing the value
  in the UI takes effect without restarting Tor.
* A hint was added to `lbMaxCircuitDirtiness` explaining the real semantics
  (new translation ID `710`).

### 5. "Change Circuit" works without the built-in proxy

`ChangeCircuit` was gated on `UsedProxyType <> ptNone` (the built-in SOCKS/HTTP
proxy being enabled). Users who disable that proxy got a button that only blinked
the cursor and never changed anything. The gate is now simply
`(ConnectState = 2) and (Circuit <> '')`.

### 6. `ClearRouters` CIDR comparison

In the `IPv4CidrNodes` branch, `Data <> Item.Value` compared the CIDR's new type set
against the type set of an unrelated `NodesDic` entry (the loop variable of the
previous loop, undefined when `NodesDic` is empty). It now compares against
`IPv4Cidrs[i].Value`, so removing a node type from a CIDR list is applied
consistently.

---

## Batch 3 — commit `1be004e` (Farsi) + network options

### 7. Persian (فارسی) translation

A complete `[فارسی]` section was added to `source/Translations.ini`
(`Locale=1065`, `UseDefaultCountries=0` + a Persian `[DefaultCountries]` table so
country names are also translated). It contains all **618** message IDs
(`100`–`720`), matching the English section key-for-key. The language appears in
the language selector automatically (`GetLangList` reads every section except
`DefaultCountries`).

### 8. New network options (from the Tor Project research)

Two opt-in `torrc` options that TCP did not expose, added as a **"Network options"**
submenu in the tray menu (created at runtime, like `miLockCircuit`):

| Menu item | torrc | Effect |
|-----------|-------|--------|
| Isolate streams by destination | `SocksPort … IsolateDestAddr IsolateDestPort` | every destination (host:port) gets its own circuit, so distinct sites cannot be linked through a shared exit circuit |
| Automap .onion addresses | `AutomapHostsOnResolve 1` | legacy applications that cannot speak SOCKS5h can still reach onion services via the virtual address range |

Both are persisted in `settings.ini` (`[Network] IsolateDest`, `[Network] AutomapHosts`),
applied on load and on `ApplyOptions`, and written into the generated `torrc`.
New translation IDs: `718`–`720`.

### 9. Tor Project research — findings and proposals

Web research (Tor Project blog/newsletter, tor daemon changelog, tor manual,
Tor Browser 16 release notes) produced the following. Items marked **done** are
already implemented above; the rest are proposals for a future batch.

**Already in TCP:** Conflux (`ConfluxEnabled`/`ConfluxClientUX`), Vanguards
(`VanguardsLiteEnabled`, `HSLayer2Nodes`/`HSLayer3Nodes`), pluggable transports
(Snowflake, obfs4, webtunnel, conjure, meek), fallback directories,
`MaxCircuitDirtiness`, `NewCircuitPeriod`, `CircuitBuildTimeout`, `SocksTimeout`,
`ConnectionPadding`/`CircuitPadding`, `ReachableAddresses`.

**Relevant Tor Project news (2026):**

* **Tor 0.4.8 is end-of-life** (September 1, 2026); **0.4.9.x is the current
  stable line**. 0.4.9 drops obsolete directory data, which reduces client
  bandwidth and speeds up bootstrap. → *Proposal: warn when the bundled
  `tor.exe` reports a version below 0.4.9, with a link to the download page
  (TCP already has `CheckFileVersion` and `ShellOpen(DownloadUrl)`).*
* **Tor Browser 16.0** (Oct 2026): redesigned settings, optional **generic window
  titles** (`privacy.exposeContentTitleInWindow`) so other programs cannot read
  the page title, and a rebuilt Connection/Security-level UI. → *Not applicable
  to TCP (its window title is static), but the "generic title" idea could be
  reused if the title ever shows the exit IP/country.*
* **Tor VPN Beta (Android)**: per-app circuit isolation, no logging. → *The
  per-destination isolation added in batch 3 is the desktop equivalent.*
* **Arti** (Rust Tor) is progressing toward relay/directory-authority support;
  **Counter Galois Onion** encryption and **onion-service proof-of-work**
  (`HiddenServicePoWDefensesEnabled`, prop327) are the notable new mechanisms.
  → *Proposal: expose `HiddenServicePoWDefensesEnabled` for TCP's onion services.*
* **Snowflake Volunteer** app and the refreshed Snowflake website aim at
  censorship circumvention; TCP already ships Snowflake bridges.

**Other `torrc` options TCP does not expose yet (candidates):**
`ClientUseIPv4` / `ClientUseIPv6` / `ClientPreferIPv6ORPort` / `ClientPreferIPv6DirPort`,
`AutomapHostsSuffixes`, `VirtualAddrNetworkIPv4`/`IPv6`, `SocksPolicy`,
`CircuitStreamTimeout`, `CircuitsAvailableTimeout`, `GuardLifetime`,
`NumEntryGuards`, `NumDirectoryGuards`, `PathsNeededToBuildCircuits`,
`HiddenServicePoWDefensesEnabled`.

---

## Files changed

Batch 1:

```
source/Changelog.txt    | 13 ++++++++++
source/Functions.pas    | 64 +++++++++++++++++++++++++++------
source/Languages.pas    |  4 ++++
source/Main.pas         | 51 ++++++++++++++++++++++++++++++--
source/Translations.ini |  2 ++
```

Batch 2:

```
source/Changelog.txt    |  6 ++
source/Languages.pas    | 10 +++-
source/Main.pas         | 180 +++++++++++++++++++++++++++++++++++++++++++++---
source/Translations.ini |  8 ++```

Batch 3:

```
IMPROVEMENTS.md         |  ++++ (this section)
source/Changelog.txt    |  2 ++
source/Languages.pas    |  6 ++
source/Main.pas         |  ~75 ++
source/Translations.ini |  +6 (fa) +6 (en)
```

---

## Not done / needs runtime verification

* **#38.3 / #42 — favourites list contents lost, "Enable" unchecked, filter mode
  reverting to "Selected countries".** The cascade is real and reproducible by
  description, but its root cause could not be pinned down by static reading alone
  (it requires watching `NodesDic` / `lbFavorites*.Tag` across a live consensus
  update). It should be reproduced under a debugger before changing
  `CheckFilterMode` / `CheckFavoritesState`.
* **#21 — IP-range blacklist.** Largely already available: the "Excluded nodes" list
  accepts CIDRs and is matched through the `TIPv4RadixTree` engine in `ClassData.pas`.
* **HTTPS support** depends on the external OpenSSL libraries that ship with the
  Tor Expert Bundle / Synapse; the new download thread uses the same `THTTPSend`
  path as the existing IP check, but this must be confirmed in a real build.
* No CI/build automation exists; a test build with Delphi 11.3 CE + Synapse is the
  acceptance gate for all of the above.
