<#
.SYNOPSIS
    One cheap GitHub query that says, for every wip-tagged MindAttic repo, what its documentation looks like right
    now: the git object id of README.md and of the docs/ tree on its default branch (MAT-T352).

.DESCRIPTION
    A repo's "signature" is "<README.md blob oid>:<docs tree oid>". Any edit under docs/** or to README.md changes
    it; any other commit does not. tools/build-hub.ps1 records the signature of every repo it staged in
    tools/sources.json, so:
      - build-hub.ps1 (incremental mode) restages only the repos whose signature moved, and
      - the wiki sync job (Prose tools/wiki/sync-docs-wiki.ps1) compares these signatures with the
        committed tools/sources.json every few minutes and asks GitHub for a rebuild when they differ.
    Both use this one script, so the roster and the signature are defined in exactly one place.

    Cost: one GraphQL request per 50 repos (three today), no clones. Needs `gh` logged in with a token that can see
    the owner's repos (CI: the MINDATTIC_GH_TOKEN secret; this machine: the owner's gh login).

    Output: one object per wip repo with name, url, description, visibility and signature, sorted by name.
.EXAMPLE
    ./tools/docs-signatures.ps1 | Format-Table name, visibility, signature
#>
[CmdletBinding()]
param([string]$Owner = 'mindattic')

$ErrorActionPreference = 'Stop'
$query = @'
query($owner: String!, $cursor: String) {
  repositoryOwner(login: $owner) {
    repositories(first: 50, after: $cursor, ownerAffiliations: OWNER, orderBy: {field: NAME, direction: ASC}) {
      pageInfo { hasNextPage endCursor }
      nodes {
        name url description visibility isArchived
        repositoryTopics(first: 30) { nodes { topic { name } } }
        readme: object(expression: "HEAD:README.md") { oid }
        docs: object(expression: "HEAD:docs") { oid }
      }
    }
  }
}
'@

# The query goes in through a file: Windows PowerShell 5.1 drops the embedded double quotes from a native
# command's arguments, which would break the "HEAD:..." expressions.
$queryFile = [IO.Path]::GetTempFileName()
[IO.File]::WriteAllText($queryFile, $query)
$cursor = $null
$result = New-Object System.Collections.Generic.List[object]
try {
do {
    $ghArgs = @('api', 'graphql', '-F', "query=@$queryFile", '-F', "owner=$Owner")
    if ($cursor) { $ghArgs += @('-f', "cursor=$cursor") }
    # GitHub's GraphQL endpoint answers an occasional 502 on a heavy page; retry a couple of times.
    for ($try = 1; $try -le 3; $try++) {
        $json = & gh @ghArgs
        if (-not $LASTEXITCODE) { break }
        if ($try -eq 3) { throw "docs-signatures: gh api graphql failed (exit $LASTEXITCODE)" }
        Start-Sleep -Seconds (3 * $try)
    }
    $page = ($json | Out-String | ConvertFrom-Json).data.repositoryOwner.repositories
    foreach ($n in $page.nodes) {
        $topics = @($n.repositoryTopics.nodes | ForEach-Object { $_.topic.name })
        if ($topics -notcontains 'wip') { continue }
        $readme = if ($n.readme) { $n.readme.oid } else { '-' }
        $docs = if ($n.docs) { $n.docs.oid } else { '-' }
        $result.Add([pscustomobject]@{
            name        = $n.name
            url         = $n.url
            description = $n.description
            visibility  = $n.visibility
            signature   = "${readme}:${docs}"
        })
    }
    $cursor = if ($page.pageInfo.hasNextPage) { $page.pageInfo.endCursor } else { $null }
} while ($cursor)
} finally { Remove-Item -LiteralPath $queryFile -ErrorAction SilentlyContinue }

$result | Sort-Object name
