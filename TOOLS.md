# Smech Labs tool registry (SSINCL)

Every tool SSINCL uses, its family, its Smech Labs name, where it came from
and where it lives. Names follow Smech Labs branding (SmechOS, SmechGit, ...).

## Families

| Family | What belongs in it |
|---|---|
| **Burisuxil** | Our modified tools from both SSINCL upstreams: The Ur Project and Clear Linux |
| **Ruritos** | `spk-compile.py` and other legacy SmechOS build tools |
| **Yven** | spk, the `.spkg` package format, and preserved useful utilities |

## Registry

GitLab: every tool in use lives in the **New Smech Tools Group**
(`smech-labs/smech-labs-private/ssincl/new-smech-tools-group/`). The
reference-only forks (autospec, mixer-tools, clr-bundles, common) and this
`stage0` config repo stay directly in `smech-labs/smech-labs-private/ssincl/`.
(Move pending: GitLab blocked the account on 2026-11-21 before the group
could be created.)

### Burisuxil: from The Ur Project

| Smech Labs name | Upstream name | Role | Repo | License |
|---|---|---|---|---|
| **SmechDispatch** | dispatcher, dispatch-cli, dispatch-web, dispatch-tui | Build orchestration: scheduler, workers, web and TUI views | `ur-project` | GPL-3.0-or-later |
| **SmechAutobuild** | autobuilder-* (core, api, probes, ...) | Recipe generation and the build pipeline | `ur-project` | GPL-3.0-or-later |
| **SmechPkgCore** | pkg-* libraries (pkg-build, pkg-resolve, pkg-sysroot, pkg-install, ...) | Package build, resolution and sysroot internals | `ur-project` | GPL-3.0-or-later |
| **SmechCompose** | compose-* | Release, disk, OCI and installer image composition | `ur-project` | GPL-3.0-or-later |
| **SmechRepo** | repo-*, pkg-tuf | Repository publishing and TUF signing | `ur-project` | GPL-3.0-or-later |
| **SmechCurate** | designer | CVE and license curation UI | `ur-project` | GPL-3.0-or-later |
| **SmechBoot** | boot-manager | Kernels, initrds, boot entries | `smechboot` | GPL-3.0-or-later |
| **SmechTrust** | ca-trust | Certificate store | `smechtrust` | GPL-3.0-or-later |
| **SmechFirstboot** | instance-setup | First-boot configuration (cloud-init-like) | `smechfirstboot` | GPL-3.0-or-later |
| **SmechGuard** | flagger | Brute-force blocker (fail2ban-like) | `smechguard` | GPL-3.0-or-later |

### Burisuxil: from Clear Linux

| Smech Labs name | Upstream name | Role | Repo | License |
|---|---|---|---|---|
| **SmechOristall** | clr-installer | OS installer, moving from swupd to spk | `smechoristall` | GPL-3.0 |
| **SmechFactory** | clr-distro-factory | Release pipeline | `smechfactory` | Mixed: 17 Apache-2.0 files, 12 untagged (plan §10) |
| (unchanged) | autospec, mixer-tools, clr-bundles, common | Reference-only forks, not shipped (plan D1/D2) | same names | per upstream |

### Yven

| Name | Role | Repo | License |
|---|---|---|---|
| **spk** | Smech Package Keeper: the package client | Smech-Labs/spk | MIT |
| **.spkg** | Package format, v1 frozen in `SPKG.md` | (spec in `spkg`) | MIT |
| **spkg** (crate) | `.spkg` v1 reference implementation | `spkg` | MIT |

### Ruritos

| Name | Role | Repo |
|---|---|---|
| **spk-compile.py** | SmechOS RC4 build script | smechdeploy |

### Build tooling, family not assigned yet

| Smech Labs name | Former name | Role | Repo | License |
|---|---|---|---|---|
| **SmechToolchain** | ctng | Drives crosstool-NG from Rust (newest release, GPG-checked, offline builds) | `smechtoolchain` | MIT |
| **SmechStage0** | boot0 | Stage0 runner: sandboxed DAG builds into signed `.spkg`, rule-5 ELF gate; retired after P3 | `smechstage0` | MIT |

## Naming rules

1. **User-facing names change:** product names, repo names, docs, and (step by step) binary and package names.
2. **Internal crate folders in `ur-project` keep their upstream names.** The fork is a soft fork rebased on Ur's `main` (plan D5). Renaming about 80 crate folders would turn every rebase into conflicts. This registry is the mapping.
3. **Format and protocol identifiers stay stable.** These include `boot0-built-by-v1`, the `boot0:` prefix in `built-by`, and the `.spkg` signature domains. Build records and caches are keyed on them, so changing them would silently invalidate every build.
4. **New names go through a quick check before use:** slang/slur search, native-speaker read-aloud, trademark search, package-name availability.

## Credits: who the original work belongs to

| Tools | Original owners |
|---|---|
| SmechDispatch, SmechAutobuild, SmechPkgCore, SmechCompose, SmechRepo, SmechCurate, SmechBoot, SmechTrust, SmechFirstboot, SmechGuard | **The Ur Project** by **Auke Kok (sofar)** and contributors, GPL-3.0-or-later |
| SmechOristall, SmechFactory, and the reference forks (autospec, mixer-tools, clr-bundles, common) | **Clear Linux OS**, copyright **Intel Corporation**, and the Clear Linux team and contributors |
| SmechToolchain drives crosstool-NG | **crosstool-NG**: created by Yann E. MORIN, maintained by the crosstool-NG project (Chris Packham signs releases), GPL-2.0 |
| SmechStage0 runs on | **bubblewrap**, the **Alpine Linux** seed, crosstool-NG, and the Rust crates in each `DEPENDENCY-LICENSES.md` |
| spk, `.spkg`, spkg, spk-compile.py, SmechToolchain and SmechStage0 code | **Smech Labs** |

Renaming a fork never removes upstream copyright or license notices; each
fork's `SMECH.md` repeats its credits.
