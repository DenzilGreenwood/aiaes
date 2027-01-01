<#
.SYNOPSIS
Builds docs/specifications/spec-01.html .. spec-14.html,
docs/specifications/review-status.html, and docs/downloads/aiaes-0.3-working-draft.md
directly from specifications/*.md, specifications/REQUIREMENTS.csv,
specifications/REVIEW_STATUS.md, and regulatory-mappings/CONTROL_CROSSWALK.json.
#>

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$specSrcDir = Join-Path $root 'specifications'
$outSpecDir = Join-Path $root 'docs\specifications'
$outDlDir = Join-Path $root 'docs\downloads'

New-Item -ItemType Directory -Force -Path $outSpecDir | Out-Null
New-Item -ItemType Directory -Force -Path $outDlDir | Out-Null

function Read-Utf8([string]$path) {
    return [System.IO.File]::ReadAllText($path, $utf8NoBom)
}

function Write-Utf8([string]$path, [string]$content) {
    [System.IO.File]::WriteAllText($path, $content, $utf8NoBom)
}

function Enc([string]$s) {
    if ($null -eq $s) { return '' }
    return [System.Net.WebUtility]::HtmlEncode($s)
}

function UrlEnc([string]$s) {
    return [System.Uri]::EscapeDataString($s)
}

function Status-Class([string]$status) {
    switch -Wildcard ($status) {
        'Candidate normative*' { return 'status-normative' }
        'Open proposal*'       { return 'status-open' }
        'Historical*'          { return 'status-historical' }
        'Informative*'         { return 'status-informative' }
        'Experimental*'        { return 'status-experimental' }
        default                { return 'status-historical' }
    }
}

function Module-Class([string]$mod) {
    return $mod.Trim().ToLowerInvariant()
}

# 1. Load crosswalk JSON
$crosswalk = (Read-Utf8 (Join-Path $root 'regulatory-mappings\CONTROL_CROSSWALK.json')) | ConvertFrom-Json

# 2. Load REQUIREMENTS.csv via UTF-8 safe stream
$csvText = Read-Utf8 (Join-Path $specSrcDir 'REQUIREMENTS.csv')
$csvRows = $csvText | ConvertFrom-Csv

# 3. Parse REVIEW_STATUS.md
$reviewMd = Read-Utf8 (Join-Path $specSrcDir 'REVIEW_STATUS.md')
$reviewRows = @()
$releaseGate = @()
$inGate = $false
foreach ($line in ($reviewMd -split "`r?`n")) {
    if ($line -match '^\|\s*(SPEC-[^|]+)\|([^|]+)\|([^|]+)\|$') {
        $mods = $Matches[1].Trim()
        $question = $Matches[2].Trim()
        $evidence = $Matches[3].Trim()
        $modIds = @([regex]::Matches($mods, 'SPEC-\d{2}') | ForEach-Object { $_.Value })
        $reviewRows += [PSCustomObject]@{
            ModulesText = $mods
            ModuleIds   = $modIds
            Question    = $question
            Evidence    = $evidence
        }
    } elseif ($line -match '^##\s+Release gate') {
        $inGate = $true
    } elseif ($inGate -and $line -match '^\d+\.\s+(.+)$') {
        $releaseGate += $Matches[1].Trim()
    }
}

# 4. Parse SPEC-01.md .. SPEC-14.md
$specs = @()
$totalParsedReqs = 0

for ($i = 1; $i -le 14; $i++) {
    $specId = 'SPEC-{0:D2}' -f $i
    $slug = 'spec-{0:D2}' -f $i
    $mdPath = Join-Path $specSrcDir "$specId.md"
    $md = Read-Utf8 $mdPath
    $lines = $md -split "`r?`n"

    $title = ''
    $version = ''
    $status = ''
    $module = ''
    $depsRaw = ''

    foreach ($l in $lines) {
        if (-not $title -and $l -match '^#\s+SPEC-\d{2}\s+[\u2014\-]+\s+(.+)$') { $title = $Matches[1].Trim() }
        elseif ($l -match '^\*\*Version:\*\*\s*(.+)$') { $version = $Matches[1].Trim() }
        elseif ($l -match '^\*\*Status:\*\*\s*(.+)$') { $status = $Matches[1].Trim() }
        elseif ($l -match '^\*\*Module:\*\*\s*(.+)$') { $module = $Matches[1].Trim() }
        elseif ($l -match '^\*\*Dependencies:\*\*\s*(.+)$') { $depsRaw = $Matches[1].Trim() }
    }

    # Extract named sections
    $scopeMatch = [regex]::Match($md, '(?ms)^## Scope and contract\s*\r?\n+(.*?)\r?\n+## Candidate requirements')
    $scopeText = if ($scopeMatch.Success) { $scopeMatch.Groups[1].Value.Trim() } else { '' }

    $confMatch = [regex]::Match($md, '(?ms)^## Conformance and evidence boundary\s*\r?\n+(.*?)\r?\n+## Related material')
    $confText = if ($confMatch.Success) { $confMatch.Groups[1].Value.Trim() } else { '' }

    $reqSectionMatch = [regex]::Match($md, '(?ms)^## Candidate requirements\s*\r?\n+(.*?)\r?\n+## Conformance and evidence boundary')
    $reqBlock = if ($reqSectionMatch.Success) { $reqSectionMatch.Groups[1].Value } else { '' }

    $reqMatches = [regex]::Matches($reqBlock, '(?ms)^### (AIAES-S\d{2}-R\d{3})\s*\r?\n+(.*?)\r?\n+\*Status:\s*([^\.\*]+)\.\s*Validation:\s*([^\*]+)\.\*')
    $reqs = @()
    foreach ($rm in $reqMatches) {
        $reqs += [PSCustomObject]@{
            Id         = $rm.Groups[1].Value.Trim()
            Text       = ($rm.Groups[2].Value.Trim() -replace '\r?\n', ' ')
            Status     = $rm.Groups[3].Value.Trim()
            Validation = $rm.Groups[4].Value.Trim()
        }
    }
    $totalParsedReqs += $reqs.Count

    # Cross-check against REQUIREMENTS.csv
    $expectedCsv = @($csvRows | Where-Object { $_.specification_id -eq $specId })
    if ($reqs.Count -ne $expectedCsv.Count) {
        throw "Parsed $($reqs.Count) requirements for $specId, expected $($expectedCsv.Count) from REQUIREMENTS.csv"
    }
    for ($r = 0; $r -lt $reqs.Count; $r++) {
        if ($reqs[$r].Id -ne $expectedCsv[$r].requirement_id) {
            throw "ID mismatch in ${specId}: $($reqs[$r].Id) vs $($expectedCsv[$r].requirement_id)"
        }
    }

    # Parse dependency IDs
    $depIds = @()
    if ($depsRaw -eq 'None') {
        $depIds = @()
    } elseif ($depsRaw -match 'All selected') {
        $depIds = @('ALL')
    } else {
        foreach ($m in [regex]::Matches($depsRaw, '\b(\d{2})\b')) {
            $depIds += "SPEC-$($m.Groups[1].Value)"
        }
    }

    $specs += [PSCustomObject]@{
        Num        = $i
        Id         = $specId
        Slug       = $slug
        Title      = $title
        Version    = $version
        Status     = $status
        Module     = $module
        ModuleCls  = (Module-Class $module)
        DepsRaw    = $depsRaw
        DepIds     = $depIds
        Scope      = $scopeText
        Conformance= $confText
        Reqs       = $reqs
        RawMd      = $md
    }
}

if ($totalParsedReqs -ne 166) {
    throw "Expected 166 total requirements, parsed $totalParsedReqs"
}

$specById = @{}
foreach ($s in $specs) { $specById[$s.Id] = $s }

# Compute reverse dependencies
$revDeps = @{}
foreach ($s in $specs) { $revDeps[$s.Id] = @() }
foreach ($s in $specs) {
    foreach ($d in $s.DepIds) {
        if ($d -ne 'ALL' -and $revDeps.ContainsKey($d)) {
            $revDeps[$d] += $s.Id
        }
    }
}

# Shared header/footer builders
function Render-Header([string]$activeSection) {
    $specCls = if ($activeSection -eq 'specs') { ' class="active"' } else { '' }
    return @"
<a class="skip" href="#main">Skip to content</a>
<header class="nav"><div class="wrap navbar"><a class="brand" href="../index.html" aria-label="AIAES home"><span class="mark" aria-hidden="true">AE</span>AIAES</a><nav class="navlinks" aria-label="Main navigation"><a href="../index.html#positioning">Overview</a><a href="../index.html#architecture">Architecture</a><a href="../index.html#validation">Validation</a><a href="../index.html#layers">Layers</a><a href="../index.html#specifications"$specCls>Specifications</a><a href="../index.html#maturity">Maturity</a><a href="../index.html#crosswalk">Crosswalk</a><a href="../index.html#collaborate">Collaborate</a><a href="https://github.com/DenzilGreenwood/aiaes" target="_blank" rel="noopener noreferrer">GitHub &#8599;</a></nav><span class="draft">0.3 &middot; WORKING DRAFT</span></div></header>
"@
}

$footerHtml = @'
<footer class="footer"><div class="wrap footer-inner"><div><strong>AIAES &middot; AI Audit Evidence Standard</strong><small>0.3 working draft &middot; Independently initiated, vendor-neutral standards proposal &middot; Copyright &copy; 2026 Denzil James Greenwood<br>Website content &amp; diagrams: CC BY 4.0 &middot; Website code: Apache 2.0 &middot; Specification drafts subject to publication clearance &middot; Not a ratified standard, certification, or legal advice.</small></div><div class="footer-links"><a class="footlink" href="../index.html">Home</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes" target="_blank" rel="noopener noreferrer">GitHub</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/CONTRIBUTING.md" target="_blank" rel="noopener noreferrer">Contributing</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/SECURITY.md" target="_blank" rel="noopener noreferrer">Security</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/GOVERNANCE.md" target="_blank" rel="noopener noreferrer">Governance</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/LICENSE" target="_blank" rel="noopener noreferrer">License</a><a class="footlink" href="#top">Back to top &#8593;</a></div></div></footer>
'@

# 5. Generate SPEC-01 .. SPEC-14 HTML pages
for ($idx = 0; $idx -lt $specs.Count; $idx++) {
    $s = $specs[$idx]
    $ghMdUrl = "https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/$($s.Id).md"
    $issueUrl = "https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml&title=$(UrlEnc("[Amendment]: $($s.Id) - "))"

    # Maturity breakdown for this spec
    $statusGroups = @($s.Reqs | Group-Object Status)
    $statusBreakdownHtml = ($statusGroups | ForEach-Object {
        $cls = Status-Class $_.Name
        "<span class=`"status-pill $cls`">$($_.Count) $(Enc $_.Name)</span>"
    }) -join ' '

    # Dependencies HTML
    if ($s.DepIds.Count -eq 0) {
        $depsHtml = '<p class="muted-note">None — foundational specification module with no prerequisite AIAES modules.</p>'
    } elseif ($s.DepIds[0] -eq 'ALL') {
        $depsHtml = '<p class="muted-note">Applies across all selected AIAES modules declared in a conformance profile.</p>'
    } else {
        $chips = ($s.DepIds | ForEach-Object {
            $dep = $specById[$_]
            "<a class=`"dep-chip`" href=`"$($dep.Slug).html`"><span class=`"mono`">$($dep.Id)</span> $(Enc $dep.Title)</a>"
        }) -join ''
        $depsHtml = "<div class=`"chip-list`">$chips</div>"
    }

    # Reverse dependencies HTML
    $rdeps = @($revDeps[$s.Id])
    if ($rdeps.Count -eq 0) {
        $revDepsHtml = '<p class="muted-note">No other modules declare a direct prerequisite on this specification (terminal or extension module).</p>'
    } else {
        $rchips = ($rdeps | ForEach-Object {
            $rd = $specById[$_]
            "<a class=`"dep-chip`" href=`"$($rd.Slug).html`"><span class=`"mono`">$($rd.Id)</span> $(Enc $rd.Title)</a>"
        }) -join ''
        $revDepsHtml = "<div class=`"chip-list`">$rchips</div>"
    }

    # Status filter options for this spec
    $statusOptions = ($statusGroups | ForEach-Object {
        "<option value=`"$(Enc $_.Name)`">$(Enc $_.Name) ($($_.Count))</option>"
    }) -join ''

    # Requirement cards
    $reqCardsHtml = ($s.Reqs | ForEach-Object {
        $r = $_
        $sCls = Status-Class $r.Status
        $searchHay = ("$($r.Id) $($r.Status) $($r.Text)").ToLowerInvariant()
        $critIssue = "https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml&title=$(UrlEnc("[Amendment]: $($r.Id) - "))"
        @"
<article id="$($r.Id)" class="req-card" data-status="$(Enc $r.Status)" data-search="$(Enc $searchHay)"><div class="req-head"><a class="req-id" href="#$($r.Id)" title="Permalink to $($r.Id)">$($r.Id)</a><span class="status-pill $sCls">$(Enc $r.Status)</span></div><p class="req-text">$(Enc $r.Text)</p><div class="req-foot"><span>Validation: $(Enc $r.Validation).</span><a class="req-link" href="$critIssue" target="_blank" rel="noopener noreferrer">Propose change or comment &#8599;</a></div></article>
"@
    }) -join "`n"

    # Open technical questions from REVIEW_STATUS.md
    $openQs = @($reviewRows | Where-Object { $_.ModuleIds -contains $s.Id })
    if ($openQs.Count -gt 0) {
        $qRows = ($openQs | ForEach-Object {
            "<tr><td class=`"mono-cell`">$(Enc $_.ModulesText)</td><td>$(Enc $_.Question)</td><td>$(Enc $_.Evidence)</td></tr>"
        }) -join ''
        $openQHtml = @"
<div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Module(s)</th><th scope="col">Open question or release work</th><th scope="col">Evidence of resolution</th></tr></thead><tbody>$qRows</tbody></table></div>
"@
    } else {
        $openQHtml = '<p class="muted-note">See the full <a class="source-link" href="review-status.html">Open Design &amp; Validation Questions</a> register for cross-cutting release items.</p>'
    }

    # Related crosswalk mappings
    $relMaps = @($crosswalk.mappings | Where-Object { $_.specs -contains $s.Id })
    if ($relMaps.Count -gt 0) {
        $mRows = ($relMaps | ForEach-Object {
            "<tr><td><strong>$(Enc $_.framework)</strong><br><span class=`"muted-note`">$(Enc $_.version)</span></td><td>$(Enc $_.reference)</td><td>$(Enc $_.relationship)</td><td><a class=`"source-link`" href=`"$(Enc $_.source_url)`" target=`"_blank`" rel=`"noopener noreferrer`">$(Enc $_.source_label) &#8599;</a></td></tr>"
        }) -join ''
        $crosswalkHtml = @"
<section class="section white" id="crosswalk-links"><div class="wrap"><div class="eyebrow">Regulatory &amp; standards context</div><h2>Informative crosswalk references</h2><p class="section-lead">External frameworks that reference $($s.Id) in the informative crosswalk. These describe potential technical contributions, not compliance or certification claims.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Framework</th><th scope="col">Reference</th><th scope="col">Proposed relationship</th><th scope="col">Official source</th></tr></thead><tbody>$mRows</tbody></table></div><div class="resource-bar"><a class="resource-link" href="../index.html#crosswalk">Explore full interactive crosswalk &rarr;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/issues/new?template=regulatory-mapping.yml" target="_blank" rel="noopener noreferrer">Propose crosswalk refinement &#8599;</a></div></div></section>
"@
    } else {
        $crosswalkHtml = ''
    }

    # Prev / Next pager
    $prevHtml = if ($idx -gt 0) {
        $p = $specs[$idx - 1]
        "<a class=`"pager-link`" href=`"$($p.Slug).html`"><small>&larr; Previous specification</small><strong>$($p.Id) &mdash; $(Enc $p.Title)</strong></a>"
    } else { '<div></div>' }
    $nextHtml = if ($idx -lt ($specs.Count - 1)) {
        $n = $specs[$idx + 1]
        "<a class=`"pager-link next`" href=`"$($n.Slug).html`"><small>Next specification &rarr;</small><strong>$($n.Id) &mdash; $(Enc $n.Title)</strong></a>"
    } else { '<div></div>' }

    $pageHtml = @"
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="description" content="$($s.Id) — $(Enc $s.Title). AIAES 0.3 working draft candidate specification ($($s.Reqs.Count) criteria)."><link rel="icon" href="../favicon.ico" sizes="any"><link rel="shortcut icon" href="../favicon.ico"><link rel="canonical" href="https://aiauditevidencestandard.org/specifications/$($s.Slug).html"><meta property="og:site_name" content="AIAES — AI Audit Evidence Standard"><meta property="og:title" content="$($s.Id) — $(Enc $s.Title) · AIAES"><meta property="og:description" content="AIAES 0.3 working draft candidate specification ($($s.Reqs.Count) reviewable criteria, $($s.Module))."><meta property="og:type" content="article"><meta property="og:url" content="https://aiauditevidencestandard.org/specifications/$($s.Slug).html"><meta property="og:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta property="og:image:alt" content="AIAES — AI Audit Evidence Standard working draft specification library"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="$($s.Id) — $(Enc $s.Title) · AIAES"><meta name="twitter:description" content="AIAES 0.3 working draft candidate specification ($($s.Reqs.Count) reviewable criteria)."><meta name="twitter:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><link rel="stylesheet" href="../assets/spec-page.css"><title>$($s.Id) — $(Enc $s.Title) · AIAES</title></head>
<body id="top">
$(Render-Header 'specs')
<main id="main">
<section class="spec-hero"><div class="wrap"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="../index.html">AIAES</a><span aria-hidden="true">/</span><a href="../index.html#specifications">Specification library</a><span aria-hidden="true">/</span><span>$($s.Id)</span></nav><div class="hero-badges"><span class="hero-spec-id">$($s.Id)</span><span class="kind $($s.ModuleCls) on-dark">$(Enc $s.Module)</span><span class="draft">$(Enc $s.Version)</span></div><h1>$(Enc $s.Title)</h1><p class="lead">$(Enc $s.Status). Contains $($s.Reqs.Count) reviewable candidate criteria with stable requirement IDs.</p><div class="actions"><a class="btn primary" href="#requirements">Browse $($s.Reqs.Count) criteria &darr;</a><a class="btn secondary" href="$ghMdUrl" target="_blank" rel="noopener noreferrer">View Markdown on GitHub &#8599;</a><a class="btn secondary" href="$issueUrl" target="_blank" rel="noopener noreferrer">Propose change &#8599;</a></div></div></section>
<div class="meta-strip"><div class="wrap"><div class="meta-grid"><div class="meta-item"><small>Version</small><strong>$(Enc $s.Version)</strong></div><div class="meta-item"><small>Review status</small><strong>Working draft &middot; Not ratified</strong></div><div class="meta-item"><small>Classification</small><strong>$(Enc $s.Module)</strong></div><div class="meta-item"><small>Criteria count</small><strong>$($s.Reqs.Count) stable requirement IDs</strong></div></div></div></div>
<section class="section white" id="scope"><div class="wrap"><div class="eyebrow">Scope and purpose</div><h2>Scope and contract</h2><div class="prose-card"><p>$(Enc $s.Scope)</p></div><div class="dep-grid"><div class="dep-panel"><h3>Dependencies on other specifications</h3>$depsHtml</div><div class="dep-panel"><h3>Referenced as dependency by</h3>$revDepsHtml</div></div></div></section>
<section class="section" id="requirements"><div class="wrap"><div class="eyebrow">Technical requirements</div><h2>Candidate requirements ($($s.Reqs.Count))</h2><p class="section-lead">The criteria below are working-draft proposals for technical review. Neither the text nor the presence of a criterion establishes conformance. Click any requirement ID for a direct permalink.</p><div class="chip-list" style="margin-bottom:16px">$statusBreakdownHtml</div><div class="req-controls"><div class="searchbox"><input id="req-query" type="search" placeholder="Filter by ID (e.g. $($s.Reqs[0].Id)) or keyword" aria-label="Search requirements in $($s.Id)"></div><select id="req-status" aria-label="Filter requirements by status"><option value="">All statuses ($($s.Reqs.Count))</option>$statusOptions</select></div><div class="result-line"><p id="req-results" class="results" aria-live="polite">Showing $($s.Reqs.Count) of $($s.Reqs.Count) criteria</p><button id="req-reset" class="clear-filters" type="button">Clear filters</button></div><div class="req-list">
$reqCardsHtml
</div><p id="req-empty" class="empty" hidden>No criteria match the current filter. Clear filters to view all $($s.Reqs.Count) criteria.</p></div></section>
<section class="section white" id="conformance"><div class="wrap"><div class="eyebrow">Conformance boundaries</div><h2>Conformance and evidence boundary</h2><div class="prose-card"><p>$(Enc $s.Conformance)</p></div><div class="notice"><strong>Bounded claims:</strong> Technical conformance is claim-specific and distinct from operational assurance, security certification, or legal compliance. Independent implementations in any programming language should publish scope-specific test reports in separate implementation repositories.</div></div></section>
<section class="section" id="open-questions"><div class="wrap"><div class="eyebrow">Outstanding technical questions</div><h2>Open design and validation items</h2><p class="section-lead">Unresolved contracts, registry definitions, and validation evidence needed before a future release can be considered for ratification.</p>$openQHtml<div class="resource-bar"><a class="resource-link" href="review-status.html">All open design questions &amp; release gate &rarr;</a><a class="resource-link" href="$ghMdUrl" target="_blank" rel="noopener noreferrer">View $($s.Id).md on GitHub &#8599;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REQUIREMENTS.csv" target="_blank" rel="noopener noreferrer">Machine-readable REQUIREMENTS.csv &#8599;</a><a class="resource-link" href="../downloads/aiaes-0.3-working-draft.md" download="aiaes-0.3-working-draft.md">Download complete draft (.md) &darr;</a></div></div></section>
$crosswalkHtml
<div class="wrap"><nav class="spec-pager" aria-label="Specification navigation">$prevHtml<a class="pager-home" href="../index.html#specifications">All 14 specifications</a>$nextHtml</nav></div>
</main>
$footerHtml
<script>
(function(){const q=document.getElementById('req-query'),st=document.getElementById('req-status'),cards=[...document.querySelectorAll('.req-card')],res=document.getElementById('req-results'),empty=document.getElementById('req-empty'),reset=document.getElementById('req-reset');function filter(){const terms=q.value.trim().toLowerCase().split(/\s+/).filter(Boolean);let n=0;cards.forEach(c=>{const ok=(!st.value||c.dataset.status===st.value)&&terms.every(t=>c.dataset.search.includes(t));c.hidden=!ok;if(ok)n++});res.textContent='Showing '+n+' of '+cards.length+' criteria';empty.hidden=n!==0}q.addEventListener('input',filter);st.addEventListener('change',filter);reset.addEventListener('click',()=>{q.value='';st.value='';filter()});filter()})();
</script>
</body></html>
"@

    Write-Utf8 (Join-Path $outSpecDir "$($s.Slug).html") $pageHtml
}

# 6. Generate docs/specifications/review-status.html
$allReviewRowsHtml = ($reviewRows | ForEach-Object {
    $modLinks = ($_.ModuleIds | ForEach-Object {
        $m = $specById[$_]
        "<a class=`"source-link`" href=`"$($m.Slug).html`">$($m.Id)</a>"
    }) -join ', '
    "<tr><td class=`"mono-cell`">$modLinks</td><td>$(Enc $_.Question)</td><td>$(Enc $_.Evidence)</td></tr>"
}) -join "`n"

$gateItemsHtml = ($releaseGate | ForEach-Object { "<li>$(Enc $_)</li>" }) -join "`n"

$reviewHtml = @"
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="description" content="AIAES 0.3 working draft — Open design and validation questions and release gate across SPEC-01 through SPEC-14."><link rel="icon" href="../favicon.ico" sizes="any"><link rel="shortcut icon" href="../favicon.ico"><link rel="canonical" href="https://aiauditevidencestandard.org/specifications/review-status.html"><meta property="og:site_name" content="AIAES — AI Audit Evidence Standard"><meta property="og:title" content="Open Design &amp; Validation Questions · AIAES"><meta property="og:description" content="Unresolved technical contracts, registries, schemas, test vectors and release-gate prerequisites across SPEC-01 through SPEC-14."><meta property="og:type" content="article"><meta property="og:url" content="https://aiauditevidencestandard.org/specifications/review-status.html"><meta property="og:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta property="og:image:alt" content="AIAES — AI Audit Evidence Standard working draft specification library"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="Open Design &amp; Validation Questions · AIAES"><meta name="twitter:description" content="Unresolved technical contracts and release-gate items across SPEC-01 through SPEC-14."><meta name="twitter:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><link rel="stylesheet" href="../assets/spec-page.css"><title>Open Design &amp; Validation Questions · AIAES</title></head>
<body id="top">
$(Render-Header 'specs')
<main id="main">
<section class="spec-hero"><div class="wrap"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="../index.html">AIAES</a><span aria-hidden="true">/</span><a href="../index.html#specifications">Specification library</a><span aria-hidden="true">/</span><span>Open questions &amp; release gate</span></nav><div class="hero-badges"><span class="hero-spec-id">REVIEW STATUS</span><span class="draft">0.3 &middot; WORKING DRAFT &middot; NOT RATIFIED</span></div><h1>Open design and validation questions</h1><p class="lead">Unresolved technical contracts, registries, schemas, test vectors and release-gate prerequisites across SPEC-01 through SPEC-14. These are open specification work items, not evidence of defects in any product.</p><div class="actions"><a class="btn primary" href="https://github.com/DenzilGreenwood/aiaes/discussions" target="_blank" rel="noopener noreferrer">Discuss in GitHub Discussions &#8599;</a><a class="btn secondary" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REVIEW_STATUS.md" target="_blank" rel="noopener noreferrer">View Markdown on GitHub &#8599;</a><a class="btn secondary" href="../downloads/aiaes-0.3-working-draft.md" download="aiaes-0.3-working-draft.md">Download complete draft (.md) &darr;</a></div></div></section>
<section class="section white" id="open-items"><div class="wrap"><div class="eyebrow">Work items by module</div><h2>Open technical questions and evidence of resolution</h2><p class="section-lead">Exact wire contracts, test vectors, versioned schemas and independent conformance reports are not supplied in this editorial review package.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Module(s)</th><th scope="col">Open question or release work</th><th scope="col">Evidence of resolution</th></tr></thead><tbody>
$allReviewRowsHtml
</tbody></table></div></div></section>
<section class="section" id="release-gate"><div class="wrap"><div class="eyebrow">Path to release</div><h2>Release gate</h2><div class="prose-card"><ol style="margin:0;padding-left:20px;display:grid;gap:10px;font-size:15px">
$gateItemsHtml
</ol></div><div class="notice amber"><strong>No conformance or certification asserted:</strong> No implementation pass count, formal certification, production-readiness claim or standards-body endorsement is asserted by this specification library.</div><div class="resource-bar"><a class="resource-link" href="../index.html#specifications">&larr; Back to specification library</a><a class="resource-link" href="../index.html#maturity">View specification maturity breakdown &rarr;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REQUIREMENTS.csv" target="_blank" rel="noopener noreferrer">REQUIREMENTS.csv &#8599;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/SHA256SUMS.txt" target="_blank" rel="noopener noreferrer">SHA256SUMS.txt &#8599;</a></div></div></section>
</main>
$footerHtml
</body></html>
"@

Write-Utf8 (Join-Path $outSpecDir 'review-status.html') $reviewHtml

# 7. Compile single-file downloadable complete specification draft
$readmeSpecMd = Read-Utf8 (Join-Path $specSrcDir 'README.md')
$bundleParts = @(
    "# AIAES — AI Audit Evidence Standard (Complete 0.3 Working Draft Compilation)",
    "",
    "> **Status:** Independently initiated, vendor-neutral standards proposal — Working draft (`0.3`), not ratified.  ",
    "> **Originating author and initial steward:** Denzil James Greenwood  ",
    "> **Copyright:** © 2026 Denzil James Greenwood  ",
    "> **Source of truth:** <https://github.com/DenzilGreenwood/aiaes/tree/main/specifications>  ",
    "> **Online specification library:** <https://aiauditevidencestandard.org/>  ",
    "> **Licensing:** See <https://github.com/DenzilGreenwood/aiaes/blob/main/LICENSE> (specification texts subject to publication clearance; no certification or standards-body endorsement is represented).",
    "",
    "---",
    "",
    $readmeSpecMd.Trim(),
    "",
    "---",
    "",
    $reviewMd.Trim()
)

foreach ($s in $specs) {
    $bundleParts += ""
    $bundleParts += "---"
    $bundleParts += ""
    $bundleParts += $s.RawMd.Trim()
}

$bundleContent = ($bundleParts -join "`n") + "`n"
Write-Utf8 (Join-Path $outDlDir 'aiaes-0.3-working-draft.md') $bundleContent

# 8. Generate docs/sitemap.xml
$today = '2026-12-31'
$sitemapEntries = @(
    "  <url><loc>https://aiauditevidencestandard.org/</loc><lastmod>$today</lastmod><priority>1.0</priority></url>",
    "  <url><loc>https://aiauditevidencestandard.org/specifications/review-status.html</loc><lastmod>$today</lastmod><priority>0.8</priority></url>"
)
foreach ($s in $specs) {
    $sitemapEntries += "  <url><loc>https://aiauditevidencestandard.org/specifications/$($s.Slug).html</loc><lastmod>$today</lastmod><priority>0.9</priority></url>"
}
$sitemapXml = @"
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
$($sitemapEntries -join "`n")
</urlset>
"@
Write-Utf8 (Join-Path $root 'docs\sitemap.xml') ($sitemapXml + "`n")

Write-Output "Generated 14 spec HTML pages ($totalParsedReqs verified criteria), review-status.html, sitemap.xml, and docs/downloads/aiaes-0.3-working-draft.md ($($bundleContent.Length) chars)."
