<#
.SYNOPSIS
Builds docs/specifications/spec-01.html .. spec-14.html,
docs/specifications/review-status.html, docs/terminology.html,
TERMINOLOGY.md, docs/sitemap.xml, and docs/downloads/aiaes-0.3-working-draft.md
directly from specifications/*.md, specifications/REQUIREMENTS.csv,
specifications/REVIEW_STATUS.md, terminology/TERMINOLOGY.json,
and regulatory-mappings/CONTROL_CROSSWALK.json.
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

function Orig-Class([string]$cls) {
    switch ($cls) {
        'Established'            { return 'orig-established' }
        'Adapted'                { return 'orig-adapted' }
        'AIAES proposed'         { return 'orig-proposed' }
        'Technical'              { return 'orig-technical' }
        'Jurisdiction-dependent' { return 'orig-jurisdiction' }
        default                  { return 'orig-adapted' }
    }
}

# 1. Load crosswalk JSON and terminology JSON
$crosswalk = (Read-Utf8 (Join-Path $root 'regulatory-mappings\CONTROL_CROSSWALK.json')) | ConvertFrom-Json
$terminology = (Read-Utf8 (Join-Path $root 'terminology\TERMINOLOGY.json')) | ConvertFrom-Json

# Map category id -> object
$catById = @{}
foreach ($c in $terminology.categories) { $catById[$c.id] = $c }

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

    $expectedCsv = @($csvRows | Where-Object { $_.specification_id -eq $specId })
    if ($reqs.Count -ne $expectedCsv.Count) {
        throw "Parsed $($reqs.Count) requirements for $specId, expected $($expectedCsv.Count) from REQUIREMENTS.csv"
    }
    for ($r = 0; $r -lt $reqs.Count; $r++) {
        if ($reqs[$r].Id -ne $expectedCsv[$r].requirement_id) {
            throw "ID mismatch in ${specId}: $($reqs[$r].Id) vs $($expectedCsv[$r].requirement_id)"
        }
    }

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

    $plainQ = $terminology.spec_questions.$specId

    $specs += [PSCustomObject]@{
        Num        = $i
        Id         = $specId
        Slug       = $slug
        Title      = $title
        PlainQ     = $plainQ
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

$revDeps = @{}
foreach ($s in $specs) { $revDeps[$s.Id] = @() }
foreach ($s in $specs) {
    foreach ($d in $s.DepIds) {
        if ($d -ne 'ALL' -and $revDeps.ContainsKey($d)) {
            $revDeps[$d] += $s.Id
        }
    }
}

function Render-Header([string]$prefix, [string]$activeSection) {
    $specCls = if ($activeSection -eq 'specs') { ' class="active"' } else { '' }
    $termCls = if ($activeSection -eq 'terminology') { ' class="active"' } else { '' }
    $homeUrl = if ($prefix -eq '') { 'index.html' } else { '../index.html' }
    $termUrl = if ($prefix -eq '') { 'terminology.html' } else { '../terminology.html' }
    return @"
<a class="skip" href="#main">Skip to content</a>
<header class="nav"><div class="wrap navbar"><a class="brand" href="$homeUrl" aria-label="AIAES home"><span class="mark" aria-hidden="true">AE</span>AIAES</a><nav class="navlinks" aria-label="Main navigation"><a href="$homeUrl#overview">Overview</a><a href="$termUrl"$termCls>Terminology</a><a href="$homeUrl#architecture">How it works</a><a href="$homeUrl#validation">Validation</a><a href="$homeUrl#layers">Where it fits</a><a href="$homeUrl#specifications"$specCls>Specifications</a><a href="$homeUrl#crosswalk">Alignment</a><a href="$homeUrl#collaborate">Participate</a><a href="https://github.com/DenzilGreenwood/aiaes" target="_blank" rel="noopener noreferrer">GitHub &#8599;</a></nav><span class="draft">0.3 &middot; WORKING DRAFT</span></div></header>
"@
}

function Render-Footer([string]$prefix) {
    $homeUrl = if ($prefix -eq '') { 'index.html' } else { '../index.html' }
    $termUrl = if ($prefix -eq '') { 'terminology.html' } else { '../terminology.html' }
    return @"
<footer class="footer"><div class="wrap footer-inner"><div><strong>AIAES &middot; AI Audit Evidence Standard</strong><small>0.3 working draft &middot; Independently initiated, vendor-neutral standards proposal &middot; Copyright &copy; 2026 Denzil James Greenwood<br>Website content &amp; diagrams: CC BY 4.0 &middot; Website code: Apache 2.0 &middot; Specification drafts: review permissions apply pending final clearance &middot; Not a ratified standard, certification, or legal advice.</small></div><div class="footer-links"><a class="footlink" href="$homeUrl">Home</a><a class="footlink" href="$termUrl">Terminology</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes" target="_blank" rel="noopener noreferrer">GitHub</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/CONTRIBUTING.md" target="_blank" rel="noopener noreferrer">Contributing</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/SECURITY.md" target="_blank" rel="noopener noreferrer">Security</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/GOVERNANCE.md" target="_blank" rel="noopener noreferrer">Governance</a><a class="footlink" href="https://github.com/DenzilGreenwood/aiaes/blob/main/LICENSE" target="_blank" rel="noopener noreferrer">License</a><a class="footlink" href="#top">Back to top &#8593;</a></div></div></footer>
"@
}

# 5. Generate SPEC-01 .. SPEC-14 HTML pages
for ($idx = 0; $idx -lt $specs.Count; $idx++) {
    $s = $specs[$idx]
    $ghMdUrl = "https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/$($s.Id).md"
    $issueUrl = "https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml&title=$(UrlEnc("[Amendment]: $($s.Id) - "))"

    $statusGroups = @($s.Reqs | Group-Object Status)
    $statusBreakdownHtml = ($statusGroups | ForEach-Object {
        $cls = Status-Class $_.Name
        "<span class=`"status-pill $cls`">$($_.Count) $(Enc $_.Name)</span>"
    }) -join ' '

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

    # Related glossary terms for this spec
    $relTerms = @($terminology.terms | Where-Object { $_.specs -contains $s.Id })
    $relTermsHtml = if ($relTerms.Count -gt 0) {
        $tChips = ($relTerms | ForEach-Object {
            "<a class=`"dep-chip`" href=`"../terminology.html#term-$($_.id)`">$(Enc $_.term)</a>"
        }) -join ''
        "<div class=`"dep-panel`" style=`"margin-top:18px`"><h3>Key terminology used in $($s.Id)</h3><div class=`"chip-list`">$tChips</div></div>"
    } else { '' }

    $statusOptions = ($statusGroups | ForEach-Object {
        "<option value=`"$(Enc $_.Name)`">$(Enc $_.Name) ($($_.Count))</option>"
    }) -join ''

    $reqCardsHtml = ($s.Reqs | ForEach-Object {
        $r = $_
        $sCls = Status-Class $r.Status
        $searchHay = ("$($r.Id) $($r.Status) $($r.Text)").ToLowerInvariant()
        $critIssue = "https://github.com/DenzilGreenwood/aiaes/issues/new?template=specification-amendment.yml&title=$(UrlEnc("[Amendment]: $($r.Id) - "))"
        @"
<article id="$($r.Id)" class="req-card" data-status="$(Enc $r.Status)" data-search="$(Enc $searchHay)"><div class="req-head"><a class="req-id" href="#$($r.Id)" title="Permalink to $($r.Id)">$($r.Id)</a><span class="status-pill $sCls">$(Enc $r.Status)</span></div><p class="req-text">$(Enc $r.Text)</p><div class="req-foot"><span>Validation: $(Enc $r.Validation).</span><a class="req-link" href="$critIssue" target="_blank" rel="noopener noreferrer">Propose change or comment &#8599;</a></div></article>
"@
    }) -join "`n"

    $openQs = @($reviewRows | Where-Object { $_.ModuleIds -contains $s.Id })
    if ($openQs.Count -gt 0) {
        $qRows = ($openQs | ForEach-Object {
            "<tr><td class=`"mono-cell`">$(Enc $_.ModulesText)</td><td>$(Enc $_.Question)</td><td>$(Enc $_.Evidence)</td></tr>"
        }) -join ''
        $openQHtml = @"
<div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Module(s)</th><th scope="col">Open question or release work</th><th scope="col">Evidence of resolution</th></tr></thead><tbody>$qRows</tbody></table></div>
"@
    } else {
        $openQHtml = '<p class="muted-note">See the full <a class="source-link" href="review-status.html">Open Design &amp; Validation Questions</a> register for cross-cutting items.</p>'
    }

    $relMaps = @($crosswalk.mappings | Where-Object { $_.specs -contains $s.Id })
    if ($relMaps.Count -gt 0) {
        $mRows = ($relMaps | ForEach-Object {
            "<tr><td><strong>$(Enc $_.framework)</strong><br><span class=`"muted-note`">$(Enc $_.version)</span></td><td>$(Enc $_.reference)</td><td>$(Enc $_.relationship)</td><td><a class=`"source-link`" href=`"$(Enc $_.source_url)`" target=`"_blank`" rel=`"noopener noreferrer`">$(Enc $_.source_label) &#8599;</a></td></tr>"
        }) -join ''
        $crosswalkHtml = @"
<section class="section white" id="crosswalk-links"><div class="wrap"><div class="eyebrow">Regulatory &amp; standards context</div><h2>Informative mapping references</h2><p class="section-lead">External frameworks that reference $($s.Id) in the informative mapping between requirements. These describe potential technical contributions, not compliance or certification claims.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Framework</th><th scope="col">Reference</th><th scope="col">Proposed relationship</th><th scope="col">Official source</th></tr></thead><tbody>$mRows</tbody></table></div><div class="resource-bar"><a class="resource-link" href="../index.html#crosswalk">Explore full interactive mapping &rarr;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/issues/new?template=regulatory-mapping.yml" target="_blank" rel="noopener noreferrer">Propose mapping refinement &#8599;</a></div></div></section>
"@
    } else {
        $crosswalkHtml = ''
    }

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
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="description" content="$($s.Id) — $(Enc $s.Title). $(Enc $s.PlainQ) AIAES 0.3 working draft ($($s.Reqs.Count) criteria)."><link rel="icon" href="../favicon.ico" sizes="any"><link rel="shortcut icon" href="../favicon.ico"><link rel="canonical" href="https://aiauditevidencestandard.org/specifications/$($s.Slug).html"><meta property="og:site_name" content="AIAES — AI Audit Evidence Standard"><meta property="og:title" content="$($s.Id) — $(Enc $s.Title) · AIAES"><meta property="og:description" content="$(Enc $s.PlainQ) ($($s.Reqs.Count) reviewable criteria, $($s.Module))."><meta property="og:type" content="article"><meta property="og:url" content="https://aiauditevidencestandard.org/specifications/$($s.Slug).html"><meta property="og:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta property="og:image:alt" content="AIAES — AI Audit Evidence Standard working draft specification library"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="$($s.Id) — $(Enc $s.Title) · AIAES"><meta name="twitter:description" content="$(Enc $s.PlainQ) ($($s.Reqs.Count) reviewable criteria)."><meta name="twitter:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><link rel="stylesheet" href="../assets/spec-page.css"><title>$($s.Id) — $(Enc $s.Title) · AIAES</title></head>
<body id="top">
$(Render-Header '..' 'specs')
<main id="main">
<section class="spec-hero"><div class="wrap"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="../index.html">AIAES</a><span aria-hidden="true">/</span><a href="../index.html#specifications">Specification library</a><span aria-hidden="true">/</span><span>$($s.Id)</span></nav><div class="hero-badges"><span class="hero-spec-id">$($s.Id)</span><span class="kind $($s.ModuleCls) on-dark">$(Enc $s.Module)</span><span class="draft">$(Enc $s.Version)</span></div><h1>$(Enc $s.Title)</h1><div class="spec-question-box"><strong>Question it helps address</strong><span>$(Enc $s.PlainQ)</span></div><p class="lead">$(Enc $s.Status). Contains $($s.Reqs.Count) reviewable candidate criteria with stable requirement IDs.</p><div class="actions"><a class="btn primary" href="#requirements">Browse $($s.Reqs.Count) criteria &darr;</a><a class="btn secondary" href="$ghMdUrl" target="_blank" rel="noopener noreferrer">View Markdown on GitHub &#8599;</a><a class="btn secondary" href="$issueUrl" target="_blank" rel="noopener noreferrer">Propose change &#8599;</a></div></div></section>
<div class="meta-strip"><div class="wrap"><div class="meta-grid"><div class="meta-item"><small>Version</small><strong>$(Enc $s.Version)</strong></div><div class="meta-item"><small>Review status</small><strong>Working draft &middot; Not formally approved</strong></div><div class="meta-item"><small>Classification</small><strong>$(Enc $s.Module)</strong></div><div class="meta-item"><small>Criteria count</small><strong>$($s.Reqs.Count) stable requirement IDs</strong></div></div></div></div>
<section class="section white" id="scope"><div class="wrap"><div class="eyebrow">Scope and purpose</div><h2>Scope and requirements</h2><div class="prose-card"><p>$(Enc $s.Scope)</p></div><div class="dep-grid"><div class="dep-panel"><h3>Dependencies on other specifications</h3>$depsHtml</div><div class="dep-panel"><h3>Referenced as dependency by</h3>$revDepsHtml</div></div>$relTermsHtml</div></section>
<section class="section" id="requirements"><div class="wrap"><div class="eyebrow">Technical requirements</div><h2>Candidate requirements ($($s.Reqs.Count))</h2><p class="section-lead">The criteria below are working-draft proposals for technical review. Neither the text nor the presence of a criterion establishes conformance. Click any requirement ID for a direct permalink, or inspect definitions in the <a class="source-link" href="../terminology.html">AIAES Shared Terminology Register</a>.</p><div class="chip-list" style="margin-bottom:16px">$statusBreakdownHtml</div><div class="req-controls"><div class="searchbox"><input id="req-query" type="search" placeholder="Filter by ID (e.g. $($s.Reqs[0].Id)) or keyword" aria-label="Search requirements in $($s.Id)"></div><select id="req-status" aria-label="Filter requirements by status"><option value="">All statuses ($($s.Reqs.Count))</option>$statusOptions</select></div><div class="result-line"><p id="req-results" class="results" aria-live="polite">Showing $($s.Reqs.Count) of $($s.Reqs.Count) criteria</p><button id="req-reset" class="clear-filters" type="button">Clear filters</button></div><div class="req-list">
$reqCardsHtml
</div><p id="req-empty" class="empty" hidden>No criteria match the current filter. Clear filters to view all $($s.Reqs.Count) criteria.</p></div></section>
<section class="section white" id="conformance"><div class="wrap"><div class="eyebrow">Conformance boundaries</div><h2>Conformance and evidence boundary</h2><div class="prose-card"><p>$(Enc $s.Conformance)</p></div><div class="notice"><strong>Conclusions with defined limitations:</strong> Technical conformance is claim-specific and distinct from operational assurance, security certification, or legal compliance. Independent implementations in any programming language should publish scope-specific test reports in separate implementation repositories.</div></div></section>
<section class="section" id="open-questions"><div class="wrap"><div class="eyebrow">Outstanding technical questions</div><h2>Open design and validation items</h2><p class="section-lead">Unresolved requirements, registry definitions, and validation evidence needed before a future release can be considered for formal approval.</p>$openQHtml<div class="resource-bar"><a class="resource-link" href="review-status.html">All open design questions &amp; release requirements &rarr;</a><a class="resource-link" href="../terminology.html">Common terminology &amp; glossary &rarr;</a><a class="resource-link" href="$ghMdUrl" target="_blank" rel="noopener noreferrer">View $($s.Id).md on GitHub &#8599;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REQUIREMENTS.csv" target="_blank" rel="noopener noreferrer">Machine-readable REQUIREMENTS.csv &#8599;</a><a class="resource-link" href="../downloads/aiaes-0.3-working-draft.md" download="aiaes-0.3-working-draft.md">Download complete draft (.md) &darr;</a></div></div></section>
$crosswalkHtml
<div class="wrap"><nav class="spec-pager" aria-label="Specification navigation">$prevHtml<a class="pager-home" href="../index.html#specifications">All 14 specifications</a>$nextHtml</nav></div>
</main>
$(Render-Footer '..')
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
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="description" content="AIAES 0.3 working draft — Open design and validation questions and requirements before release across SPEC-01 through SPEC-14."><link rel="icon" href="../favicon.ico" sizes="any"><link rel="shortcut icon" href="../favicon.ico"><link rel="canonical" href="https://aiauditevidencestandard.org/specifications/review-status.html"><meta property="og:site_name" content="AIAES — AI Audit Evidence Standard"><meta property="og:title" content="Open Design &amp; Validation Questions · AIAES"><meta property="og:description" content="Unresolved technical requirements, registries, schemas, test cases and items required before release across SPEC-01 through SPEC-14."><meta property="og:type" content="article"><meta property="og:url" content="https://aiauditevidencestandard.org/specifications/review-status.html"><meta property="og:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta property="og:image:alt" content="AIAES — AI Audit Evidence Standard working draft specification library"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="Open Design &amp; Validation Questions · AIAES"><meta name="twitter:description" content="Unresolved technical questions and requirements before release across SPEC-01 through SPEC-14."><meta name="twitter:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><link rel="stylesheet" href="../assets/spec-page.css"><title>Open Design &amp; Validation Questions · AIAES</title></head>
<body id="top">
$(Render-Header '..' 'specs')
<main id="main">
<section class="spec-hero"><div class="wrap"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="../index.html">AIAES</a><span aria-hidden="true">/</span><a href="../index.html#specifications">Specification library</a><span aria-hidden="true">/</span><span>Open questions &amp; release requirements</span></nav><div class="hero-badges"><span class="hero-spec-id">REVIEW STATUS</span><span class="draft">0.3 &middot; WORKING DRAFT &middot; NOT FORMALLY APPROVED</span></div><h1>Open design and validation questions</h1><p class="lead">Unresolved technical requirements, registries, schemas, tests and prerequisites required before release across SPEC-01 through SPEC-14. These are open specification work items, not evidence of defects in any product.</p><div class="actions"><a class="btn primary" href="https://github.com/DenzilGreenwood/aiaes/discussions" target="_blank" rel="noopener noreferrer">Discuss in GitHub Discussions &#8599;</a><a class="btn secondary" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REVIEW_STATUS.md" target="_blank" rel="noopener noreferrer">View Markdown on GitHub &#8599;</a><a class="btn secondary" href="../downloads/aiaes-0.3-working-draft.md" download="aiaes-0.3-working-draft.md">Download complete draft (.md) &darr;</a></div></div></section>
<section class="section white" id="open-items"><div class="wrap"><div class="eyebrow">Work items by module</div><h2>Open technical questions and evidence of resolution</h2><p class="section-lead">Exact data exchange formats, test cases, versioned schemas and independent conformance reports are not supplied in this editorial review package.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Module(s)</th><th scope="col">Open question or release work</th><th scope="col">Evidence of resolution</th></tr></thead><tbody>
$allReviewRowsHtml
</tbody></table></div></div></section>
<section class="section" id="release-gate"><div class="wrap"><div class="eyebrow">Path to release</div><h2>Requirements that must be completed before release</h2><div class="prose-card"><ol style="margin:0;padding-left:20px;display:grid;gap:10px;font-size:15px">
$gateItemsHtml
</ol></div><div class="notice amber"><strong>No conformance or certification asserted:</strong> No implementation pass count, formal certification, production-readiness claim or standards-body endorsement is asserted by this specification library.</div><div class="resource-bar"><a class="resource-link" href="../index.html#specifications">&larr; Back to specification library</a><a class="resource-link" href="../terminology.html">Common terminology &amp; glossary &rarr;</a><a class="resource-link" href="../index.html#maturity">View specification maturity breakdown &rarr;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/REQUIREMENTS.csv" target="_blank" rel="noopener noreferrer">REQUIREMENTS.csv &#8599;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/specifications/SHA256SUMS.txt" target="_blank" rel="noopener noreferrer">SHA256SUMS.txt &#8599;</a></div></div></section>
</main>
$(Render-Footer '..')
</body></html>
"@

Write-Utf8 (Join-Path $outSpecDir 'review-status.html') $reviewHtml

# 7. Generate docs/terminology.html (searchable, filterable 65-term common language & glossary page)
$q7Html = ($terminology.fundamental_questions | ForEach-Object {
    "<article class=`"q7-card`"><span class=`"q7-num`">$($_.num)</span><h3>$(Enc $_.topic)</h3><p class=`"q7-q`">$(Enc $_.question)</p><p class=`"q7-scope`">$(Enc $_.scope)</p></article>"
}) -join "`n"

$decHtml = ($terminology.decision_outcomes | ForEach-Object {
    "<article class=`"decision-card`"><span class=`"decision-pill $($_.cls)`">$($_.code)</span><p>$(Enc $_.definition)</p></article>"
}) -join "`n"

$catOptionsHtml = ($terminology.categories | ForEach-Object {
    $cid = $_.id
    $cCount = @($terminology.terms | Where-Object { $_.category -eq $cid }).Count
    "<option value=`"$cid`">$($_.code). $(Enc $_.name) ($cCount)</option>"
}) -join ''

$specOptionsHtml = ($specs | ForEach-Object {
    "<option value=`"$($_.Id)`">$($_.Id) — $(Enc $_.Title)</option>"
}) -join ''

$origOptionsHtml = ($terminology.definition_classifications | ForEach-Object {
    $oname = $_.name
    $oCount = @($terminology.terms | Where-Object { $_.classification -eq $oname }).Count
    "<option value=`"$(Enc $oname)`">$(Enc $oname) ($oCount)</option>"
}) -join ''

$origLegendHtml = ($terminology.definition_classifications | ForEach-Object {
    "<tr><td><span class=`"orig-pill $($_.cls)`">$(Enc $_.name)</span></td><td>$(Enc $_.meaning)</td></tr>"
}) -join "`n"

$distinctionsHtml = ($terminology.distinctions_table | ForEach-Object {
    "<tr><td><strong>$(Enc $_.term)</strong></td><td>$(Enc $_.establishes)</td><td>$(Enc $_.not_establishes)</td></tr>"
}) -join "`n"

$termCardsHtml = ($terminology.terms | ForEach-Object {
    $t = $_
    $catObj = $catById[$t.category]
    $origCls = Orig-Class $t.classification
    $specList = ($t.specs -join ' ')
    $specChips = ($t.specs | ForEach-Object {
        $sp = $specById[$_]
        "<a class=`"spec-chip`" href=`"specifications/$($sp.Slug).html`">$($sp.Id)</a>"
    }) -join ''
    $altsText = if ($t.alternatives.Count -gt 0) { ($t.alternatives -join '; ') } else { 'None listed' }
    $notEqText = if ($t.not_equivalent.Count -gt 0) { ($t.not_equivalent -join '; ') } else { 'None listed' }
    $hay = ("$($t.term) $($catObj.name) $($t.classification) $($t.plain_definition) $($t.technical_definition) $specList $altsText $notEqText $($t.source)").ToLowerInvariant()
    $defIssue = "https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml&title=$(UrlEnc("[Terminology]: $($t.term)"))"
    @"
<article id="term-$($t.id)" class="term-card" data-category="$($t.category)" data-origin="$(Enc $t.classification)" data-specs="$specList" data-search="$(Enc $hay)"><div class="term-head"><a class="term-title" href="#term-$($t.id)" title="Permalink to $(Enc $t.term)">$(Enc $t.term)</a><div class="term-badges"><span class="orig-pill $origCls">$(Enc $t.classification)</span><span class="status-pill status-historical">$($catObj.code) &middot; $(Enc $catObj.name)</span></div></div><p class="term-plain">$(Enc $t.plain_definition)</p><div class="term-details"><div class="term-block"><strong>Technical precision</strong>$(Enc $t.technical_definition)</div><div class="term-block warn"><strong>Do not treat as equivalent</strong>$(Enc $notEqText)</div><div class="term-block"><strong>Alternative wording</strong>$(Enc $altsText)</div><div class="term-block"><strong>Source / reference</strong>$(Enc $t.source)</div></div><div class="term-foot"><div class="spec-chips">$specChips</div><span>$($terminology.version) &middot; <a class="req-link" href="$defIssue" target="_blank" rel="noopener noreferrer">Propose definition revision &#8599;</a></span></div></article>
"@
}) -join "`n"

$wordingRowsHtml = ($terminology.website_wording_guide | ForEach-Object {
    "<tr><td class=`"mono-cell`">$(Enc $_.technical)</td><td>$(Enc $_.preferred)</td></tr>"
}) -join "`n"

$respRowsHtml = ($terminology.responsibility_levels | ForEach-Object {
    $hl = if ($_.PSObject.Properties['highlight'] -and $_.highlight) { ' style="background:#e9f5f1;font-weight:700"' } else { '' }
    "<tr$hl><td><strong>$(Enc $_.level)</strong></td><td>$(Enc $_.responsibility)</td></tr>"
}) -join "`n"

$termCount = $terminology.terms.Count

$terminologyHtml = @"
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><meta name="description" content="AIAES Shared Terminology Register ($termCount terms): plain-language and technical definitions with origin classifications shared across attorneys, auditors, governance officers and engineers."><link rel="icon" href="favicon.ico" sizes="any"><link rel="shortcut icon" href="favicon.ico"><link rel="canonical" href="https://aiauditevidencestandard.org/terminology.html"><meta property="og:site_name" content="AIAES — AI Audit Evidence Standard"><meta property="og:title" content="Common Language &amp; Shared Terminology Register · AIAES"><meta property="og:description" content="$termCount shared terms with origin classifications, 7 fundamental questions, and 4 standard governance decision outcomes for consistent AI audit communication."><meta property="og:type" content="article"><meta property="og:url" content="https://aiauditevidencestandard.org/terminology.html"><meta property="og:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta property="og:image:alt" content="AIAES — AI Audit Evidence Standard shared terminology register"><meta name="twitter:card" content="summary_large_image"><meta name="twitter:title" content="Common Language &amp; Shared Terminology Register · AIAES"><meta name="twitter:description" content="$termCount shared terms and plain-language definitions for auditing artificial intelligence."><meta name="twitter:image" content="https://aiauditevidencestandard.org/assets/og-card.png"><link rel="stylesheet" href="assets/spec-page.css"><title>Common Language &amp; Shared Terminology Register · AIAES</title></head>
<body id="top">
$(Render-Header '' 'terminology')
<main id="main">
<section class="spec-hero"><div class="wrap"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="index.html">AIAES</a><span aria-hidden="true">/</span><span>Common language and definitions</span></nav><div class="hero-badges"><span class="hero-spec-id">TERMINOLOGY REGISTER</span><span class="draft">$($terminology.version) &middot; $termCount TERMS</span></div><h1>Common language and definitions</h1><p class="lead">A shared vocabulary that an attorney, auditor, governance officer and software engineer can interpret consistently across the website, candidate specifications, diagrams and future verification materials.</p><div class="actions"><a class="btn primary" href="#glossary">Search $termCount terms &darr;</a><a class="btn secondary" href="https://github.com/DenzilGreenwood/aiaes/blob/main/TERMINOLOGY.md" target="_blank" rel="noopener noreferrer">View TERMINOLOGY.md on GitHub &#8599;</a><a class="btn secondary" href="https://github.com/DenzilGreenwood/aiaes/discussions" target="_blank" rel="noopener noreferrer">Discuss definitions &#8599;</a></div></div></section>
<section class="section white" id="seven-questions"><div class="wrap"><div class="eyebrow">Communication framework</div><h2>Seven fundamental questions for auditing AI</h2><p class="section-lead">AIAES organizes communication around seven questions shared by legal, audit, governance and engineering audiences. These are proposed communication categories, not additional specifications.</p><div class="q7-grid">
$q7Html
</div></div></section>
<section class="section" id="decisions"><div class="wrap"><div class="eyebrow">Standard governance outcomes</div><h2>Four governance decision outcomes</h2><p class="section-lead">Consistent definitions for the four policy evaluation outcomes referenced across SPEC-03, SPEC-04 and SPEC-05.</p><div class="decision-grid">
$decHtml
</div><div class="notice"><strong>Important distinction:</strong> These are governance decision outcomes. They should not be confused with execution outcomes or audit findings. Likewise, approval, authorization and execution are distinct events: a reviewer approving a payment request does not prove that the payment was authorized for dispatch or that it actually occurred.</div><h3 style="margin:28px 0 8px;font-size:20px;letter-spacing:-.02em">What key terms establish — and what they do not establish</h3><p class="section-lead" style="margin-bottom:14px">Many disagreements in AI governance arise when terms are treated as interchangeable. AIAES preserves these distinctions explicitly:</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Term</th><th scope="col">What it establishes</th><th scope="col">What it does not establish</th></tr></thead><tbody>
$distinctionsHtml
</tbody></table></div></div></section>
<section class="section white" id="glossary"><div class="wrap"><div class="eyebrow">Shared terminology register</div><h2>AIAES shared terminology register ($termCount terms)</h2><p class="section-lead">Filter by keyword, domain category, definition origin classification or related specification. Classifying each definition by origin clarifies whether AIAES is citing established terminology, adapting it, or proposing a new working definition.</p><div class="table-wrap" style="margin-bottom:18px"><table class="spec-table"><thead><tr><th scope="col">Definition classification</th><th scope="col">Meaning</th></tr></thead><tbody>
$origLegendHtml
</tbody></table></div><div class="notice amber"><strong>Working-definition notice:</strong> $(Enc $terminology.notice) A valid digital signature or cryptographic commitment does not independently prove that recorded information is true, complete, sufficient or legally admissible.</div><div class="term-controls"><div class="searchbox"><input id="term-query" type="search" placeholder="Search term, definition, synonym or non-equivalent term" aria-label="Search AIAES terminology"></div><select id="term-cat" aria-label="Filter terminology by category"><option value="">All 5 categories ($termCount)</option>$catOptionsHtml</select><select id="term-orig" aria-label="Filter terminology by definition origin"><option value="">All 5 origins ($termCount)</option>$origOptionsHtml</select><select id="term-spec" aria-label="Filter terminology by specification"><option value="">All 14 specifications</option>$specOptionsHtml</select></div><div class="result-line"><p id="term-results" class="results" aria-live="polite">Showing $termCount of $termCount terms</p><button id="term-reset" class="clear-filters" type="button">Clear filters</button></div><div class="term-list">
$termCardsHtml
</div><p id="term-empty" class="empty" hidden>No terms match the current filter. Clear filters to browse all $termCount terms.</p></div></section>
<section class="section" id="wording-guide"><div class="wrap"><div class="eyebrow">Editorial clarity</div><h2>Plain-language website wording guide</h2><p class="section-lead">To keep the public website accessible without diminishing technical precision inside the candidate specifications, AIAES pairs technical terms with plain-language website equivalents. Technical distinctions (such as freshness vs. expiration, hashes vs. commitments vs. signatures) remain preserved inside SPEC-01 through SPEC-14.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Technical terminology</th><th scope="col">Preferred plain-language website wording</th></tr></thead><tbody>
$wordingRowsHtml
</tbody></table></div></div></section>
<section class="section white" id="evidence-and-compliance"><div class="wrap"><div class="eyebrow">Responsibility boundaries</div><h2>Evidence, assessment and legal compliance</h2><p class="section-lead">Clarifying how technical audit evidence relates to organizational governance, independent assessment and legal determinations.</p><div class="table-wrap"><table class="spec-table"><thead><tr><th scope="col">Level</th><th scope="col">Responsibility</th></tr></thead><tbody>
$respRowsHtml
</tbody></table></div><div class="notice"><strong>Change control for definitions:</strong> Any proposed changes to glossary definitions should be reviewed through <a class="source-link" href="https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml" target="_blank" rel="noopener noreferrer">GitHub Issues</a> or <a class="source-link" href="https://github.com/DenzilGreenwood/aiaes/discussions" target="_blank" rel="noopener noreferrer">GitHub Discussions</a>, because altering a shared definition can change how multiple specifications are interpreted.</div><div class="resource-bar"><a class="resource-link" href="index.html">&larr; Back to AIAES homepage</a><a class="resource-link" href="index.html#specifications">Explore 14 specifications &rarr;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/TERMINOLOGY.md" target="_blank" rel="noopener noreferrer">TERMINOLOGY.md &#8599;</a><a class="resource-link" href="https://github.com/DenzilGreenwood/aiaes/blob/main/terminology/TERMINOLOGY.json" target="_blank" rel="noopener noreferrer">Machine-readable TERMINOLOGY.json &#8599;</a></div></div></section>
</main>
$(Render-Footer '')
<script>
(function(){const q=document.getElementById('term-query'),cat=document.getElementById('term-cat'),orig=document.getElementById('term-orig'),sp=document.getElementById('term-spec'),cards=[...document.querySelectorAll('.term-card')],res=document.getElementById('term-results'),empty=document.getElementById('term-empty'),reset=document.getElementById('term-reset');function filter(){const terms=q.value.trim().toLowerCase().split(/\s+/).filter(Boolean);let n=0;cards.forEach(c=>{const ok=(!cat.value||c.dataset.category===cat.value)&&(!orig.value||c.dataset.origin===orig.value)&&(!sp.value||c.dataset.specs.split(' ').includes(sp.value))&&terms.every(t=>c.dataset.search.includes(t));c.hidden=!ok;if(ok)n++});res.textContent='Showing '+n+' of '+cards.length+' terms';empty.hidden=n!==0}q.addEventListener('input',filter);cat.addEventListener('change',filter);orig.addEventListener('change',filter);sp.addEventListener('change',filter);reset.addEventListener('click',()=>{q.value='';cat.value='';orig.value='';sp.value='';filter()});filter()})();
</script>
</body></html>
"@

Write-Utf8 (Join-Path $root 'docs\terminology.html') $terminologyHtml

# 8. Generate TERMINOLOGY.md at repository root
$mdLines = @(
    "# AIAES Shared Terminology Register",
    "",
    "**Version:** $($terminology.version) · **Review status:** $($terminology.review_status) · **Updated:** $($terminology.updated)",
    "",
    "[Searchable web glossary](https://aiauditevidencestandard.org/terminology.html) · [Machine-readable JSON](terminology/TERMINOLOGY.json) · [Specification Index](specifications/README.md) · [README](README.md) · [Propose a definition change](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml)",
    "",
    "> **Working-definition notice:** $($terminology.notice)",
    "",
    "## Definition origin classifications",
    "",
    "Every entry in this register is classified by its origin so reviewers can distinguish established legal or audit concepts from AIAES working proposals:",
    "",
    "| Classification | Meaning |",
    "|---|---|"
)
foreach ($dc in $terminology.definition_classifications) {
    $mdLines += "| **$($dc.name)** | $($dc.meaning) |"
}
$mdLines += ""
$mdLines += "## Change-control rule"
$mdLines += ""
$mdLines += 'Any proposed changes to definitions in this register must be reviewed through [GitHub Issues](https://github.com/DenzilGreenwood/aiaes/issues/new?template=documentation-correction.yml) or [GitHub Discussions](https://github.com/DenzilGreenwood/aiaes/discussions), because changing a shared definition can change how multiple candidate specifications (`SPEC-01`–`SPEC-14`) are interpreted. Edit [`terminology/TERMINOLOGY.json`](terminology/TERMINOLOGY.json) and regenerate `TERMINOLOGY.md` and `docs/terminology.html` via `scripts/build-spec-pages.ps1`.'
$mdLines += ""
$mdLines += "## Seven fundamental questions (communication framework)"
$mdLines += ""
$mdLines += "These seven questions organize communication across attorneys, auditors, governance officers, and software engineers. They are proposed communication categories, not additional specifications."
$mdLines += ""
$mdLines += "| # | Theme | Fundamental question | Focus |"
$mdLines += "|---|---|---|---|"
foreach ($q7 in $terminology.fundamental_questions) {
    $mdLines += "| $($q7.num) | **$($q7.topic)** | $($q7.question) | $($q7.scope) |"
}
$mdLines += ""
$mdLines += "## Standard governance decision outcomes"
$mdLines += ""
$mdLines += "| Outcome | Definition |"
$mdLines += "|---|---|"
foreach ($d in $terminology.decision_outcomes) {
    $mdLines += "| **$($d.code)** | $($d.definition) |"
}
$mdLines += ""
$mdLines += "> These are governance decision outcomes. They should not be confused with execution outcomes or audit findings."
$mdLines += ""
$mdLines += "## What key terms establish vs. what they do not establish"
$mdLines += ""
$mdLines += "| Term | What it establishes | What it does not establish |"
$mdLines += "|---|---|---|"
foreach ($dt in $terminology.distinctions_table) {
    $mdLines += "| **$($dt.term)** | $($dt.establishes) | $($dt.not_establishes) |"
}
$mdLines += ""
$mdLines += "## Shared glossary ($termCount terms)"
$mdLines += ""

foreach ($cat in $terminology.categories) {
    $mdLines += "### $($cat.code). $($cat.name)"
    $mdLines += ""
    $mdLines += "> $($cat.note)"
    $mdLines += ""
    $catTerms = @($terminology.terms | Where-Object { $_.category -eq $cat.id })
    foreach ($t in $catTerms) {
        $specLinks = ($t.specs | ForEach-Object { "[$_](specifications/$_.md)" }) -join ', '
        $mdLines += "#### $($t.term)"
        $mdLines += ""
        $mdLines += "- **Origin classification:** $($t.classification)"
        $mdLines += "- **Plain-language definition:** $($t.plain_definition)"
        $mdLines += "- **Technical precision:** $($t.technical_definition)"
        $mdLines += "- **Related specifications:** $specLinks"
        $mdLines += "- **Source / established standard:** $($t.source)"
        $mdLines += "- **Alternative terminology:** $($t.alternatives -join '; ')"
        $mdLines += "- **Do not treat as equivalent:** $($t.not_equivalent -join '; ')"
        $mdLines += "- **Review status & version:** $($terminology.version) — Open for review"
        $mdLines += ""
    }
}

$mdLines += "## Plain-language website wording guide"
$mdLines += ""
$mdLines += 'The public website uses plain-language phrasing where helpful for non-technical readers while retaining exact technical distinctions inside `specifications/SPEC-01.md`–`SPEC-14.md`.'
$mdLines += ""
$mdLines += "| Technical terminology | Preferred website wording |"
$mdLines += "|---|---|"
foreach ($w in $terminology.website_wording_guide) {
    $mdLines += "| $($w.technical) | $($w.preferred) |"
}

$mdLines += ""
$mdLines += "## Three-level communication architecture"
$mdLines += ""
foreach ($cl in $terminology.communication_levels) {
    $mdLines += "- **$($cl.level) — $($cl.title)** (*$($cl.audience)*): $($cl.topics -join '; ')."
}

$mdLines += ""
$mdLines += "## Evidence, assessment, and legal compliance"
$mdLines += ""
$mdLines += "| Level | Responsibility |"
$mdLines += "|---|---|"
foreach ($rl in $terminology.responsibility_levels) {
    $mdLines += "| **$($rl.level)** | $($rl.responsibility) |"
}
$mdLines += ""
$mdLines += "AIAES can help provide information that supports assessments at several of these levels. It does not itself make the legal determination."

Write-Utf8 (Join-Path $root 'TERMINOLOGY.md') (($mdLines -join "`n") + "`n")

# 9. Compile single-file downloadable complete specification draft
$readmeSpecMd = Read-Utf8 (Join-Path $specSrcDir 'README.md')
$bundleParts = @(
    "# AIAES — AI Audit Evidence Standard (Complete 0.3 Working Draft Compilation)",
    "",
    "> **Status:** Independently initiated, vendor-neutral standards proposal — Working draft (`0.3`), not ratified.  ",
    "> **Founding author and initial steward:** James Greenwood (Denzil James Greenwood)  ",
    "> **Copyright:** © 2026 Denzil James Greenwood  ",
    "> **Source of truth:** <https://github.com/DenzilGreenwood/aiaes/tree/main/specifications>  ",
    "> **Online specification library:** <https://aiauditevidencestandard.org/>  ",
    "> **Common terminology register:** <https://aiauditevidencestandard.org/terminology.html>  ",
    "> **Licensing:** See <https://github.com/DenzilGreenwood/aiaes/blob/main/LICENSE> (review-draft permissions apply pending final publication clearance; no certification or standards-body endorsement is represented).",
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

# 10. Generate docs/sitemap.xml
$today = '2026-12-31'
$sitemapEntries = @(
    "  <url><loc>https://aiauditevidencestandard.org/</loc><lastmod>$today</lastmod><priority>1.0</priority></url>",
    "  <url><loc>https://aiauditevidencestandard.org/terminology.html</loc><lastmod>$today</lastmod><priority>0.95</priority></url>",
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

Write-Output "Generated 14 spec HTML pages ($totalParsedReqs verified criteria), review-status.html, terminology.html ($termCount terms), TERMINOLOGY.md, sitemap.xml, and draft bundle."
