---
name: aws-architecture-diagram-generation
description: >
  Generates presentation-grade AWS architecture diagrams as Draw.io (.drawio) XML files
  using the official mxgraph.aws4 icon set. Produces clean, grid-aligned, left-to-right
  flow diagrams with nested container groups (Cloud, VPC, subnets), color-coded orthogonal
  edges, and proper legends. Use when asked to create, visualize, or update an AWS
  architecture diagram, infrastructure topology, or service map.
license: MIT
compatibility: >
  Requires Draw.io Desktop CLI for PNG export (optional). Works on Windows, macOS, and Linux.
  No runtime dependencies for .drawio XML generation.
metadata:
  author: organization
  version: "1.0.0"
  category: architecture
  tags: aws drawio diagram architecture visualization infrastructure
allowed-tools: fs_write fs_append str_replace read_file execute_pwsh
---

# AWS Architecture Diagram Generation

Generate clean, presentation-grade AWS architecture diagrams as Draw.io (`.drawio`) source files using the official `mxgraph.aws4` icon set.

## When to Activate

- User asks to create, generate, or draw an AWS architecture diagram
- User asks to visualize an AWS infrastructure or service topology
- User provides a system description and wants a visual diagram
- User asks to update or modify an existing `.drawio` AWS diagram
- Keywords: diagram, architecture, draw, visualize, topology, infrastructure map

## Inputs to Gather

Before generating, confirm:

1. **Architecture scope** — Which AWS services/components are involved?
2. **Network topology** — VPC, subnets (public/private), multi-AZ?
3. **Data flow** — What talks to what, and via which protocol?
4. **Security boundaries** — Security groups, encryption, IAM?
5. **Output location** — Where to save the `.drawio` and `.png`?

If the user provides enough detail, proceed directly. Otherwise ask clarifying questions.

## Step-by-Step Instructions

### Step 1: Plan the Layout

Before writing any XML:

- Identify all container groups (AWS Cloud, Region, VPC, Subnets, AZs)
- List all resource icons needed (check `references/aws-icon-reference.md` for correct `resIcon` values)
- Map data flow left-to-right (external → AWS boundary → internal)
- Assign edge colors by relationship type
- Plan grid positions (all coordinates on multiples of 10)

### Step 2: Generate the Draw.io XML

**Canvas — pin to light (critical):** draw.io Desktop v33+ applies "adaptive colours" that follow the OS system theme; on a dark-mode machine the page renders near-black even with light cell fills. Always set both attributes on `<mxGraphModel>`:

```xml
<mxGraphModel ... background="#ffffff" adaptiveColors="none" ...>
```

This forces a white canvas in the GUI *and* in CLI export regardless of system appearance. (`--theme light` exists but is not reliable — the XML attribute is.)

Write the `.drawio` file following these layout rules:

**Flow direction:** Left-to-right. Users/external on far left, AWS Cloud on right.

**Multi-account / multi-zone layouts:** stack the accounts or zones VERTICALLY (control plane / pipeline on top, application / data plane below). Flow INSIDE each zone runs left-to-right. Put external actors (users, source repos) on the far LEFT and external integrations (brokers, notification APIs) on the RIGHT. Keep the legend at the BOTTOM.

**Grid alignment:** Use `gridSize=10`. All coordinates on multiples of 10. Primary-flow icons share a horizontal centerline (same `y`). Related nodes stack vertically on same `x`.

**Nested containers** use `shape=mxgraph.aws4.group` with appropriate `grIcon`:

| Group | grIcon | Stroke |
|-------|--------|--------|
| AWS Cloud | `group_aws_cloud_alt` | `#232F3E` |
| VPC | `group_vpc` | `#248814` |
| Public Subnet | `group_public_subnet` | `#248814` fill `#E9F3E6` |
| Private Subnet | `group_private_subnet` | `#147EB4` fill `#E6F2FB` |
| Region | `group_region` | `#147EB4` dashed |
| Security Group | `group_security_group` | `#DD3522` dashed |
| Auto Scaling | `group_auto_scaling_group` | `#ED7100` dashed |

All containers: `container=1;collapsible=0;verticalAlign=top;align=left;spacingLeft=30`

**Security groups** are drawn as a dashed, transparent-fill container that **encompasses** the service(s) it protects — never as a separate box beside the resource. Use `shape=mxgraph.aws4.group;grIcon=mxgraph.aws4.group_security_group;fillColor=none;dashed=1;strokeColor=#DD3522` and parent the protected resource icons inside it.

**Resource icons:** `shape=mxgraph.aws4.resourceIcon;resIcon=mxgraph.aws4.<name>` — 48×48 (`aspect=fixed`), label below. Colour the tile with the AWS category fill so services are recognisable at a glance:

```
outlineConnect=0;fontColor=#232F3E;gradientColor=none;fillColor=<CATEGORY>;strokeColor=none;dashed=0;verticalLabelPosition=bottom;verticalAlign=top;align=center;html=1;fontSize=11;fontStyle=0;aspect=fixed;pointerEvents=1;shape=mxgraph.aws4.resourceIcon;resIcon=mxgraph.aws4.<name>
```

Category fills (full table in `references/aws-icon-reference.md`): Compute `#ED7100` · Storage `#3F8624` · Database `#C925D1` · Networking `#8C4FFF` · Security `#DD3522` · Application Integration `#E7157B` · Management `#E7157B` · Developer Tools `#C925D1` · AI/ML `#01A88D`.

Icon-name pitfalls: `lambda` (NOT `lambda_function`), `role` or `identity_and_access_management` (NOT `iam` — no such icon), `s3`, `aurora`, `amplify`. An invalid `resIcon` silently renders a blank tile — always verify against `references/aws-icon-reference.md`.

**Edges:** Always `edgeStyle=orthogonalEdgeStyle;rounded=0` with explicit `exitX/exitY/entryX/entryY` anchors. **Every edge carries a directional arrowhead** (`endArrow=block;endFill=1`, `startArrow=none`) — directionality is a hard requirement. **Never let a line pass over an icon tile** — route around icons with explicit waypoints (`<Array as="points"><mxPoint x="…" y="…"/></Array>`) through empty rows/columns. **Arrows attach perpendicular to the surface** — a horizontal edge into a left/right edge, a vertical edge into a top/bottom edge; never let the arrow run along the edge it attaches to (align the incoming line's end to the target's face centre). Color by type:

| Relationship | Color | Style |
|-------------|-------|-------|
| Network / data flow | `#8C4FFF` | solid |
| Cross-account deploy | `#147EB4` | solid |
| Database | `#C925D1` | solid |
| Directory / AD | `#248814` | solid |
| Security (KMS, SG) | `#DD3522` | dashed |
| Monitoring (CloudWatch) | `#E7157B` | dashed |

Label edges with port/protocol where relevant (e.g. `HTTPS`, `SQL`).

**Title:** Plain text cell, centered top, `fontSize=15;fontStyle=1`

**Legend:** Bottom row with color-coded boxes explaining edge meanings.

### Step 3: Write in Chunks (Large Diagrams)

For diagrams with many components:

1. Write XML header + group containers (first ~40 lines)
2. Append resource icons
3. Append edges/connectors
4. Append legend and closing tags

### Step 4: Export to PNG

If Draw.io CLI is available, export:

```powershell
# Windows
& "C:\Program Files\draw.io\draw.io.exe" --export --format png --scale 2 --border 20 --output <name>.png <name>.drawio

# macOS
/Applications/draw.io.app/Contents/MacOS/draw.io --export --format png --scale 2 --border 20 --output <name>.png <name>.drawio

# Linux
drawio --export --format png --scale 2 --border 20 --output <name>.png <name>.drawio
```

### Step 5: Deliver

Provide the user with:

- Source file path: `<path>/<name>.drawio`
- PNG export path: `<path>/<name>.png`
- Markdown embed snippet: `![Title](./<path>/<name>.png)`
- List of services included
- Any assumptions or recommendations

## Constraints

- NEVER use the Python `diagrams` library — always produce `.drawio` XML
- NEVER use auto-routing — always specify explicit edge anchors
- NEVER overlay text on icons — labels go below
- NEVER use arbitrary coordinates — align to grid multiples of 10
- NEVER embed `.drawio` in markdown — always reference the `.png` export
- ALWAYS verify `resIcon` values against `references/aws-icon-reference.md`
- ALWAYS use orthogonal edge style (no diagonal lines)
- ALWAYS include a title and legend
- ALWAYS pin the canvas light: `background="#ffffff" adaptiveColors="none"` on `<mxGraphModel>`
- ALWAYS add a directional arrowhead (`endArrow=block;endFill=1`) to every edge
- ALWAYS colour every resource-icon tile with its AWS category fill
- ALWAYS route edges so no line overlaps an icon (use waypoints around icons)
- ALWAYS draw a security group as a dashed transparent container encompassing its service(s)

## Examples

### Input
> "Create a diagram showing a serverless API with API Gateway, Lambda, and DynamoDB behind a CloudFront distribution"

### Output Structure
```
diagrams/
├── serverless-api.drawio    (editable source)
└── serverless-api.png       (rendered export)
```

With left-to-right flow: Users → CloudFront → API Gateway → Lambda → DynamoDB

## File References

- Icon names and style templates: `references/aws-icon-reference.md`
- Single-VPC template example: `assets/basic-vpc-template.drawio`
- Multi-account CICD example (vertical stack, directional edges): `assets/multi-account-cicd-example.drawio`
- PNG export script: `scripts/export-png.sh` (macOS/Linux) and `scripts/export-png.ps1` (Windows)
