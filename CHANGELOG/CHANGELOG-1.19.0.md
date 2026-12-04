<!--toc-->

# v1.19.0

## Changelog since v1.18.0

## Known Issues

## Changes by Kind

### Deprecation

- The standalone `repctl` CLI is deprecated as of CSM v1.19.0. It continues to be built, tested, released, and supported alongside `dellctl` through CSM v1.21. Repctl maintenance is limited to bug and security fixes during CSM v1.19-v1.21. New automation should use `dellctl replication` (or its `dellctl repl` alias); retirement is a separately approved follow-up after CSM v1.21.
- `repctl --help` displays the deprecation notice and directs users to the dellctl replication command group.

### Features

- `dellctl install --modules replication` remains the Day-0 replication installation and setup flow.
- `dellctl replication` now provides Day-2 replication management, including resource queries, connectivity injection, StorageClass/PVC creation, Secret editing, failover/failback/reprotect/swap, snapshots, maintenance actions, and storage migration.
- The [Dell CSM Replication CLI Guide](../../docs/v1.19.0/end-user/dellctl-replication-guide-v1.19.0-End-User.md) documents the dellctl command surface and the repctl deprecation through CSM v1.21.
- The root product release continues to build and attach `repctl` through CSM v1.21. Repctl maintenance is limited to bug and security fixes during CSM v1.19-v1.21; retirement requires separate approval after CSM v1.21. `dellctl` is uploaded through the existing dellctl release workflow after Red Hat certification.

### Bugs

### Other

- No mandatory cluster-store migration or prescribed customer migration procedure is required by this release documentation. Customers should update pipelines and new automation to use dellctl during the CSM v1.19-v1.21 support window.
