# Candidate checkpoint

Base commit 7e63e21b67f262aa843e77bea85b6980263ce247. Candidate revision is the commit containing this entry. Both Windows jobs run on branch push.

All 409 private export rows were reviewed locally. They represent 676 observations (638 incoming, 38 outgoing). Of 145 failed observations, 140 were offline, four were rejected during semantic checks and one was attributed to online services.

| Primary review category | Rows | Observations |
|---|---:|---:|
| Already in target language | 18 | 80 |
| Plausible meaning | 173 | 335 |
| No result, other categories excluded | 24 | 44 |
| Commands or technical fragments | 8 | 14 |
| Emotions | 35 | 42 |
| Possible partial drafts | 12 | 15 |
| Names in context | 58 | 60 |
| Ambiguous | 55 | 57 |
| Short or language-sensitive | 12 | 14 |
| Game context | 14 | 15 |

Same offline replay before and after: 78 → 105 locally resolved rows, 163 → 259 weighted observations. These measure local coverage, not semantic accuracy. All eleven selected problem phrases resolved locally after the change. Pack v4 contains 227 entries. Shared distribution stays at v3 pending acceptance.

Local suite: 322 passed, 7 skipped, 57 subtests passed. WAL migration merged committed observations from two profiles exactly once, excluded an open transaction and passed integrity_check. Other changes include manual ZIP export, suggested dated name, privacy filtering, SQLite counts, opt-in experience recording and background dictionary refresh.

Release gates: verify both Windows results on the candidate commit, installer checksum, signed update manifests, and the original v1.17.4 update flow. Existing installer CI exercises installation over the original release; this alone does not prove in-app update discovery. Keep PRs in draft until owner acceptance. Review the chain PR 9 → premium-ui-redesign (PR 8) → wwii-simple-home-rc4 → main before merging. Build and verify the actual merge SHA before activating stable.

Second checkpoint follows 8b1814d09506088a9e3650fbc2fbd1426c3242c7. Added the v1.17.4-compatible Qt ZIP and legacy manifest. Installer CI invokes the original shipped updater against a file URI and checks the installed binary digest. This exercises the updater separately from release discovery. Production signature verification and public discovery require the approved signing/release workflow. An installation upgraded through ZIP retains the old Windows uninstall registration until the full installer runs. Run the verified installer in the same folder to refresh registration. Standalone Linux synthetic guard 32/32. Two-worker burst p95 was 410 ms with a 50 ms simulated provider.
Final local run: 323 passed, 7 platform skips, 69 subtests passed. The screenshots in the three galleries are captures from the running localized application.
Windows on 8884802: quick smoke passed. The isolated bridge left a process holding the default Qt profile. Corrected path matching, validated the actual spawned executable and moved that test after shortcut acceptance. Qt fallback file chooser exposed a selected URL but left the visible name field blank. The replacement save dialog passed a visible filename, cancellation, manual rename and ZIP round trip.

Owner accepted gameplay at effe4f4c052e810f3b28d740976befcfd71e12c8. Release preparation preserves the executable name, embeds the public Windows product name, displays signed notes in three languages and captures the update dialog. The localized dialog test passed locally. Remaining gates are Windows checks on this revision, owner-selected signature preflight, then explicit authorization for merge and stable activation. RCON is deferred.

Stable authorization received after the verified 69336db candidate (both Windows workflows and production signature preflight passed). The old ZIP left the v1.17.4 registration and uninstall log in place. The signed bridge ZIP now carries the full installer and a checksum-pinned launcher under the filename the original updater expects. The final Windows gate exercises the original updater, checks the real registration and shortcuts, and uninstalls while preserving profiles. Build and sign again on the merged SHA before activation.
