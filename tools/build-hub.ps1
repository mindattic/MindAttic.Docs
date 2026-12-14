<#
.SYNOPSIS
    Builds MindAttic.Docs: one DocFX site aggregating every public, wip-tagged MindAttic repo's
    README.md and docs/**/*.md into this repo, plus a 10,000ft homepage and a grouped top-level nav.

.DESCRIPTION
    This is the "whole ecosystem, one searchable site" hub (MAT-T350/MAT-T351). Unlike
    MindAttic.Agency/shared/docs-site/build-docs-site.ps1 (which stages ONE repo's docs into a temp
    folder for a single-repo DocFX site), this script pulls EVERY repo's docs into subfolders of this
    repo itself, which are committed and built by CI as one combined DocFX site.

    For the actual per-repo staging (README.md -> index.md, docs/**/*.md -> docs/**/*.md, link
    rewriting, image copying, per-repo toc.yml) it calls build-docs-site.ps1 as a library and copies
    its output here — it does not re-derive that logic.

    Repo source: `gh repo list mindattic --topic wip --json name,url,description,visibility`,
    filtered to `visibility: PUBLIC`. Private wip-tagged repos are deliberately excluded: the
    workspace's own standing policy is that private repos get no public docs site (README/docs stay
    off GitHub Pages), and this hub is public, so a private repo's content must never land here.

    For each included repo this script looks for a local checkout at `$Workspace\<repo>` first (fast,
    what this machine already has cloned); if none is found (e.g. on a GitHub Actions runner, which
    has only this repo checked out) it falls back to a shallow, sparse `git clone` of just
    README.md + docs/ from GitHub. Either way the repo's working tree is never modified — only read.

    SECRET SCAN (mandatory, not optional): every staged .md/.yml text file is scanned for
    GitHub/AWS/Anthropic/OpenAI/Twilio-shaped tokens, PEM private-key blocks, and
    password/secret/token/apikey assignments with a real-looking value, before it is written into
    this repo. Matches are redacted to an obvious placeholder; nothing is silently skipped. This runs
    on every build (local or CI), not just once by hand, per the owner's hard rule: no credentials
    ever published here, placeholders only. Findings are printed to the console for review.

    Homepage and top-level nav are generated from D:\Projects\MindAttic\docs\PORTFOLIO.md's own
    category tables (Games/Apps/Workspace tooling/Libraries/Mods/Writing and hardware/...), re-parsed
    fresh every run so the grouping and order stay in sync with the portfolio automatically. A repo
    in the roster but not in PORTFOLIO.md's tables lands in a trailing "Other" group. The homepage is
    rendered as a hero + stat strip + card grid (tools/hub-template/, an additive CSS layer merged
    fresh from MindAttic.Agency's own shared template every build — see step 7 below), not a plain
    bullet list: this is the one page meant to make the scale of the whole ecosystem legible at a
    glance.

.EXAMPLE
    powershell -File tools/build-hub.ps1
.EXAMPLE
    powershell -File tools/build-hub.ps1 -Workspace D:\Projects\MindAttic -Owner mindattic
#>
[CmdletBinding()]
param(
    [string]$HubRoot = (Split-Path $PSScriptRoot -Parent),
    [string]$Workspace = (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent),
    [string]$Owner = 'mindattic',
    [string]$PortfolioPath,
    [string]$AgencyDocsSite,
    [switch]$NoClone, # for quick local iteration: skip the git-clone fallback entirely, just skip missing repos
    # MAT-T352: restage every repo. Without it, a repo is restaged only when its README.md/docs signature
    # (tools/docs-signatures.ps1) differs from the one recorded in tools/sources.json, or its folder is missing;
    # every other repo's committed folder is kept as it is. The daily scheduled run is -Full, so a change to the
    # shared staging script or template still reaches every repo within a day.
    [switch]$Full
)

$ErrorActionPreference = 'Stop'
$HubRoot = (Resolve-Path -LiteralPath $HubRoot).Path.TrimEnd('\', '/')
if (-not $PortfolioPath) { $PortfolioPath = Join-Path $Workspace 'docs\PORTFOLIO.md' }

# build-docs-site.ps1: prefer a sibling MindAttic.Agency checkout, else the CI sparse-checkout path
# docs.yml stages at .mindattic-toolkit (same layout MindAttic.Agency's own docs-pages.yml uses).
if (-not $AgencyDocsSite) {
    $sibling = Join-Path $Workspace 'MindAttic.Agency\shared\docs-site\build-docs-site.ps1'
    $ci = Join-Path $HubRoot '.mindattic-toolkit\shared\docs-site\build-docs-site.ps1'
    $AgencyDocsSite = if (Test-Path -LiteralPath $sibling) { $sibling } elseif (Test-Path -LiteralPath $ci) { $ci } else { $sibling }
}
if (-not (Test-Path -LiteralPath $AgencyDocsSite)) { throw "build-docs-site.ps1 not found (looked for $AgencyDocsSite)" }

Write-Host "[build-hub] workspace=$Workspace hub=$HubRoot agency-script=$AgencyDocsSite"

# ---------------------------------------------------------------------------
# 1. Roster: public, wip-tagged repos only.
# ---------------------------------------------------------------------------
# tools/docs-signatures.ps1 is the one roster query (MAT-T352): name/url/description/visibility plus each repo's
# README.md + docs/ signature, which incremental mode compares with tools/sources.json.
$roster = @(& (Join-Path $PSScriptRoot 'docs-signatures.ps1') -Owner $Owner)
$sourcesPath = Join-Path $HubRoot 'tools\sources.json'
$recorded = @{}
if (-not $Full -and (Test-Path -LiteralPath $sourcesPath)) {
    $obj = Get-Content -Raw -LiteralPath $sourcesPath | ConvertFrom-Json
    foreach ($p in $obj.PSObject.Properties) { $recorded[$p.Name] = [string]$p.Value }
}
$incremental = -not $Full -and $recorded.Count -gt 0
Write-Host "[build-hub] mode: $(if ($incremental) { 'incremental (only repos whose docs signature changed)' } else { 'full' })"
$HubRepoName = Split-Path $HubRoot -Leaf
# The hub is a section of itself too (MAD-T14): its own docs/ (overview, architecture, operations, SPEC, RELEASE)
# are staged into <hub>/ from this checkout like any repo's, front page docs/overview.md, so the wiki has a
# MindAttic.Docs page. Its README.md is generated, so it is never the front page, and its signature is never
# recorded: the hub is restaged from this checkout on every run (the wiki sync's change check skips the hub).
$publicRoster = @($roster | Where-Object { $_.visibility -eq 'PUBLIC' } | Sort-Object name)
$privateSkipped = @($roster | Where-Object { $_.visibility -ne 'PUBLIC' } | Sort-Object name | ForEach-Object { $_.name })
Write-Host "[build-hub] roster: $($roster.Count) wip repos (query total), $($publicRoster.Count) public and eligible (this hub included, from its own checkout), $($privateSkipped.Count) private (excluded): $($privateSkipped -join ', ')"

# ---------------------------------------------------------------------------
# 2. Mandatory secret scan / redaction — runs on every staged text file, every build.
# ---------------------------------------------------------------------------
$script:secretFindings = New-Object System.Collections.Generic.List[string]
# Two separate checks, not one combined \b-wrapped alternation: a \b word boundary never fires
# between two non-word characters (e.g. "=" immediately followed by "<"), so a bracket placeholder
# right after "Password=" would silently fail the old combined regex. Checked independently instead.
$PlaceholderWordRegex = '(?i)\b(your|xxx|placeholder|example|changeme|dummy|sample|redacted|test|insert|here)\b'
$PlaceholderBracketRegex = '^<[^<>]*>$'
function Test-Placeholder([string]$s) { ($s -match $PlaceholderWordRegex) -or ($s -match $PlaceholderBracketRegex) }

function Protect-Secrets([string]$text, [string]$label) {
    $hits = 0

    # Private key blocks: redact the whole block, keep the markers so readers know one existed.
    $text = [regex]::Replace($text, '(?s)-----BEGIN ([A-Z ]*PRIVATE KEY)-----.*?-----END \1-----', {
        param($m) $script:secretFindings.Add("$label : private key block"); $hits++
        "-----BEGIN $($m.Groups[1].Value)----- <REDACTED by build-hub.ps1 secret scan> -----END $($m.Groups[1].Value)-----"
    })

    # Provider-shaped tokens: whole-token redaction, no legitimate doc text looks like these.
    $tokenPatterns = @(
        @{ name = 'GitHub token'; rx = 'gh[pousr]_[A-Za-z0-9]{20,}' }
        @{ name = 'AWS access key id'; rx = 'AKIA[0-9A-Z]{16}' }
        @{ name = 'Anthropic key'; rx = 'sk-ant-[A-Za-z0-9\-_]{10,}' }
        @{ name = 'OpenAI-style key'; rx = 'sk-proj-[A-Za-z0-9\-_]{10,}' }
        @{ name = 'Generic sk- key'; rx = '\bsk-[A-Za-z0-9]{20,}\b' }
        @{ name = 'Twilio SID'; rx = '\bAC[0-9a-f]{32}\b' }
    )
    foreach ($p in $tokenPatterns) {
        $text = [regex]::Replace($text, $p.rx, {
            param($m)
            if (Test-Placeholder $m.Value) { return $m.Value }
            $script:secretFindings.Add("$label : $($p.name)"); $hits++
            "<REDACTED-$($p.name -replace '\s','-')>"
        })
    }

    # key = value / key: "value" assignments naming password/secret/token/apikey — redact the value
    # only, keep the key name, so the documentation (which setting to set) survives. A negative
    # lookbehind keeps this off a compound word's suffix (e.g. "MustChangePassword", "RotateToken"):
    # those are identifier names in prose, not a credential assignment.
    $text = [regex]::Replace($text, "(?i)(?<![A-Za-z])(password|secret|token|apikey|api_key)(\s*[:=]\s*[`"']?)([A-Za-z0-9+/_=\-]{16,})(?=[`"'\s]|$)", {
        param($m)
        if (Test-Placeholder $m.Groups[3].Value) { return $m.Value }
        $script:secretFindings.Add("$label : $($m.Groups[1].Value) assignment"); $hits++
        $m.Groups[1].Value + $m.Groups[2].Value + '<REDACTED>'
    })

    # Connection-string style Password=... (ADO.NET / ODBC conventions use ';' or whitespace as the
    # next separator, never '=' inside the value itself). The value alternation tries a full
    # <bracketed placeholder> first — even one with internal spaces, e.g. "<gmail app password, not
    # the account password>" — before falling back to the tight no-separator token pattern, so a
    # multi-word placeholder is recognized as one unit instead of being cut off at its first space.
    # The same negative lookbehind keeps this off "...ChangePassword = ..." prose.
    $text = [regex]::Replace($text, '(?i)(?<![A-Za-z])(Password\s*=\s*)(<[^<>]*>|[^;''"\s]{6,})', {
        param($m)
        if (Test-Placeholder $m.Groups[2].Value) { return $m.Value }
        $script:secretFindings.Add("$label : connection-string password"); $hits++
        $m.Groups[1].Value + '<REDACTED>'
    })

    [PSCustomObject]@{ Text = $text; Hits = $hits }
}

# ---------------------------------------------------------------------------
# 3. Resolve each repo's local root: sibling checkout, else a shallow sparse clone.
# ---------------------------------------------------------------------------
$script:scratchClones = Join-Path ([IO.Path]::GetTempPath()) "mindattic-docs-hub-clones"
if (Test-Path -LiteralPath $script:scratchClones) { Remove-Item -LiteralPath $script:scratchClones -Recurse -Force }
New-Item -ItemType Directory -Path $script:scratchClones | Out-Null

# A repo has something to publish when it has a README.md or any docs/**/*.md (MAD-T18).
function Test-HasDocs([string]$root) {
    (Test-Path -LiteralPath (Join-Path $root 'README.md')) -or
    @(Get-ChildItem -LiteralPath (Join-Path $root 'docs') -Recurse -File -Filter *.md -ErrorAction SilentlyContinue | Select-Object -First 1).Count -gt 0
}

function Resolve-RepoRoot([string]$name) {
    $local = Join-Path $Workspace $name
    if (Test-HasDocs $local) { return $local }
    if ($NoClone) { $script:resolveReason = 'no local checkout with docs (-NoClone)'; return $null }
    $dest = Join-Path $script:scratchClones $name
    Write-Host "[build-hub] no local checkout for $name, shallow-cloning README.md + docs/ ..."
    # PowerShell 5.1 wraps a native command's stderr into a terminating NativeCommandError under
    # $ErrorActionPreference='Stop' even on a harmless warning (e.g. git's "empty repository" notice)
    # — switch to 'Continue' for these calls and rely on $LASTEXITCODE / Test-Path instead.
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        git clone --quiet --depth 1 --filter=blob:none --sparse "https://github.com/$Owner/$name.git" $dest 2>$null
        if (Test-Path -LiteralPath $dest) {
            git -C $dest sparse-checkout init --no-cone 2>$null | Out-Null
            git -C $dest sparse-checkout set '/README.md' '/docs/**' 2>$null | Out-Null
        }
    } finally { $ErrorActionPreference = $prevEap }
    if (-not (Test-Path -LiteralPath $dest) -or -not (Test-HasDocs $dest)) {
        $script:resolveReason = if (Test-Path -LiteralPath $dest) { 'no README.md and no docs/' } else { 'clone failed' }
        Write-Warning "[build-hub] clone failed (or no README.md and no docs/) for $name, skipping"
        return $null
    }
    return $dest
}

# ---------------------------------------------------------------------------
# 4. Parse PORTFOLIO.md's own category tables, fresh every run.
# ---------------------------------------------------------------------------
function Get-PortfolioGroups([string]$path) {
    $groups = [ordered]@{}
    if (-not (Test-Path -LiteralPath $path)) { return $groups }
    $lines = [IO.File]::ReadAllLines($path)
    $category = $null
    $inTable = $false
    foreach ($line in $lines) {
        if ($line -match '^##\s+(.+?)\s*$') {
            $category = $Matches[1].Trim()
            $inTable = $false
            continue
        }
        if (-not $category) { continue }
        if ($line -match '^\|\s*Repo\s*\|') { $inTable = $true; continue }
        if ($inTable -and $line -match '^\|\s*-+\s*\|') { continue }
        if ($inTable -and $line -match '^\|(.+)\|\s*$') {
            $cells = ($Matches[1] -split '\|') | ForEach-Object { $_.Trim() }
            if ($cells.Count -lt 1 -or -not $cells[0]) { continue }
            if (-not $groups.Contains($category)) { $groups[$category] = New-Object System.Collections.Generic.List[object] }
            $groups[$category].Add([PSCustomObject]@{ Repo = $cells[0]; Cells = $cells })
            continue
        }
        if ($inTable -and $line -notmatch '^\|') { $inTable = $false }
    }
    $groups
}
# docs/PORTFOLIO.md lives in the workspace-root repo (codex-standard), which is PRIVATE — CI can't
# fetch it directly without new cross-repo credentials, and this hub never gets new secrets just to
# read a private repo. So: whenever this script DOES have local access to it (this machine, which has
# every repo cloned), snapshot its current content into the hub itself; when it doesn't (a CI run),
# fall back to reading that committed snapshot. Grouping can go briefly stale between local runs, but
# never needs private-repo access from CI, and every public repo's actual content still refreshes on
# every CI run regardless (see step 3 above).
$snapshotPortfolioPath = Join-Path $HubRoot 'tools\PORTFOLIO.snapshot.md'
if (Test-Path -LiteralPath $PortfolioPath) {
    Copy-Item -LiteralPath $PortfolioPath -Destination $snapshotPortfolioPath -Force
    Write-Host "[build-hub] refreshed tools/PORTFOLIO.snapshot.md from $PortfolioPath"
    $portfolioGroups = Get-PortfolioGroups $PortfolioPath
} elseif (Test-Path -LiteralPath $snapshotPortfolioPath) {
    Write-Host "[build-hub] docs/PORTFOLIO.md not locally available; using committed tools/PORTFOLIO.snapshot.md"
    $portfolioGroups = Get-PortfolioGroups $snapshotPortfolioPath
} else {
    Write-Warning "[build-hub] no PORTFOLIO.md source available at all; every repo will land in 'Other repos'"
    $portfolioGroups = [ordered]@{}
}

# ---------------------------------------------------------------------------
# 4b. The source on the wiki (MAD-T16): the workspace's docs/ECOSYSTEM.md (the one vision every repo flows from)
#     and docs/waterfall/WATERFALL.md (every open story and task in build order) are copied into the hub's own
#     docs/source/, which the hub section (MAD-T14) stages, and the homepage links them. Like PORTFOLIO.md they live
#     in the private workspace repo, so a local run refreshes the committed copies and a CI run uses them as they are.
#     This hub is public, so the copies are secret-scanned before they are written, and the waterfall drops every
#     private repo's rows and tree (a private repo never gets public documentation). Relative links into the
#     workspace repo would point nowhere here, so they become plain text.
# ---------------------------------------------------------------------------
$SourcePages = @(
    @{ From = 'docs\ECOSYSTEM.md'; To = 'ECOSYSTEM.md'; Waterfall = $false }
    @{ From = 'docs\waterfall\WATERFALL.md'; To = 'WATERFALL.md'; Waterfall = $true }
)
$sourceDir = Join-Path $HubRoot 'docs\source'

function Remove-PrivateRepos([string]$text, [System.Collections.Generic.HashSet[string]]$private) {
    $out = New-Object System.Collections.Generic.List[string]
    $skipSection = $false
    foreach ($line in ($text -split "`n")) {
        if ($line -match '^#{1,3}\s') {
            $skipSection = ($line -match '^###\s+(\S+)\s*$') -and $private.Contains($Matches[1])
        }
        if ($skipSection) { continue }
        if ($line -match '^\|\s*([^|\s]+)\s*\|' -and $private.Contains($Matches[1])) { continue }
        $out.Add($line)
    }
    $out -join "`n"
}

$haveSources = @($SourcePages | Where-Object { Test-Path -LiteralPath (Join-Path $Workspace $_.From) }).Count -eq $SourcePages.Count
if ($haveSources) {
    # Every private repo of the owner, not only the wip ones: the waterfall covers every repo with open work.
    $privateNames = $null
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $privateNames = @(gh repo list $Owner --visibility private --limit 1000 --json name --jq '.[].name' 2>$null) } finally { $ErrorActionPreference = $prevEap }
    if ($LASTEXITCODE -or -not $privateNames.Count) {
        Write-Warning "[build-hub] could not list $Owner's private repos; keeping the committed docs/source copies"
    } else {
        $private = New-Object System.Collections.Generic.HashSet[string] ([StringComparer]::OrdinalIgnoreCase)
        foreach ($n in @($privateNames) + $privateSkipped) { if ($n) { $private.Add($n.Trim()) | Out-Null } }
        New-Item -ItemType Directory -Path $sourceDir -Force | Out-Null
        foreach ($p in $SourcePages) {
            $text = [IO.File]::ReadAllText((Join-Path $Workspace $p.From)) -replace "`r`n", "`n"
            if ($p.Waterfall) {
                $text = Remove-PrivateRepos $text $private
                $text = ([regex]'(?m)^(# .+)$').Replace($text, "`$1`n`n> Copied into the public hub by MindAttic.Docs (MAD-T16); private repos' rows and trees are left out.", 1)
            }
            $text = [regex]::Replace($text, '\[([^\]]+)\]\((?![a-z][a-z0-9+.\-]*:|#)[^)]*\)', '$1')
            $scanned = Protect-Secrets $text "source/$($p.To)"
            [IO.File]::WriteAllText((Join-Path $sourceDir $p.To), $scanned.Text, (New-Object Text.UTF8Encoding $false))
        }
        Write-Host "[build-hub] refreshed docs/source (ECOSYSTEM, WATERFALL) from $Workspace, $($private.Count) private repo(s) left out"
    }
} elseif (Test-Path -LiteralPath $sourceDir) {
    Write-Host "[build-hub] workspace docs not locally available; using the committed docs/source copies"
} else {
    Write-Warning "[build-hub] no ECOSYSTEM/WATERFALL source available; the homepage links will be missing"
}

# ---------------------------------------------------------------------------
# 5. Stage every included repo into $HubRoot\<repo>\, via build-docs-site.ps1 as a library.
# ---------------------------------------------------------------------------
# docs and .agent are the hub's own documentation and agent state, not generated repo sections (MAD-T23).
$Reserved = @('.git', '.github', 'tools', '.mindattic-toolkit', '_site', 'docs', '.agent')
$PointerMarker = '<!-- mindattic:readme-pointer'
$PointerFrontPage = 'docs/overview.md'
$before = @(Get-ChildItem -LiteralPath $HubRoot -Directory | Where-Object { $Reserved -notcontains $_.Name } | ForEach-Object { $_.Name })

$included = New-Object System.Collections.Generic.List[string]
$pageCount = 0
$scratchStage = Join-Path ([IO.Path]::GetTempPath()) "mindattic-docs-hub-stage"
$signatures = [ordered]@{}
$restaged = New-Object System.Collections.Generic.List[string]
# The coverage report (MAD-T18): every public wip repo that is not a section, with the reason. A repo is either a
# section (a homepage card) or named here, never both and never neither.
$uncovered = New-Object System.Collections.Generic.List[object]
function Add-Uncovered([string]$name, [string]$reason) {
    $uncovered.Add([PSCustomObject]@{ Name = $name; Reason = $reason }) | Out-Null
    Write-Host "[build-hub] not in the hub: $name ($reason)"
}

foreach ($r in $publicRoster) {
    $name = $r.name
    $destDir = Join-Path $HubRoot $name
    # Incremental: an unchanged repo keeps its committed folder; it still counts toward the homepage and nav.
    if ($incremental -and $recorded[$name] -eq $r.signature -and (Test-Path -LiteralPath (Join-Path $destDir 'index.md'))) {
        $included.Add($name) | Out-Null
        $pageCount += @(Get-ChildItem -LiteralPath $destDir -Recurse -File -Filter *.md).Count
        $signatures[$name] = $r.signature
        continue
    }
    $isHub = $name -eq $HubRepoName
    $script:resolveReason = 'no README.md and no docs/'
    $root = if ($isHub) { $HubRoot } else { Resolve-RepoRoot $name }
    if (-not $root) { Add-Uncovered $name $script:resolveReason; continue }

    $stageOut = Join-Path $scratchStage $name
    # MAT-T355: a repo whose README.md is the standard short pointer (MindAttic.Agency/shared/readme-pointer,
    # first line "<!-- mindattic:readme-pointer ...") keeps its full front-page content in docs/overview.md;
    # that file becomes <repo>/index.md here. Any other README is still the front page itself.
    $siteArgs = @{ Root = $root; Repo = $name; Owner = $Owner; Out = $stageOut }
    $readmePath = Join-Path $root 'README.md'
    $readmeText = if (Test-Path -LiteralPath $readmePath) { [IO.File]::ReadAllText($readmePath) } else { $null }
    if ($isHub) {
        $siteArgs.FrontPage = $PointerFrontPage
    } elseif ($null -eq $readmeText) {
        # MAD-T18: a repo with docs but no README.md still gets a section; its front page is docs/overview.md, else
        # its docs/SPEC.md (the whole product on paper), else build-docs-site's "no README.md yet" page.
        $fallback = @($PointerFrontPage, 'docs/SPEC.md') | Where-Object { Test-Path -LiteralPath (Join-Path $root $_) } | Select-Object -First 1
        if ($fallback) { $siteArgs.FrontPage = $fallback }
        Write-Host "[build-hub] $name has no README.md; front page: $(if ($fallback) { $fallback } else { 'placeholder' })"
    } elseif ($readmeText.TrimStart().StartsWith($PointerMarker)) {
        if (Test-Path -LiteralPath (Join-Path $root $PointerFrontPage)) {
            $siteArgs.FrontPage = $PointerFrontPage
        } else {
            Write-Warning "[build-hub] $name : README.md is a pointer but $PointerFrontPage is missing; using the pointer as the front page"
        }
    }
    try {
        & $AgencyDocsSite @siteArgs | Out-Null
    } catch {
        Write-Warning "[build-hub] staging failed for $name ($_), skipping"
        Add-Uncovered $name 'staging failed'
        continue
    }
    # Only unpublished files in docs/ (USER_STORIES.md and the like) and no README.md: nothing but a placeholder
    # page would be staged, so the repo is reported, not shown as an empty card.
    if ($null -eq $readmeText -and -not $siteArgs.FrontPage -and
        @(Get-ChildItem -LiteralPath $stageOut -Recurse -File -Filter *.md | Where-Object { $_.FullName -ne (Join-Path $stageOut 'index.md') }).Count -eq 0) {
        Add-Uncovered $name 'no README.md and no published docs/'
        continue
    }

    if (Test-Path -LiteralPath $destDir) { Remove-Item -LiteralPath $destDir -Recurse -Force }
    New-Item -ItemType Directory -Path $destDir | Out-Null

    $repoPages = 0
    Get-ChildItem -LiteralPath $stageOut -Recurse -File |
        Where-Object { $_.Name -notin @('docfx.json', 'favicon.svg') } |
        ForEach-Object {
            $rel = $_.FullName.Substring($stageOut.Length).TrimStart('\', '/')
            $dest = Join-Path $destDir $rel
            New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
            $ext = $_.Extension.ToLowerInvariant()
            if ($ext -in @('.md', '.yml', '.yaml')) {
                $raw = [IO.File]::ReadAllText($_.FullName)
                $scanned = Protect-Secrets $raw "$name/$rel"
                [IO.File]::WriteAllText($dest, $scanned.Text, (New-Object Text.UTF8Encoding $false))
                if ($ext -eq '.md') { $repoPages++ }
            } else {
                Copy-Item -LiteralPath $_.FullName -Destination $dest -Force
            }
        }
    $included.Add($name) | Out-Null
    $pageCount += $repoPages
    if (-not $isHub) { $signatures[$name] = $r.signature }
    $restaged.Add($name) | Out-Null
    Write-Host "[build-hub] staged $name ($repoPages page(s))"
}
Write-Host "[build-hub] restaged $($restaged.Count) of $($publicRoster.Count) repo(s): $($restaged -join ', ')"
$coverageLines = @($uncovered | Sort-Object Name | ForEach-Object { "$($_.Name) ($($_.Reason))" })
Write-Host "[build-hub] coverage: $($included.Count) of $($publicRoster.Count) public wip repo(s) in the hub; not in the hub: $(if ($coverageLines.Count) { $coverageLines -join ', ' } else { 'none' })"

# Remove any previously-generated repo folder that's no longer included (gone private, untagged,
# removed, or renamed) so the hub never carries stale/orphaned content forward.
foreach ($stale in ($before | Where-Object { $included -notcontains $_ })) {
    Write-Host "[build-hub] removing stale section: $stale"
    Remove-Item -LiteralPath (Join-Path $HubRoot $stale) -Recurse -Force
}

# tools/sources.json: the README.md/docs signature each included repo was staged from (MAT-T352). The next
# incremental build and the wiki sync job's change check both compare against it. A repo that failed to stage is
# left out, so it is retried next time.
$sourcesJson = ($signatures | ConvertTo-Json) -replace "`r`n", "`n"
[IO.File]::WriteAllText($sourcesPath, $sourcesJson + "`n", (New-Object Text.UTF8Encoding $false))

if ($script:secretFindings.Count) {
    Write-Warning "[build-hub] redacted $($script:secretFindings.Count) secret-shaped match(es):"
    $script:secretFindings | ForEach-Object { Write-Warning "  $_" }
} else {
    Write-Host "[build-hub] secret scan: no matches"
}

# ---------------------------------------------------------------------------
# 6. Homepage (index.md + README.md) and top-level toc.yml, from PORTFOLIO.md's groups.
#    A real hero + stat strip + card grid (tools/hub-template/public/hub.css), not a plain bullet
#    list: this is the one page meant to make the scale of the whole ecosystem legible at a glance.
# ---------------------------------------------------------------------------
function YamlStr([string]$s) { "'" + ($s -replace "'", "''") + "'" }
function Esc([string]$s) { [System.Net.WebUtility]::HtmlEncode($s) }

# Which included repos are covered by a PORTFOLIO.md category at all (regardless of row content),
# computed up front so the "Other repos" group and the stat strip don't depend on loop order.
$portfolioRepoNames = New-Object System.Collections.Generic.HashSet[string]
foreach ($k in $portfolioGroups.Keys) { foreach ($row in $portfolioGroups[$k]) { $portfolioRepoNames.Add($row.Repo) | Out-Null } }
$others = @($included | Where-Object { -not $portfolioRepoNames.Contains($_) } | Sort-Object)
$renderedCategories = @($portfolioGroups.Keys | Where-Object { @($portfolioGroups[$_] | Where-Object { $included -contains $_.Repo }).Count -gt 0 })
$categoryCount = $renderedCategories.Count + $(if ($others.Count) { 1 } else { 0 })

$md = New-Object System.Collections.Generic.List[string]
$md.Add('<div class="ma-hub-hero">')
$md.Add('<span class="ma-hub-eyebrow">MindAttic &middot; ecosystem documentation hub</span>')
$md.Add('')
$md.Add('# The whole ecosystem, one source of record')
$md.Add('')
$md.Add("<p>Every public, actively-tracked repo's README and <code>docs/**</code>, pulled in and built as")
$md.Add('one searchable site. Type a fragment in the search box above &mdash; a project name, a setting,')
$md.Add('"Hetzner", anything &mdash; and every mention across every repo comes back at once. This is the')
$md.Add('single page any person or any LLM can read to answer a question about any app: its architecture,')
$md.Add('configuration, requirements, or how to set it up locally, on Azure, or on Hetzner.</p>')
$md.Add('')
$md.Add('<ul class="ma-hub-stats">')
$md.Add("<li><span class=""n"">$($included.Count)</span><span class=""l"">repos</span></li>")
$md.Add("<li><span class=""n"">$pageCount</span><span class=""l"">pages</span></li>")
$md.Add("<li><span class=""n"">$categoryCount</span><span class=""l"">categories</span></li>")
$md.Add("<li><span class=""n"">$($privateSkipped.Count)</span><span class=""l"">private, excluded</span></li>")
$md.Add('</ul>')
$md.Add('</div>')
$md.Add('')
# The source (MAD-T16): plain Markdown links, so both the DocFX site and the wiki resolve them to pages.
if (Test-Path -LiteralPath (Join-Path $sourceDir 'ECOSYSTEM.md')) {
    $md.Add("**Start at the source.** [The ecosystem](MindAttic.Docs/docs/source/ECOSYSTEM.md) is the one vision every repo")
    $md.Add("flows from; [the waterfall](MindAttic.Docs/docs/source/WATERFALL.md) is every open story and task, in build order.")
    $md.Add('')
}
# Guides (MAD-T32): MindAttic-wide how-tos kept in this repo's docs/guides/.
if (Test-Path -LiteralPath (Join-Path $PSScriptRoot '..\docs\guides\PLAY_STORE_RELEASE_GUIDE.md')) {
    $md.Add('**Guides.** [Releasing an Android app on Google Play](MindAttic.Docs/docs/guides/PLAY_STORE_RELEASE_GUIDE.md): every step from a finished build to a live listing.')
    if (Test-Path -LiteralPath (Join-Path $PSScriptRoot '..\docs\guides\STORE_SCREENSHOTS_GUIDE.md')) {
        $md.Add('[Taking Play Store screenshots on emulators](MindAttic.Docs/docs/guides/STORE_SCREENSHOTS_GUIDE.md): every screenshot section from scripted emulator runs, and the pitfalls to avoid.')
    }
    $md.Add('')
}
$md.Add('Rebuilt automatically (minutes after any repo''s docs change, daily in full, and on demand) by [`tools/build-hub.ps1`](tools/build-hub.ps1)')
$md.Add('straight from each repo''s own docs, with a mandatory secret scan on every file before anything is')
$md.Add('written here. Private repos are intentionally excluded &mdash; workspace policy is that a private repo')
$md.Add('never gets a public docs site. This page is generated: edit `tools/build-hub.ps1` or')
$md.Add('`docs/PORTFOLIO.md` in the main workspace repo, not this file directly.')
$md.Add('')

$toc = New-Object System.Collections.Generic.List[string]
$toc.Add('- name: Home')
$toc.Add('  href: index.md')

foreach ($category in $portfolioGroups.Keys) {
    $rows = @($portfolioGroups[$category] | Where-Object { $included -contains $_.Repo })
    if (-not $rows.Count) { continue }
    $md.Add("<div class=""ma-hub-category"">")
    $md.Add("")
    $md.Add("## $category <span class=""ma-hub-count"">$($rows.Count)</span>")
    $md.Add("")
    $md.Add('<div class="ma-hub-grid">')
    foreach ($row in $rows) {
        $cells = @($row.Cells)
        $milestone = if ($cells.Count -gt 1) { Esc $cells[1] } else { '' }
        $meta = if ($cells.Count -ge 5) { "$(Esc $cells[2]) epics &middot; $(Esc $cells[3]) open tasks &middot; $(Esc $cells[4]) checks" } else { '' }
        $md.Add("<a class=""ma-hub-card"" href=""$($row.Repo)/index.md"">")
        $md.Add("<span class=""ma-hub-card-name"">$(Esc $row.Repo)</span>")
        if ($milestone) { $md.Add("<span class=""ma-hub-card-milestone"">$milestone</span>") }
        if ($meta) { $md.Add("<span class=""ma-hub-card-meta"">$meta</span>") }
        $md.Add('</a>')
    }
    $md.Add('</div>')
    $md.Add('</div>')
    $md.Add('')
    $toc.Add("- name: $(YamlStr $category)")
    $toc.Add('  items:')
    foreach ($row in $rows) {
        $toc.Add("  - name: $(YamlStr $row.Repo)")
        $toc.Add("    href: $(YamlStr "$($row.Repo)/index.md")")
    }
}

if ($others.Count) {
    $md.Add('<div class="ma-hub-category ma-hub-other">')
    $md.Add('')
    $md.Add("## Other repos <span class=""ma-hub-count"">$($others.Count)</span>")
    $md.Add('')
    $md.Add('<p>Tracked (`wip`-tagged, public) but not yet in `docs/PORTFOLIO.md`''s milestone tables.</p>')
    $md.Add('')
    $md.Add('<div class="ma-hub-grid">')
    foreach ($o in $others) {
        $md.Add("<a class=""ma-hub-card"" href=""$o/index.md""><span class=""ma-hub-card-name"">$(Esc $o)</span></a>")
    }
    $md.Add('</div>')
    $md.Add('</div>')
    $md.Add('')
    $toc.Add('- name: Other repos')
    $toc.Add('  items:')
    foreach ($o in $others) {
        $toc.Add("  - name: $(YamlStr $o)")
        $toc.Add("    href: $(YamlStr "$o/index.md")")
    }
}

if ($uncovered.Count) {
    $md.Add('<div class="ma-hub-category ma-hub-other">')
    $md.Add('')
    $md.Add("## Not in the hub yet <span class=""ma-hub-count"">$($uncovered.Count)</span>")
    $md.Add('')
    $md.Add('<p>Public and tagged <code>wip</code>, but nothing could be published: each is retried on every build.</p>')
    $md.Add('')
    $md.Add('<ul>')
    foreach ($u in ($uncovered | Sort-Object Name)) { $md.Add("<li>$(Esc $u.Name): $(Esc $u.Reason)</li>") }
    $md.Add('</ul>')
    $md.Add('</div>')
    $md.Add('')
}

$homepage = ($md -join "`n") + "`n"
[IO.File]::WriteAllText((Join-Path $HubRoot 'index.md'), $homepage, (New-Object Text.UTF8Encoding $false))
# The hub's own README describes the hub and points at the wiki (MAT-T355); it is not a copy of the homepage.
# Its first line is the standard pointer marker (MAT-T355), so the wiki's source links treat docs/overview.md as the
# hub's front page, as they do for every pointer README.
$hubReadme = @(
    '<!-- mindattic:readme-pointer v1 | Generated by tools/build-hub.ps1. The hub''s own front page is docs/overview.md, which the wiki uses as the MindAttic.Docs page. Edit docs/ or the script, not this file. -->'
    '# MindAttic.Docs'
    ''
    'The MindAttic ecosystem''s documentation hub: every public, actively tracked MindAttic repo''s'
    'documentation gathered in one place and published as one searchable wiki.'
    ''
    '## [Read the documentation &rarr;](https://mindattic.com/wiki/docs/)'
    ''
    'The [MindAttic documentation wiki](https://mindattic.com/wiki/docs/) is the single source of truth for'
    'every MindAttic project: one page tree per repo, its front page at'
    '`https://mindattic.com/wiki/docs/index.php?title=<RepoName>`. Each repo''s own README.md is a short'
    'pointer to that page.'
    ''
    '## How it is built'
    ''
    '- [`tools/build-hub.ps1`](tools/build-hub.ps1) runs whenever a repo''s docs change, in full once a day,'
    '  and on demand ([`.github/workflows/docs.yml`](.github/workflows/docs.yml)). For every public repo tagged `wip` it'
    '  copies the repo''s front page (its `docs/overview.md` when README.md is the standard pointer, else'
    '  README.md) to `<repo>/index.md` and its `docs/**/*.md` to `<repo>/docs/`, with links rewritten and'
    '  images copied. Every file passes a mandatory secret scan before it is written here.'
    '- A scheduled job on the owner''s machine runs every 5 minutes: it compares every repo''s README.md and'
    '  `docs/` (one GitHub query, [`tools/docs-signatures.ps1`](tools/docs-signatures.ps1)) with'
    '  `tools/sources.json`, starts an incremental rebuild of only the changed repos when they differ, and'
    '  pushes this repo''s `main` into the wiki, changed pages only. A docs edit is live in about 10 minutes.'
    '- Private repos are excluded: a private repo never gets public documentation.'
    ''
    "## Stats from the last build"
    ''
    "$($included.Count) repos, $pageCount pages, $($privateSkipped.Count) private repos excluded."
    ''
    # MAD-T18: the coverage report, every public wip repo that is not in the hub, with the reason.
    $(if ($coverageLines.Count) { "Not in the hub ($($coverageLines.Count) public wip repo(s)): $($coverageLines -join ', ')." } else { 'Every public wip repo is in the hub.' })
    ''
    'This file is generated by `tools/build-hub.ps1`; edit that script, not this file. Write a project''s'
    'documentation in that project''s own `docs/` folder.'
) -join "`n"
[IO.File]::WriteAllText((Join-Path $HubRoot 'README.md'), $hubReadme + "`n", (New-Object Text.UTF8Encoding $false))
[IO.File]::WriteAllText((Join-Path $HubRoot 'toc.yml'), (($toc -join "`n") + "`n"), (New-Object Text.UTF8Encoding $false))

# ---------------------------------------------------------------------------
# 7. One root docfx.json covering every repo's staged content as a single DocFX build.
#    Template path matches docs.yml's own sparse checkout of MindAttic.Agency to .mindattic-toolkit
#    (same layout docs-pages.yml uses) — this docfx.json is only ever built inside that CI job.
# ---------------------------------------------------------------------------
$footer = "Built by MindAttic.Docs's own hub pipeline (tools/build-hub.ps1) from every public repo's README.md and docs/."
$AssetExt = @('.png', '.jpg', '.jpeg', '.gif', '.svg', '.webp', '.ico', '.bmp', '.mp4', '.webm', '.pdf')
$config = [ordered]@{
    build = [ordered]@{
        content        = @([ordered]@{ files = @('**/*.md', '**/toc.yml'); exclude = @('_site/**', '.mindattic-toolkit/**', 'tools/**') })
        resource       = @([ordered]@{ files = @($AssetExt | ForEach-Object { "**/*$_" }); exclude = @('_site/**', '.mindattic-toolkit/**') })
        output         = '_site'
        template       = @('default', 'modern', '.mindattic-toolkit/shared/docs-site/template', 'tools/hub-template')
        globalMetadata = [ordered]@{
            _appName             = 'MindAttic.Docs'
            _appTitle            = 'MindAttic'
            _appFooter           = $footer
            _appLogoPath         = 'logo.svg'
            _appFaviconPath      = 'favicon.svg'
            _enableSearch        = $true
            _disableContribution = $true
        }
        sitemap        = [ordered]@{ baseUrl = "https://$Owner.github.io/MindAttic.Docs/" }
    }
}
[IO.File]::WriteAllText((Join-Path $HubRoot 'docfx.json'), ($config | ConvertTo-Json -Depth 10))

# favicon/logo: reuse the same ones every per-repo site uses, straight from Agency's template folder.
$agencyTemplateDir = Join-Path (Split-Path $AgencyDocsSite -Parent) 'template'
foreach ($asset in @('favicon.svg', 'logo.svg')) {
    $src = Join-Path $agencyTemplateDir $asset
    if (Test-Path -LiteralPath $src) { Copy-Item -LiteralPath $src -Destination (Join-Path $HubRoot $asset) -Force }
}

# tools/hub-template/public/main.css: the shared MindAttic brand CSS (Agency's template, which every
# other repo's site also uses) with the hub's own additions (tools/hub-template/public/hub.css, hand
# authored, source of truth) appended fresh every build — so the hub never drifts from the shared
# base, and the "whole ecosystem" site gets its own hero/stat-strip/card-grid identity on top of it
# without ever touching MindAttic.Agency's shared template file itself.
$agencyMainCss = Join-Path $agencyTemplateDir 'public\main.css'
$hubCssPath = Join-Path $PSScriptRoot 'hub-template\public\hub.css'
$hubTemplatePublic = Join-Path $HubRoot 'tools\hub-template\public'
New-Item -ItemType Directory -Path $hubTemplatePublic -Force | Out-Null
$mergedCss = (Get-Content -Raw -LiteralPath $agencyMainCss) +
    "`n`n/* ---- MindAttic.Docs hub additions (tools/hub-template/public/hub.css), merged fresh every build ---- */`n" +
    (Get-Content -Raw -LiteralPath $hubCssPath)
[IO.File]::WriteAllText((Join-Path $hubTemplatePublic 'main.css'), $mergedCss, (New-Object Text.UTF8Encoding $false))

Remove-Item -LiteralPath $script:scratchClones -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item -LiteralPath $scratchStage -Recurse -Force -ErrorAction SilentlyContinue

Write-Host "[build-hub] done: $($included.Count) repo(s), $pageCount page(s) (plus the homepage), $($privateSkipped.Count) private repo(s) excluded"
