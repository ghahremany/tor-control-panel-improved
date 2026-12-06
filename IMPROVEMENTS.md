# Tor Control Panel — Improvement Batch

This document describes a batch of bug fixes and one new feature applied on top of
`main` (commit `7bdb827`, version `2.6.5.15` in progress).

> **Build note:** the project is a Delphi/Object Pascal VCL application. It must be
> compiled with **Delphi 11.3 CE** and the **Ararat Synapse** library (see
> `README.md` → *Project build*). The changes below were made by static review and
> were **not** compiled in this environment, so a test build is required.

---

## 1. New feature — "Lock current circuit"

Implements feature request [#38](https://github.com/abysshint/tor-control-panel/issues/38).

A new menu item **"Lock current circuit"** was added to the drop-down menu of the
`Change Circuit` button. While the lock is active:

* the `Change Circuit` button / tray menu item are disabled (the split button stays
  clickable so the drop-down can still be opened to unlock);
* the automatic IP-check timer (`tmUpdateIp`) is stopped, so the program no longer
  triggers circuit rotation;
* the current exit node / IP is kept;
* the state is shown in the tray hint and persisted in `settings.ini`
  (`[Circuits] LockCircuit=1`);
* clicking `Change Circuit` while locked shows a notification instead of changing
  the circuit.

New translation IDs: `708` (caption) and `709` (hint/notification).

---

## 2. Bug fixes

All fixes are in `source/Functions.pas` unless noted.

| # | Function | Problem | Fix |
|---|----------|---------|-----|
| 1 | `CheckFileEncoding` | `SetLength(Hdr, 2)` followed by `ReadBuffer(Hdr[1], 3)` wrote past the end of the string, and the UTF-8 BOM comparison (`'BBEFBF'`) could never match. The BOM check was effectively dead and the buffer overrun could corrupt the heap. | Read 3 bytes into a `Byte` array and compare with the real UTF-8 BOM `EF BB BF`. |
| 2 | `SetSettings(MenuControl)` | Saved menu settings under the key `mi…` while `GetSettings(MenuControl)` read the key `…` (prefix stripped). Menu options were therefore never restored. | Use the `mi` prefix when saving, matching the reader. |
| 3 | `StrToHex` | `IntToHex(Integer(c), 2)` returns more than 2 digits for characters > 255, breaking the fixed-width hex encoding used by `HexToStr`, `Crypt`/`Decrypt` and `FileGetString(…, True)`. | Mask to a byte: `IntToHex(Ord(c) and $FF, 2)` (identical result for all existing ASCII/Latin-1 data). |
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

## 3. Files changed

```
source/Changelog.txt    | 13 ++++++++++
source/Functions.pas    | 64 +++++++++++++++++++++++++++------
source/Languages.pas    |  4 ++++
source/Main.pas         | 51 ++++++++++++++++++++++++++++++--
source/Translations.ini |  2 ++
```

---

## 4. Suggested next steps (not done here)

* Add a Persian (`فارسی`, Locale 1065) section to `Translations.ini`.
* Add an automated build/lint step (the project currently has no CI).
* Consider a reproducible-build story for the pre-built binaries.
