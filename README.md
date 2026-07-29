# AWS Architecture Diagram Generation Skill

Generate presentation-grade AWS architecture diagrams as Draw.io (`.drawio`) XML files using the official `mxgraph.aws4` icon set.

## What This Skill Does

When activated, an AI agent will:

1. Gather your architecture requirements (services, topology, data flow)
2. Generate a grid-aligned, left-to-right `.drawio` diagram with nested AWS containers
3. Color-code edges by relationship type (network, security, monitoring)
4. Optionally export to PNG via the Draw.io Desktop CLI

## Installation

Unzip the release artifact into your skills directory:

```bash
unzip aws-architecture-diagram-generation-v1.0.0.zip -d ~/.kiro/skills/
```

Or clone this repository directly:

```bash
git clone <repo-url> ~/.kiro/skills/aws-architecture-diagram-generation
```

## Usage

Ask your AI agent to create an AWS architecture diagram. Example prompts:

- "Create a diagram showing a serverless API with API Gateway, Lambda, and DynamoDB"
- "Visualize my VPC with public and private subnets across two AZs"
- "Draw an architecture for a web app with CloudFront, ALB, ECS, and Aurora"

## PNG Export

If you have [Draw.io Desktop](https://github.com/jgraph/drawio-desktop/releases) installed:

```bash
# macOS / Linux
./scripts/export-png.sh diagrams/my-architecture.drawio

# Windows (PowerShell)
.\scripts\export-png.ps1 -InputFile diagrams\my-architecture.drawio
```

## Building a Release

```bash
./scripts/package-release.sh
```

Produces `dist/aws-architecture-diagram-generation-v1.0.0.zip` ready to share.

## Contents

| Path | Description |
|------|-------------|
| `SKILL.md` | Skill definition (activation triggers, instructions, constraints) |
| `references/aws-icon-reference.md` | 120+ AWS service icon names and style templates |
| `assets/basic-vpc-template.drawio` | Working example diagram |
| `scripts/export-png.sh` | PNG export (bash) |
| `scripts/export-png.ps1` | PNG export (PowerShell) |
| `scripts/package-release.sh` | Build distributable zip |

## License

MIT
