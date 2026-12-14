<div align="center">

# LankaHealthChain

### Healthcare interoperability with verifiable records and patient-controlled consent

## 🚀 [Live Demo → https://13.202.85.161/](https://13.202.85.161/)


## 🎥 LankaHealthChain – Project Demonstration Videos

Explore LankaHealthChain through two demonstration videos showcasing the platform's real-world use case and application workflows.

### 1. Complete Project Demonstration – Storytelling & User Workflows

[▶️ Watch the Full Project Demonstration on YouTube](https://youtu.be/-K9zvXYaXQA)

A complete, story-driven demonstration of LankaHealthChain, presenting the real-world healthcare interoperability problem and how our solution addresses it. This video covers the project concept, patient and doctor journeys, cross-hospital medical record exchange, and the key features and workflows of the platform.

### 2. Application User Workflow Demonstration

[▶️ Watch the User Workflow Demonstration on YouTube](https://www.youtube.com/watch?v=dp93f7cYQ3s&t=158s)

A focused walkthrough of the application's user workflows, demonstrating how patients, doctors, and other authorized users interact with the platform and use its core functionalities.

**Explore the Live Application:** Use the demo login credentials provided in this repository to access the application and experience the implemented workflows firsthand. You can also explore the Cardano Preprod transactions and verify on-chain record integrity directly through the application.


### Live demo login credentials

For the synthetic-data EC2 demo, all roles use the shared password `LhcDemo2026!`:

| Role | Username | Password |
|---|---|---|
| Patient | `patient` | `LhcDemo2026!` |
| Doctor | `doctor` | `LhcDemo2026!` |
| Network Admin | `admin` | `LhcDemo2026!` |
| Hospital Admin | `hospital` | `LhcDemo2026!` |
| Security Auditor | `auditor` | `LhcDemo2026!` |
| Researcher | `researcher` | `LhcDemo2026!` |

The EC2 login page displays these credentials under **Demo login details**. These simple credentials are for the synthetic demo deployment only.

**Version 0.13.0** · **Apache-2.0** · **Synthetic data only**

Next.js · NestJS · PostgreSQL · Keycloak · Cardano Preprod · Midnight

[Quick start](#quick-start) · [Architecture](#architecture) · [Cardano](#cardano-record-integrity) · [Midnight](#midnight-scoped-consent) · [Verification](#verification-status) · [Documentation](#documentation)

</div>

## Table of Contents

1. [Project Overview](#project-overview)
2. [The Problem](#the-problem)
3. [Our Solution](#our-solution)
4. [Key Features](#key-features)
5. [Target Audience](#target-audience)
6. [System Architecture](#system-architecture)
7. [Cardano Record Integrity](#cardano-record-integrity)
8. [Midnight Scoped Consent](#midnight-scoped-consent)
9. [Technical Stack](#technical-stack)
10. [Quick Start](#quick-start)
11. [Testing and Verification](#testing-and-verification)
12. [Verification Status and Limitations](#verification-status-and-limitations)
13. [Viability and Sustainability](#viability-and-sustainability)
14. [Privacy and Security](#privacy-and-security)
15. [Documentation](#documentation)
16. [Project Structure](#project-structure)
17. [License and Contribution](#license-and-contribution)

---

## 1. Project Overview

LankaHealthChain is an open-source, privacy-preserving healthcare interoperability platform designed to improve medical record exchange between hospitals in Sri Lanka.

The platform addresses fragmented healthcare information by allowing authorized healthcare professionals to access relevant patient records across participating hospitals, subject to patient-controlled consent.

It combines two blockchain technologies with different responsibilities:

| Technology | Responsibility |
|---|---|
| Cardano | Provides verifiable integrity and provenance of medical record revisions through on-chain cryptographic commitments. |
| Midnight | Provides privacy-preserving, scoped patient consent verification through a Compact smart contract. |

The platform follows a federated healthcare architecture. Medical records remain in their respective clinical databases, while blockchain technologies provide independent verification and privacy-preserving authorization mechanisms.

**Our objective:** Enable secure, verifiable and patient-controlled medical record exchange without placing sensitive clinical information on a public blockchain.

> **Important:** This project is a hackathon demonstration using synthetic medical records. It is not a production healthcare system and does not claim to replace Sri Lanka's National Electronic Health Record (NEHR) initiative.

## 2. The Problem

Healthcare information in Sri Lanka can be distributed across different hospitals and healthcare institutions.

For example:

- A patient visits one hospital and receives a diagnosis.
- The patient later visits another hospital for additional treatment.
- The second hospital may not have immediate access to the patient's previous medical history.
- Doctors may need to rely on physical documents or information provided by patients.
- Patients have limited visibility and control over how their medical information is shared.

This fragmentation can create challenges for continuity of care, clinical decision-making and efficient healthcare delivery.

### Our proposed solution

LankaHealthChain introduces a federated medical record exchange system that:

- Connects multiple hospital environments.
- Supports standardized healthcare data exchange using HL7 FHIR.
- Allows patients to approve, reject and revoke scoped access requests.
- Provides cryptographic verification of medical record revisions through Cardano.
- Uses Midnight to demonstrate privacy-preserving consent verification.
- Maintains auditable access and consent events.

## 3. Our Solution

The platform demonstrates a multi-hospital healthcare environment with separate hospital databases and centralized API orchestration.

A patient can receive treatment at one hospital and later authorize a doctor from another hospital to access specific medical information.

### Example scenario

A patient named Arun visits a hospital and receives a medical examination.

1. Hospital A creates and stores Arun's medical record.
2. The record receives a cryptographic integrity commitment.
3. Arun later visits Hospital B.
4. A doctor at Hospital B requests access to a specific medical record type.
5. Arun reviews the request through the Patient Portal.
6. Arun approves or rejects the request.
7. The system checks the doctor's authorization, hospital assignment, requested resource type, purpose and consent validity.
8. Authorized access is granted only while the consent remains active.
9. The doctor can independently verify the integrity of the medical record through Cardano.

The demonstration uses synthetic patient records and simulated hospital environments.

## 4. Key Features

| Feature | Description |
|---|---|
| Multi-hospital interoperability | Demonstrates medical record exchange between separate hospital environments. |
| Patient-controlled consent | Patients can approve, reject and revoke access requests. |
| Scoped authorization | Consent is limited by resource type, purpose, hospital and duration. |
| Cardano record integrity | Medical record revisions are protected by cryptographic commitments and Merkle proofs. |
| Midnight privacy-preserving consent | Demonstrates private consent grant, verification and revocation circuits. |
| Role-based access control | Separate workspaces for patients, doctors, hospital administrators, network administrators, auditors and researchers. |
| HL7 FHIR support | Uses standardized healthcare resource structures. |
| Audit trail | Records consent and access-related events. |
| Automated blockchain submission | Supports automatic Cardano Preprod batch signing and submission. |
| Record revision tracking | Corrections create new versions with independent cryptographic commitments. |
| Verification interface | Doctors and patients can verify record integrity through their respective portals. |

## 5. Target Audience

LankaHealthChain is designed for healthcare interoperability stakeholders, including:

- **Patients:** Individuals who want greater control over access to their medical information.
- **Doctors:** Healthcare professionals who need relevant medical history from other hospitals.
- **Hospitals:** Healthcare institutions seeking secure and standardized information exchange.
- **Hospital Administrators:** Staff responsible for hospital users, records and institutional operations.
- **Healthcare Network Administrators:** Operators managing participating hospitals and network-level configurations.
- **Security Auditors:** Individuals responsible for reviewing integrity, authorization and audit evidence.
- **Healthcare Researchers:** Potential future users of approved, appropriately protected healthcare datasets.

## 6. System Architecture

LankaHealthChain uses a **modular monolith architecture** for the Core API, supported by independent hospital simulator deployments and background workers.

It does not use a centralized public blockchain as a medical-record database.

Each hospital maintains its own clinical data environment. The Core API coordinates authentication, authorization, consent checks, record exchange and integrity verification.

### Architecture principles

1. Medical records remain off-chain.
2. Each hospital has an isolated database environment.
3. The same patient ID is used across hospital enrollments.
4. HL7 FHIR provides standardized medical resource structures.
5. Cardano stores cryptographic batch metadata rather than clinical information.
6. Midnight provides privacy-preserving consent verification.
7. Backend authorization is checked before accessing scoped records.

### Architecture overview

```text
                  PATIENT / DOCTOR
                         |
                         v
                  NEXT.JS FRONTEND
                         |
                         v
                  KEYCLOAK OIDC
                         |
                         v
                    CORE API
                      NESTJS
                         |
           +-------------+-------------+
           |             |             |
           v             v             v
       CONSENT       FHIR RECORDS    AUDIT
       SERVICE         SERVICE       SERVICE
           |             |
           |       +-----+------+
           |       |            |
           v       v            v
        MIDNIGHT  HOSPITAL A  HOSPITAL B
        CONTRACT   DATABASE    DATABASE
           |          |
           |          v
           |      RECORD OUTBOX
           |          |
           |          v
           |     BACKGROUND WORKER
           |          |
           |          v
           |     MERKLE BATCH
           |          |
           |          v
           |      CARDANO
           |      PREPROD
           |
           v
      PRIVATE CONSENT
       VERIFICATION
```

### Role-based portals

| Role | Application path | Source |
|---|---|---|
| Patient | `/patient` | `frontend/src/app/patient` |
| Doctor | `/doctor` | `frontend/src/app/doctor` |
| Network Admin | `/admin` | `frontend/src/app/admin` |
| Hospital Admin | `/hospital-admin` | `frontend/src/app/hospital-admin` |
| Security Auditor | `/auditor` | `frontend/src/app/auditor` |
| Researcher | `/researcher` | `frontend/src/app/researcher` |

### Backend services

| Component | Folder | Responsibility |
|---|---|---|
| Core API | `backend/apps/api` | NestJS, OIDC/RBAC, medical records and scoped consent. |
| Hospital Simulator | `backend/apps/hospital-simulator` | One reusable API with three separate database deployments. |
| Background Worker | `backend/apps/worker` | PostgreSQL outbox, Merkle batch preparation, retries and monitoring. |
| Core Database | `backend/packages/database` | Core Prisma schema, migrations and seed data. |
| Hospital Database | `backend/packages/hospital-database` | Hospital Prisma schema and migrations. |
| Shared Utilities | `backend/packages/shared` | Validation, cryptography, FHIR and access policies. |

### Project layout

```text
LankaHealthChain/
├── frontend/
│   ├── src/app/                 # Six role routes + landing page
│   ├── src/portal-pages/        # Clinical dashboards
│   └── src/lib/auth.ts          # Keycloak PKCE + API client
├── backend/
│   ├── apps/api/                # NestJS API (/api/v1)
│   ├── apps/hospital-simulator/ # Three isolated deployments
│   ├── apps/worker/             # Cardano Merkle preparation
│   └── packages/                # Database and shared packages
├── contracts/
│   ├── cardano/
│   └── midnight/
├── infrastructure/              # Docker, Keycloak, PostgreSQL
├── docs/                         # Technical documentation
├── scripts/                      # Setup and quality checks
├── tests/                        # Unit and integration tests
├── .env.example
├── pnpm-workspace.yaml
└── package.json
```

The frontend and backend are separate folders within one monorepository, not separate repositories. Shared pnpm workspace configuration provides one dependency graph and consistent CI checks.

## 7. Cardano Record Integrity

<em>Cardano is responsible for proving that a specific medical record revision has not been altered after its commitment was created.</em>

### Workflow

```text
Doctor creates or updates a record
              |
              v
       Core API generates
      SHA-256 commitment
              |
              v
       PostgreSQL Outbox
              |
              v
       Background Worker
              |
              v
        Merkle Tree
              |
              v
       Merkle Root / Batch
              |
              v
       Wallet Signature
              |
              v
       Koios Preprod API
              |
              v
       Confirmed Transaction
              |
              v
       Record Verification
```

### How it works

**1. Record creation**

When a doctor saves or corrects a record, the Core API calculates a SHA-256 commitment using the FHIR revision and a private random nonce.

The record index and corresponding outbox job are saved within one database transaction.

For example, correcting a synthetic laboratory result from `120` to `125` creates a new revision with its own commitment and proof.

Implementation:

`backend/apps/api/src/modules/create-record.service.ts`

**2. Merkle batch preparation**

The background worker combines queued commitments into a Merkle tree.

- The Merkle root identifies the batch.
- Each `RecordAnchor` stores the proof connecting a record revision to the batch root.
- `CardanoBatch` tracks the root, record count, transaction hash, submission state and confirmation state.

Implementation:

- `backend/apps/worker/src/anchor-engine.ts`
- `backend/packages/database/prisma/schema.prisma`

**3. Transaction signing and submission**

Mesh builds the transaction using Koios Preprod funding and fee information.

Two signing methods are supported:

- **Manual signing:** A Network Administrator signs through Lace using the Cardano Preprod network.
- **Automatic signing:** A dedicated signer service handles eligible pending batches.

Both methods send a signature witness to the API. The API validates the witness, saves the signed transaction bytes and submits the transaction through Koios.

Retries reuse the same signed transaction.

Implementation:

- `frontend/src/components/cardano-batches.tsx`
- `backend/apps/api/src/modules/cardano-transaction.ts`
- `backend/apps/api/src/modules/cardano.service.ts`

**4. Record verification**

A doctor selects **Verify integrity** in the Your Clinical Records interface.

A patient selects **Verify Cardano** in their timeline.

The API checks:

- The saved revision's cryptographic commitment.
- Its Merkle inclusion proof.
- The corresponding confirmed on-chain batch.
- The transaction metadata.

A public Preprod explorer link allows independent inspection of the transaction.

Implementation:

- `frontend/src/components/cardano-integrity.tsx`
- `frontend/src/portal-pages/patient.tsx`
- `backend/apps/api/src/modules/verification.controller.ts`

### On-chain privacy

Cardano metadata label `1900` contains only:

- `v`
- `alg`
- `root`
- `count`

The following information remains off-chain:

- Medical reports.
- Patient identities.
- Doctor identities.
- Record IDs.
- Private nonces.
- Individual commitments.
- Merkle inclusion proofs.

The signed transaction returns the funding amount to the same address after the test ADA transaction fee.

Implementation: `backend/packages/shared/src/merkle.ts`

### Cardano batch statuses

| Status | Meaning |
|---|---|
| Pending | A batch is ready for an authorized wallet signature. |
| Submitted | The API accepted the witness and queued the signed transaction. Provider acknowledgement may still be pending. |
| Confirmed | Preprod shows the transaction at a depth of at least three blocks, including its own. Metadata and complete batch proofs match. |
| Failed | The batch failed, for example because of an expired transaction or metadata mismatch. |
| Verified | A live verification matched the saved revision's commitment and proof against the confirmed batch. The API returns `onchainVerified: true`. |

### Automatic Cardano batch signing

Automatic signing is supported through a separate signer process.

**Requirements and workflow:**

1. **Fund the project wallet:** Send test ADA to the dedicated Preprod address. The signer requires an ADA-only output of at least 2 tADA.
2. **Scope the service account:** The signer authenticates using a confidential Keycloak client. Its `cardano_operator` role and allowlisted subject grant access to batch endpoints.
3. **Protect signing keys:** Private keys belong to the signer process and must remain outside source control.
4. **Validate before signing:** The signer rebuilds the expected transaction from the funding input, batch root, record count and validity window.
5. **Validate transaction constraints:** It checks the transaction against the expected values, returns change to the project wallet and stays within the fee ceiling.
6. **Confirm:** Koios indexes the submission. The API checks confirmation depth, metadata and Merkle proofs.

Configuration:

```env
CARDANO_NETWORK=preprod
CARDANO_PROVIDER=koios
```

The public Koios API works with `KOIOS_PREPROD_API_TOKEN` unset.

The native signer runs separately from the API and worker.

Additional guides:

- [Manual wallet setup](contracts/cardano/README.md#configure-an-operator)
- [Automatic signer setup](contracts/cardano/README.md#automatic-preprod-signing)
- [Signer process](backend/apps/api/src/cardano-signer.ts)
- [Draft transaction validation](backend/apps/api/src/modules/cardano-signer-wallet.ts)

## 8. Midnight Scoped Consent

<em>Midnight is responsible for privacy-preserving patient consent verification. It complements Cardano rather than duplicating its record-integrity function.</em>

### Consent workflow

| Step | What happens |
|---|---|
| Doctor requests access | The doctor submits the patient, purpose, FHIR resource types and requested access duration. The API associates the request with the verified doctor and hospital assignment. |
| Patient decides | Through `/patient`, the patient approves or rejects the request and can revoke previously granted access. |
| Consent is recorded | Approval starts the consent duration and writes the scoped grant and audit event to PostgreSQL. |
| API verifies access | The API checks the assignment, patient, source and receiving hospitals, purpose, resource type, expiry and revocation. |
| Midnight verification | With `CONSENT_MODE=midnight`, the API also reads the grant from the finalized Midnight ledger head. |

Production mode rejects the synthetic `local-demo` consent mode.

### Example

A patient approves a 60-minute request for `DiagnosticReport` access for a follow-up consultation.

The authorized doctor can read the approved resource type while the grant is active.

If the patient revokes consent or the grant expires, subsequent reads are blocked.

### Implementation references

- [Doctor workspace](frontend/src/portal-pages/doctor.tsx)
- [Patient workspace](frontend/src/portal-pages/patient.tsx)
- [Access request service](backend/apps/api/src/modules/access.service.ts)
- [Consent API documentation](docs/api/endpoints.md)
- [Record access checks](backend/apps/api/src/modules/records.service.ts)
- [Midnight setup guide](MIDNIGHT_SETUP.md)

### Midnight Compact contract

The project includes a Ledger 9 Compact prototype.

The contract derives a pseudorandom grant key using:

- A patient-held secret.
- The contract context.
- A scope commitment.

The `activeGrants` map records the derived key and its boolean state.

The patient-held secret is a private witness designed to remain on a trusted patient device. Medical reports and patient identities are not stored on the ledger.

### Contract circuits

| Circuit | Purpose |
|---|---|
| `grantConsent` | Derives the scoped key and activates the grant. Rejects duplicate active grants. |
| `verifyConsent` | Uses the private witness and scope to check whether the grant is active. |
| `revokeConsent` | Derives the same key and marks an active grant as revoked. |

### Local implementation and proof testing

The local build successfully produced proving and verification material for all three circuits.

The local proof server generated:

- Consent grant proofs.
- Consent verification proofs.
- Consent revocation proofs.

All demonstrations use synthetic inputs.

The landing page also illustrates both blockchain workflows.

Implementation:

- [Compact smart contract](contracts/midnight/compact/medical-consent.compact)
- [Midnight build and proof guide](contracts/midnight/README.md)
- [Browser Merkle exhibit](frontend/src/components/landing/merkle-explorer.tsx)
- [Consent simulation](frontend/src/components/landing/interactive-exhibits.tsx)

**Midnight deployment status:** Compilation, local simulation and proof generation have been completed. Testnet deployment and production wallet integration remain pending.

## 9. Technical Stack

| Layer | Technology | Purpose |
|---|---|---|
| Frontend | Next.js, React, TypeScript | Role-based user interfaces |
| Styling | Tailwind CSS | Responsive application design |
| Backend | NestJS | Modular API and business logic |
| Database | PostgreSQL | Medical record indexes, consent and audit data |
| ORM | Prisma | Database schema and migrations |
| Authentication | Keycloak, OIDC, PKCE | Authentication and role-based authorization |
| Healthcare interoperability | HL7 FHIR R4 | Standardized healthcare resources |
| Blockchain integrity | Cardano, Mesh, Koios | Transaction creation, submission and verification |
| Privacy-preserving blockchain | Midnight, Compact, Midnight.js | Scoped consent and private verification |
| Proof infrastructure | Midnight proof server | Local proof generation and verification |
| Background processing | PostgreSQL outbox and workers | Asynchronous batch preparation and retries |
| Infrastructure | Docker Compose | Local development services |
| Testing | Node.js tests, Vitest, Playwright, Supertest | Automated quality and workflow checks |

## 10. Quick Start

The project can be installed and tested locally using Docker Compose.

> **Important:** The included Compose configuration is intended for local development only. It uses development services, including Keycloak `start-dev` and the Next.js development server. Its ports are localhost-bound. Do not expose this configuration directly to the Internet.

### Prerequisites

- Node.js 22.22.3 or newer within the Node 22 release line.
- pnpm 10.18.0.
- Docker with Docker Compose.
- Internet connectivity for the initial dependency installation and image builds.
- On Windows, Docker Desktop with the WSL2 backend is recommended.

### Step 1: Clone the repository

```bash
git clone https://github.com/CoinCeylon/LankaHealthChain
cd LankaHealthChain
```

### Step 2: Generate local credentials

Run the setup script at the repository root:

```bash
node scripts/setup-local.mjs
```

The script generates unique private passwords in `.env` and a generated Keycloak import under `private/`.

**Never commit `.env`, generated credentials or private Keycloak configuration to GitHub.**

### Step 3: Start the application

```bash
docker compose --env-file .env \
  -f infrastructure/docker/compose.yml \
  -f infrastructure/docker/compose.app.yml \
  up -d --build
```

### Step 4: Check service status

```bash
docker compose --env-file .env \
  -f infrastructure/docker/compose.yml \
  -f infrastructure/docker/compose.app.yml \
  ps
```

### Step 5: Access the application

| Portal | Local URL |
|---|---|
| Patient | http://localhost:3001/patient |
| Doctor | http://localhost:3001/doctor |
| Network Admin | http://localhost:3001/admin |
| Hospital Admin | http://localhost:3001/hospital-admin |
| Security Auditor | http://localhost:3001/auditor |
| Researcher | http://localhost:3001/researcher |
| API documentation (development only) | http://localhost:3000/api/docs |

The installation guide explains all six role routes, generated usernames, migration checks, troubleshooting and PowerShell commands.

**Installation documentation:** [English Installation Guide](docs/installation-guide.md)

### Full dependency installation and build

For a direct workspace installation and build:

```bash
corepack enable
corepack prepare pnpm@10.18.0 --activate

pnpm install --frozen-lockfile
```

Export the four required `NEXT_PUBLIC_*` build variables as explained in the installation guide.

Then execute:

```bash
pnpm build
pnpm check:syntax
```

### Additional setup information

- [Installation and local demo](docs/installation-guide.md)
- [Frontend README](frontend/README.md)
- [Backend README](backend/README.md)
- [Midnight setup](MIDNIGHT_SETUP.md)
- [Cardano setup](contracts/cardano/README.md)

## 11. Testing and Verification

Testing covers source-level validation, unit tests, integration tests, API contract verification, blockchain protocols and local application workflows.

### Source-level checks

Run from the repository root:

```bash
node scripts/qa/config-audit.mjs

node --experimental-strip-types \
  --test tests/unit/*.test.mjs

node --experimental-strip-types \
  --test tests/integration/*.test.mjs

node scripts/qa/verify-openapi.mjs
```

### Full installation and build verification

```bash
corepack enable
corepack prepare pnpm@10.18.0 --activate

pnpm install --frozen-lockfile

pnpm build
pnpm check:syntax
```

The full build requires matching Node.js and pnpm versions, online dependencies and the four required frontend build variables.

### Extended workflow verification

The project includes additional workflow verification covering:

- Hospital lifecycle.
- Multi-hospital clinician workflows.
- Browser-based application testing.
- Blockchain integration checks.
- Synthetic medical record creation and updates.
- Patient consent and authorization workflows.

See:

[Extended Workflow Verification](docs/testing/master-workflow-verification.md)

### Release verification

The v0.13.0 verification report documents the checks completed and known limitations.

[Release Verification Report](docs/testing/RELEASE_VERIFICATION_0.13.md)

## 12. Verification Status and Limitations

Transparency about implementation status is important. The following table distinguishes completed work from remaining deployment requirements.

### Deployment readiness

| Technology | Completed | Remaining |
|---|---|---|
| Cardano | Local protocol tests, live Preprod confirmation through manual Lace signing and automatic signing. | Repeat funded-wallet and record-revision acceptance tests on the target deployment. |
| Midnight | Compact compilation, local contract simulation and loopback proof generation. | Testnet deployment, patient wallet connection, and binding proof verification and current revocation state to each consent-dependent read. |

### Live Cardano Preprod results

The following tests were completed on **6 December 2026** using the local application and synthetic medical records.

| Test | Result | Evidence |
|---|---|---|
| Manual Lace signing | Koios confirmed a synthetic Encounter batch. The Doctor verification API returned `onchainVerified: true`. | [View transaction](https://preprod.cardanoscan.io/transaction/7b033f135736bb743855ec1fe77eeeacc6639c72ce1f1d68e35e58087e82ee9f?tab=metadata) |
| Project wallet funding | The faucet transferred 10,000 tADA to the signer wallet. Koios reported the funding output. | [View transaction](https://preprod.cardanoscan.io/transaction/400f67952af7944ec1faaded6621eb2ed73ab88bec6073dc20f3151135bf6b45) |
| Automatic signing | The Keycloak service account authorized the batch, and the wallet signed without a Lace prompt. The batch reached Confirmed status, and all four revision proofs matched the on-chain root. | [View transaction](https://preprod.cardanoscan.io/transaction/5c076270add6c97cd105408b3c76d05789519d118ecd51afbe76487df8339f5d?tab=metadata) |

These results demonstrate the local application and Cardano Preprod integration.

The target deployment still requires its own funded-wallet acceptance test and managed signing-key configuration.

See the [Deployment Acceptance Checklist](docs/testing/deployment-checklist.md).

### Known limitations

1. The application uses synthetic medical records only.
2. Midnight has been compiled, simulated and locally proven, but testnet deployment remains pending.
3. A production patient wallet integration is not yet complete.
4. Clinical deployment requires additional independent security, privacy and clinical validation.
5. The local Docker Compose environment is not a production deployment configuration.

## 13. Viability and Sustainability

LankaHealthChain is designed around open standards and modular components to support potential long-term adoption.

### Adoption potential

- Hospitals can retain control of their existing clinical databases.
- Standardized HL7 FHIR resources provide a foundation for interoperability.
- Hospital adapters can connect existing or legacy healthcare information systems.
- Patient-controlled consent provides a framework for controlled cross-hospital access.
- Cardano provides independently verifiable integrity evidence.
- Midnight offers a foundation for privacy-preserving authorization.

### Sustainability approach

The project uses open-source technologies and a modular architecture to reduce dependence on proprietary infrastructure.

Potential sustainability approaches include:

- Open-source development and community contributions.
- Integration with existing hospital information systems.
- Collaboration with healthcare institutions and relevant government stakeholders.
- Reusable FHIR-based hospital integration adapters.
- Self-hosted infrastructure for participating institutions.
- Independent security audits and ongoing maintenance.
- Future integration with national healthcare interoperability initiatives, subject to approval and applicable requirements.

### Future development roadmap

| Area | Planned development |
|---|---|
| Midnight | Testnet deployment and production-grade consent verification. |
| Patient wallet | Secure patient-controlled signing and private witness management. |
| Hospital integration | Integration with real hospital information systems through FHIR adapters. |
| Identity | Stronger healthcare identity and provider verification. |
| Security | Independent penetration testing and security audits. |
| Deployment | Production-grade TLS, monitoring, backups and disaster recovery. |
| Healthcare interoperability | Further alignment with Sri Lanka's healthcare interoperability direction and NEHR implementation requirements. |
| Research | Carefully governed, privacy-preserving research capabilities. |

**LankaHealthChain is intended to complement existing healthcare digitalization initiatives, not replace the National Electronic Health Record or existing hospital information systems.**

## 14. Privacy and Security

Privacy is a core design principle.

- No real patient information is included or permitted in this development environment.
- Medical records remain in the Core clinical store or originating legacy hospital database.
- Public Cardano transactions contain batch metadata only.
- Patient identities, doctor identities, reports, record IDs, private nonces and individual commitments are not published on-chain.
- Backend authorization is rechecked before accessing scoped records.
- Synthetic `local-demo` consent is not a production replacement for verified blockchain consent.
- The worker prepares Merkle commitments offline and does not require wallet signing keys.
- Browser applications must not receive server-side secrets.
- Provider endpoints, browser origins and hospital URLs are configurable through environment variables.

### Requirements before real-world deployment

A production deployment would require:

- HTTPS/TLS and secure network configuration.
- Production-grade identity and access management.
- Secure wallet and signing-key management.
- Backup and disaster recovery testing.
- Continuous monitoring and logging.
- Production blockchain integration.
- Independent clinical, privacy and security approval.
- Applicable regulatory and institutional compliance reviews.

## 15. Documentation

The following documentation provides additional technical and operational details.

| Document | Description |
|---|---|
| [Installation and Local Demo](docs/installation-guide.md) | Requirements, installation, six role logins, Docker, tests and troubleshooting. |
| [Project Structure](docs/project-structure.md) | Top-level folders and workspace packages. |
| [Frontend README](frontend/README.md) | Next.js application, six routes and public browser configuration. |
| [Backend README](backend/README.md) | Core API, hospital simulators and background worker. |
| [OpenAPI Contract](docs/api/openapi.yaml) | Source-documented `/api/v1` operations. |
| [API Usage](docs/api/README.md) | Authentication, authorization matrix and Postman instructions. |
| [API Endpoints](docs/api/endpoints.md) | API endpoint documentation. |
| [Database Migrations](docs/database/migrations.md) | Core and hospital schema histories. |
| [Background Processing](docs/architecture/background-processing.md) | Outbox, locking and retry lifecycle. |
| [System Design](docs/architecture/system-design.md) | Architecture and database relationships. |
| [Deployment Checklist](docs/testing/deployment-checklist.md) | Live tests required before deployment claims. |
| [Master Workflow Verification](docs/testing/master-workflow-verification.md) | Extended hospital, browser and blockchain workflow verification. |
| [v0.13.0 Verification Report](docs/testing/RELEASE_VERIFICATION_0.13.md) | Completed checks and known limitations. |
| [Project Structure Guide](docs/project-structure.md) | Repository structure and workspace organization. |
| [Midnight Setup](MIDNIGHT_SETUP.md) | Midnight environment and setup instructions. |
| [Cardano Documentation](contracts/cardano/README.md) | Wallet configuration and automatic Preprod signing. |
| [Midnight Contract Documentation](contracts/midnight/README.md) | Compact compilation and proof generation. |

## 16. Project Information

**Project:** LankaHealthChain

**Team:** Team BlockNova

**Competition:** UniHack 2026

**Blockchain Technologies:** Cardano and Midnight

**License:** Apache License 2.0

**Release:** v0.13.0

**Data:** Synthetic demonstration data only

**Repository:** Official CoinCeylon-assigned UniHack GitHub repository.

### Live application

https://13.202.85.161/

### Demonstration video

https://youtu.be/REPLACE_WITH_YOUR_YOUTUBE_VIDEO_ID

> **Submission reminder:** Replace the YouTube placeholder with the actual accessible demonstration video URL before submitting. The video should demonstrate the patient and doctor journeys, cross-hospital access, consent workflows and Cardano integrity verification.

## 17. License and Contribution

LankaHealthChain is licensed under the Apache License 2.0.

We welcome contributions that improve healthcare interoperability, privacy, security, blockchain integration and open-source sustainability.

- [License](LICENSE)
- [Security Policy](SECURITY.md)
- [Contribution Guidelines](CONTRIBUTING.md)

---

<p align="center">
  <strong>LankaHealthChain</strong>
  <br/>
  Building a more connected, verifiable and patient-controlled healthcare ecosystem.
  <br/><br/>
  <strong>Team BlockNova | UniHack 2026</strong>
  <br/>
  Cardano + Midnight
</p>
