$script:sourcePackage = Split-Path -Parent $PSScriptRoot

function Invoke-WithTemporaryPackage {
    param([scriptblock]$Action)

    $temporaryRoot = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString('N'))
    $packageCopy = Join-Path $temporaryRoot 'agent-package'
    try {
        New-Item -ItemType Directory -Path $temporaryRoot -Force | Out-Null
        Copy-Item -LiteralPath $script:sourcePackage -Destination $packageCopy -Recurse
        & $Action $packageCopy $temporaryRoot
    }
    finally {
        if (Test-Path -LiteralPath $temporaryRoot) {
            Remove-Item -LiteralPath $temporaryRoot -Recurse -Force
        }
    }
}

Describe 'install-user-skills.ps1' {
    It 'previews installation without creating the destination' {
        Invoke-WithTemporaryPackage {
            param($package, $root)
            $destination = Join-Path $root 'isolated\skills'
            & (Join-Path $package 'install-user-skills.ps1') -Destination $destination -WhatIf
            Test-Path -LiteralPath $destination | Should Be $false
        }
    }

    It 'overwrites packaged files without removing unrelated skills or stale resources' {
        Invoke-WithTemporaryPackage {
            param($package, $root)
            $destination = Join-Path $root 'isolated\skills'
            $installer = Join-Path $package 'install-user-skills.ps1'
            & $installer -Destination $destination

            $relativeResource = 'warchive-agent-knowledge\resources\roleplay-character-packet-template.md'
            $installedResource = Join-Path $destination $relativeResource
            Set-Content -LiteralPath $installedResource -Value 'modified installed copy'
            $staleResource = Join-Path (Split-Path -Parent $installedResource) 'retired.md'
            Set-Content -LiteralPath $staleResource -Value 'retired'
            $unrelatedSkill = Join-Path $destination 'local-only'
            New-Item -ItemType Directory -Path $unrelatedSkill | Out-Null
            $unrelatedDefinition = Join-Path $unrelatedSkill 'SKILL.md'
            Set-Content -LiteralPath $unrelatedDefinition -Value 'local'

            & $installer -Destination $destination

            $sourceResource = Join-Path (Join-Path $package '.apm\skills') $relativeResource
            (Get-FileHash -LiteralPath $installedResource).Hash | Should Be (Get-FileHash -LiteralPath $sourceResource).Hash
            Get-Content -LiteralPath $staleResource | Should Be 'retired'
            Get-Content -LiteralPath $unrelatedDefinition | Should Be 'local'
        }
    }

    It 'rejects a malformed source skill before creating the destination' {
        Invoke-WithTemporaryPackage {
            param($package, $root)
            $destination = Join-Path $root 'isolated\skills'
            New-Item -ItemType Directory -Path (Join-Path $package '.apm\skills\zzz-invalid') | Out-Null
            $message = ''
            try {
                & (Join-Path $package 'install-user-skills.ps1') -Destination $destination
            }
            catch {
                $message = $_.Exception.Message
            }

            $message | Should Match '^Skill definition not found:'
            Test-Path -LiteralPath $destination | Should Be $false
        }
    }

    It 'rejects a file at a skill destination before installing other skills' {
        Invoke-WithTemporaryPackage {
            param($package, $root)
            $destination = Join-Path $root 'isolated\skills'
            New-Item -ItemType Directory -Path $destination -Force | Out-Null
            $collision = Join-Path $destination 'warchive-agent-knowledge'
            Set-Content -LiteralPath $collision -Value 'local file'
            $message = ''
            try {
                & (Join-Path $package 'install-user-skills.ps1') -Destination $destination
            }
            catch {
                $message = $_.Exception.Message
            }

            $message | Should Match '^Skill destination exists and is not a directory:'
            (Get-ChildItem -LiteralPath $destination -Force | Measure-Object).Count | Should Be 1
            Get-Content -LiteralPath $collision | Should Be 'local file'
        }
    }
}

function Test-PackageCheckerFailure {
    param([scriptblock]$Action)

    try {
        Invoke-WithTemporaryPackage -Action $Action
        return $false
    }
    catch {
        return $true
    }
}

Describe 'check-package.ps1 customization validation' {
    It 'fails when a required Markdown link is missing' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value "`nSee [required reference](../skills/warchive-agent-knowledge/resources/missing.md)."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'validates link destinations when labels contain inline code' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value "`nSee [``reference``](../../../docs/missing.md)."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'validates missing links between escaped literal backticks' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value @'
See \`[reference](../../../docs/missing-escaped-ticks.md)\`
'@
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'ignores links inside inline and fenced code' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value @'
Inline example: `[reference](../../../docs/missing-inline.md)`

```
[reference](../../../docs/missing-fenced.md)
```
'@
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $false
    }

    It 'allows a missing link explicitly marked optional' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value "`nSee [optional reference](../../../docs/not-installed.md); use the fallback if that reference is unavailable."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $false
    }

    It 'fails when a handoff names an unknown agent' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $agent = Join-Path $package '.apm/agents/artistic-director.agent.md'
            $content = [IO.File]::ReadAllText($agent).Replace('agent: Roleplay-Character', 'agent: Missing-Agent')
            [IO.File]::WriteAllText($agent, $content)
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'rejects a repo-valid link that is absent from the installed layout' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $workspaceDoc = Join-Path $root 'docs/knowledge/installed-only.md'
            New-Item -ItemType Directory -Path (Split-Path -Parent $workspaceDoc) -Force | Out-Null
            Set-Content -LiteralPath $workspaceDoc -Value '# Workspace-only reference'
            $agent = Join-Path $package '.apm/agents/canvas-operator.agent.md'
            Add-Content -LiteralPath $agent -Value "`nSee [workspace reference](../../../docs/knowledge/installed-only.md)."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'fails when a bundled resource has a broken backlink to an agent' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $resource = Join-Path $package '.apm/skills/warchive-agent-knowledge/resources/roleplay-character-packet-template.md'
            $content = [IO.File]::ReadAllText($resource).Replace('../../../agents/character-generator.agent.md', '../../../agents/missing-agent.agent.md')
            [IO.File]::WriteAllText($resource, $content)
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'checks angle-bracket local destinations with titles in skill resources' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $resource = Join-Path $package '.apm/skills/warchive-agent-knowledge/resources/roleplay-character-packet-template.md'
            Add-Content -LiteralPath $resource -Value "`nSee [required reference](<../../../agents/missing-agent.agent.md> \"required title\")."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'does not let optional wording hide a missing packaged dependency' {
        $failed = Test-PackageCheckerFailure {
            param($package, $root)
            $resource = Join-Path $package '.apm/skills/warchive-agent-knowledge/resources/roleplay-character-packet-template.md'
            Add-Content -LiteralPath $resource -Value "`nSee [optional packaged agent](../../../agents/missing-agent.agent.md) when available."
            & (Join-Path $package 'check-package.ps1')
        }
        $failed | Should Be $true
    }

    It 'installs agents and skills together with required references resolving inside the isolated layout' {
        Invoke-WithTemporaryPackage {
            param($package, $root)
            $installRoot = Join-Path $root 'isolated/copilot'
            $agentsDestination = Join-Path $installRoot 'agents'
            $skillsDestination = Join-Path $installRoot 'skills'
            & (Join-Path $package 'install-user-agents.ps1') -Destination $agentsDestination
            & (Join-Path $package 'install-user-skills.ps1') -Destination $skillsDestination

            $skillRoot = Join-Path $skillsDestination 'warchive-agent-knowledge'
            $skillFile = Join-Path $skillRoot 'SKILL.md'
            $crossServiceSkill = Join-Path $skillsDestination 'cross-service-data-operations/SKILL.md'
            $packetResource = Join-Path $skillRoot 'resources/roleplay-character-packet-template.md'
            $securityResource = Join-Path $skillRoot 'resources/codebase-security-and-malware-review.md'
            $ollamaResource = Join-Path $skillRoot 'resources/ollama-troubleshooting-windows.md'
            foreach ($path in @($skillFile, $crossServiceSkill, $packetResource, $securityResource, $ollamaResource)) {
                Test-Path -LiteralPath $path -PathType Leaf | Should Be $true
            }

            $characterAgent = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $packetResource) '../../../agents/character-generator.agent.md'))
            $directorAgent = [IO.Path]::GetFullPath((Join-Path (Split-Path -Parent $packetResource) '../../../agents/artistic-director.agent.md'))
            Test-Path -LiteralPath $characterAgent -PathType Leaf | Should Be $true
            Test-Path -LiteralPath $directorAgent -PathType Leaf | Should Be $true
            [IO.File]::ReadAllText($packetResource) | Should Match 'portable field and handoff reference'
            [IO.File]::ReadAllText($characterAgent) | Should Match '# Character-Generator'
            [IO.File]::ReadAllText($directorAgent) | Should Match '# Artistic-Director'
            [IO.File]::ReadAllText($securityResource) | Should Match 'Codebase Security and Malware Review'
            [IO.File]::ReadAllText($ollamaResource) | Should Match 'Ollama Troubleshooting Reference For Windows Local Setups'

            $crossServiceContent = [IO.File]::ReadAllText($crossServiceSkill)
            $crossServiceContent | Should Match 'transaction boundaries'
            $crossServiceContent | Should Match 'service-scoped'
            $sensitivePatterns = @(
                '(?i)(?:password|token|secret|api[_-]?key)\s*[:=]\s*\S+',
                '(?<![\w.])/(?:home|root|opt|var|etc|srv)/[^\s`)]+',
                '(?<![\d.])(?:10\.(?:\d{1,3}\.){2}\d{1,3}|172\.(?:1[6-9]|2\d|3[01])\.\d{1,3}\.\d{1,3}|192\.168\.\d{1,3}\.\d{1,3})(?![\d.])'
            )
            foreach ($pattern in $sensitivePatterns) {
                [regex]::IsMatch($crossServiceContent, $pattern) | Should Be $false
            }
        }
    }
}