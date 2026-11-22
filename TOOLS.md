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

## Crate and binary names in `ur-project` (applied 2026-11-22)

Every crate has a Smech Labs **package name** and every binary a Smech Labs
**binary name**. Crate folders and the in-code crate names (`[lib] name`,
and the dependency keys other crates use) keep the upstream names, so the
fork still rebases onto Ur (naming rule 2). Format and protocol identifiers
are unchanged (rule 3).

| Folder (upstream package) | Package |
|---|---|
| `autobuilder-api` | `smech-autobuild-api` |
| `autobuilder-classify` | `smech-autobuild-classify` |
| `autobuilder-core` | `smech-autobuild-core` |
| `autobuilder-crate` | `smech-autobuild-crate` |
| `autobuilder-cve` | `smech-autobuild-cve` |
| `autobuilder-deps` | `smech-autobuild-deps` |
| `autobuilder-license` | `smech-autobuild-license` |
| `autobuilder-malware` | `smech-autobuild-malware` |
| `autobuilder-patch` | `smech-autobuild-patch` |
| `autobuilder-probe-autotools` | `smech-autobuild-probe-autotools` |
| `autobuilder-probe-cargo` | `smech-autobuild-probe-cargo` |
| `autobuilder-probe-cmake` | `smech-autobuild-probe-cmake` |
| `autobuilder-probe-gem` | `smech-autobuild-probe-gem` |
| `autobuilder-probe-go` | `smech-autobuild-probe-go` |
| `autobuilder-probe-gradle` | `smech-autobuild-probe-gradle` |
| `autobuilder-probe-make` | `smech-autobuild-probe-make` |
| `autobuilder-probe-maven` | `smech-autobuild-probe-maven` |
| `autobuilder-probe-meson` | `smech-autobuild-probe-meson` |
| `autobuilder-probe-npm` | `smech-autobuild-probe-npm` |
| `autobuilder-probe-pep517` | `smech-autobuild-probe-pep517` |
| `autobuilder-probe-perl` | `smech-autobuild-probe-perl` |
| `autobuilder-probe-rustcrate` | `smech-autobuild-probe-rustcrate` |
| `autobuilder-probe-setuptools` | `smech-autobuild-probe-setuptools` |
| `autobuilder-probe-yarn` | `smech-autobuild-probe-yarn` |
| `autobuilder-probes` | `smech-autobuild-probes` |
| `autobuilder-rebuild` | `smech-autobuild-rebuild` |
| `bump-watcher` | `smech-bump-watcher` |
| `catalog` | `smech-catalog` |
| `compose-core` | `smech-compose-core` |
| `compose-disk` | `smech-compose-disk` |
| `compose-fhs` | `smech-compose-fhs` |
| `compose-oci` | `smech-compose-oci` |
| `compose-slice` | `smech-compose-slice` |
| `compose-squashfs` | `smech-compose-squashfs` |
| `cve-mcp` | `smech-cve-mcp` |
| `cve-watcher` | `smech-cve-watcher` |
| `deploy-env` | `smech-deploy-env` |
| `designer` | `smech-curate` |
| `dispatch-cli` | `smech-dispatch-cli` |
| `dispatch-token` | `smech-dispatch-token` |
| `dispatch-tui` | `smech-dispatch-tui` |
| `dispatch-web` | `smech-dispatch-web` |
| `dispatcher` | `smech-dispatcher` |
| `elf-read` | `smech-elf-read` |
| `fixed-point` | `smech-fixed-point` |
| `gem-format` | `smech-gem-format` |
| `license-mcp` | `smech-license-mcp` |
| `malware-mcp` | `smech-malware-mcp` |
| `mcp-api-client` | `smech-mcp-api-client` |
| `mcp-stdio` | `smech-mcp-stdio` |
| `net-proxy` | `smech-net-proxy` |
| `opinion-llm` | `smech-opinion-llm` |
| `pkg-build` | `smech-pkg-build` |
| `pkg-cli` | `smech-pkg-cli` |
| `pkg-fetch` | `smech-pkg-fetch` |
| `pkg-fetch-blob` | `smech-pkg-fetch-blob` |
| `pkg-format` | `smech-pkg-format` |
| `pkg-gc` | `smech-pkg-gc` |
| `pkg-install` | `smech-pkg-install` |
| `pkg-lua` | `smech-pkg-lua` |
| `pkg-payload` | `smech-pkg-payload` |
| `pkg-resolve` | `smech-pkg-resolve` |
| `pkg-sandbox` | `smech-pkg-sandbox` |
| `pkg-set` | `smech-pkg-set` |
| `pkg-sign` | `smech-pkg-sign` |
| `pkg-state` | `smech-pkg-state` |
| `pkg-strip` | `smech-pkg-strip` |
| `pkg-sysroot` | `smech-pkg-sysroot` |
| `pkg-tar` | `smech-pkg-tar` |
| `pkg-tuf` | `smech-repo-tuf` |
| `recipe-bundle` | `smech-recipe-bundle` |
| `registry-git` | `smech-registry-git` |
| `registry-layout` | `smech-registry-layout` |
| `repo-layout` | `smech-repo-layout` |
| `repo-search` | `smech-repo-search` |
| `repo-server` | `smech-repo-server` |
| `root-ceremony` | `smech-root-ceremony` |
| `sbom-core` | `smech-sbom-core` |
| `system-tls` | `smech-system-tls` |
| `test-coverage-gate` | `smech-test-coverage-gate` |
| `test-mutation-gate` | `smech-test-mutation-gate` |
| `test-repro` | `smech-test-repro` |
| `triggers-core` | `smech-triggers-core` |
| `triggers-runner` | `smech-triggers-runner` |
| `uds-http` | `smech-uds-http` |
| `uds-http-testserver` | `smech-uds-http-testserver` |
| `upstream-resolver` | `smech-upstream-resolver` |
| `upstream-watcher` | `smech-upstream-watcher` |
| `version-line` | `smech-version-line` |
| `version-stamp` | `smech-version-stamp` |

| Upstream binary | Binary |
|---|---|
| `bump-watcher` | `smech-bump-watcher` |
| `cve-api` | `smech-cve-api` |
| `cve-identity-opinion` | `smech-cve-identity-opinion` |
| `cve-mcp` | `smech-cve-mcp` |
| `cve-watcher` | `smech-cve-watcher` |
| `designer` | `smech-curate` |
| `designer-api` | `smech-curate-api` |
| `designer-mcp` | `smech-curate-mcp` |
| `dispatch` | `smech-dispatch` |
| `dispatch-cli` | `smech-dispatch-cli` |
| `dispatch-tui` | `smech-dispatch-tui` |
| `dispatch-web` | `smech-dispatch-web` |
| `license-api` | `smech-license-api` |
| `license-mcp` | `smech-license-mcp` |
| `license-opinion` | `smech-license-opinion` |
| `malware-api` | `smech-malware-api` |
| `malware-mcp` | `smech-malware-mcp` |
| `pkg` | `smech-pkg` |
| `pkg-install-crash-helper` | `smech-pkg-install-crash-helper` |
| `pkg-state-crash-helper` | `smech-pkg-state-crash-helper` |
| `repo-search` | `smech-repo-search` |
| `root-ceremony` | `smech-root-ceremony` |
| `sandbox-lo-probe` | `smech-sandbox-lo-probe` |
| `sandbox-syscall-probe` | `smech-sandbox-syscall-probe` |
| `test-coverage-gate` | `smech-test-coverage-gate` |
| `test-mutation-gate` | `smech-test-mutation-gate` |
| `upstream-resolver-api` | `smech-upstream-resolver-api` |
| `upstream-resolver-mcp` | `smech-upstream-resolver-mcp` |
| `upstream-watcher` | `smech-upstream-watcher` |

The `dispatch` system user, unit file names and socket paths keep their
upstream names.

## Naming rules

1. **User-facing names change:** product names, repo names, docs, binary names and package names (done for `ur-project`, see the table above).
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
