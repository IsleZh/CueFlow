# Collaboration Shapes & Heterogeneous Compatibility Hints

Reference for `workflow-builder`. CueFlow is a general coordination protocol that **does not prescribe or restrict the user's choice of tools, execution hosts, or delivery carriers**; use these hints only to ensure the protocol stays out of the way.

## 1. Three Common Node Shapes

1. **Standard Protocol** (`task-worker` + expert skill): `orchestrator` sends a structured dispatch order and collects artifact references plus a concise receipt.
2. **Native-SOP Black Box** (existing specialist or Bot with a fixed internal process): do not rewrite its internal flow; `orchestrator` translates inputs and verifies outputs against acceptance criteria.
3. **Interactive Clarification** (planning or design roles that ask questions before starting): supply full known context upfront; `orchestrator` answers known factual questions from the blueprint and escalates only real preference or scope decisions to the user (recommended cap: 2 rounds).

## 2. General Compatibility Hints (Note in Blueprint Only When Needed)

- **Tools**: Local CLIs, external coding harnesses, HTTP APIs/MCPs, browsers, and desktop GUIs are all supported. Stable APIs or headless CLIs generally carry less friction than GUIs, but never over-constrain the agent's choice.
- **Mutable-Resource Isolation**: Nodes that do not contend for the same mutable resource (same directory, shared auth session, or interactive desktop) can run in parallel; contending nodes run in series. Distinct hosts (cloud PCs, VMs, isolated desktops) can run safely in parallel per host.
- **Artifact Delivery**:
  - Same-host shared workspace defaults to `.workflow-runs/<run-id>/artifacts/`.
  - Cross-host or cloud delivery supports **Git delivery** (isolated branch + commit SHA), **cloud-drive delivery** (isolated folder + shared link/manifest), or any agreed carrier—requiring only that **downstream nodes can access the artifact and ephemeral hosts externalize outputs before completion**.
- **Security & Human Handoff**: Pass credential environment variable names or named accounts instead of plaintext secrets; whenever human interaction or high-risk external confirmation is required, pause in place for `Awaiting Human Handoff`.
