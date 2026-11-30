param(
    [ValidateSet('1', '2', '3', '4', 'all')]
    [string]$Part = 'all',
    [string]$JdkHome = $env:JAVA_HOME,
    [string]$JavaCCJar,
    [string]$DiffExe = 'C:\Program Files\Git\usr\bin\diff.exe'
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path $PSScriptRoot -Parent
if (-not $JdkHome) {
    $portable = Get-ChildItem (Join-Path $repoRoot '.tools\jdk8') -Directory -ErrorAction SilentlyContinue |
        Select-Object -First 1
    if ($portable) { $JdkHome = $portable.FullName }
}
if (-not $JavaCCJar) { $JavaCCJar = Join-Path $repoRoot '.tools\javacc-7.0.9.jar' }
if (-not $JdkHome) { throw 'Set JAVA_HOME or pass -JdkHome with a JDK installation.' }
$java = Join-Path $JdkHome 'bin\java.exe'
$javac = Join-Path $JdkHome 'bin\javac.exe'
foreach ($required in @($java, $javac, $JavaCCJar, $DiffExe)) {
    if (-not (Test-Path -LiteralPath $required -PathType Leaf)) {
        throw "Required tool not found: $required"
    }
}

$partNumbers = if ($Part -eq 'all') { @('1', '2', '3', '4') } else { @($Part) }
foreach ($number in $partNumbers) {
    $project = Join-Path $repoRoot "parts\part$number"
    if (-not (Test-Path -LiteralPath $project -PathType Container)) {
        throw "Project folder not found: $project"
    }
    Push-Location -LiteralPath $project
    try {
        Write-Host "Building Part $number"
        if (Test-Path -LiteralPath 'VNM.jjt') {
            New-Item -ItemType Directory -Force 'AST' | Out-Null
            Copy-Item -LiteralPath 'SimpleNode.java' -Destination 'AST\SimpleNode.java' -Force
            & $java -cp $JavaCCJar jjtree VNM.jjt
            if ($LASTEXITCODE -ne 0) { throw 'JJTree failed.' }
            & $java -cp $JavaCCJar javacc AST/VNM.jj
            if ($LASTEXITCODE -ne 0) { throw 'JavaCC failed.' }
            $astSources = @(Get-ChildItem 'AST\*.java' | ForEach-Object FullName)
            & $javac -classpath '.;AST' @astSources
            if ($LASTEXITCODE -ne 0) { throw 'AST compilation failed.' }
        } else {
            & $java -cp $JavaCCJar javacc VNM.jj
            if ($LASTEXITCODE -ne 0) { throw 'JavaCC failed.' }
        }
        $sources = @(Get-ChildItem '*.java' | ForEach-Object FullName)
        & $javac -classpath '.;AST' @sources
        if ($LASTEXITCODE -ne 0) { throw 'Java compilation failed.' }

        $testDirectory = Get-ChildItem -Directory | Where-Object Name -IEQ 'tests' | Select-Object -First 1
        if (-not $testDirectory) { throw 'Supplied test directory is missing.' }
        $testNames = @(Get-Content -LiteralPath 'runtests' | ForEach-Object {
            if ($_ -match '^\s*\./t\s+([A-Za-z0-9_]+)\s*$') { $Matches[1] }
        })
        if ($testNames.Count -eq 0) { throw 'No supplied test groups found in runtests.' }
        foreach ($name in $testNames) {
            Write-Host "----- Test $name"
            $inputFile = Join-Path $testDirectory.FullName "$name.in"
            $expected = Join-Path $testDirectory.FullName "$name.expected"
            $outputFile = Join-Path $testDirectory.FullName "$name.out"
            $errorFile = Join-Path $testDirectory.FullName "$name.err"
            $run = Start-Process -FilePath $java -ArgumentList @('-classpath', '.;AST', 'TestVNM', "`"$inputFile`"") `
                -WorkingDirectory $project -WindowStyle Hidden -Wait -PassThru `
                -RedirectStandardOutput $outputFile -RedirectStandardError $errorFile
            if ($run.ExitCode -ne 0 -or (Get-Item -LiteralPath $errorFile).Length -ne 0) {
                Get-Content -LiteralPath $errorFile
                throw "Test process failed: $name"
            }
            & $DiffExe -b $expected $outputFile
            if ($LASTEXITCODE -ne 0) { throw "Output differs: $name" }
        }
    } finally {
        Pop-Location
    }
}
