# Start the local application with its Java and database prerequisites.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

# Bundled JDK sits next to the project: <JOB>\jdks\jdk-21.0.2
$bundled = Join-Path (Split-Path $PSScriptRoot -Parent) 'jdks\jdk-21.0.2'

if (-not $env:JAVA_HOME -or -not (Test-Path "$env:JAVA_HOME/bin/java.exe")) {
    if (Test-Path "$bundled/bin/java.exe") {
        $env:JAVA_HOME = $bundled
    } else {
        $jdk = Get-ChildItem "$env:USERPROFILE/.gradle/jdks" -Directory -ErrorAction SilentlyContinue |
            Where-Object { Test-Path "$($_.FullName)/bin/java.exe" } | Select-Object -First 1
        if (-not $jdk) { throw 'Please install JDK 21 (Eclipse Temurin) and configure JAVA_HOME.' }
        $env:JAVA_HOME = $jdk.FullName
    }
}
$env:Path = "$env:JAVA_HOME/bin;$env:Path"
$env:SERVER_ADDRESS = '127.0.0.1'
if ($env:JAVA_TOOL_OPTIONS -notmatch 'jdk.net.unixdomain.tmpdir') {
    $env:JAVA_TOOL_OPTIONS = "$env:JAVA_TOOL_OPTIONS -Djdk.net.unixdomain.tmpdir=$env:SystemRoot\Temp".Trim()
}
if (-not (Test-Path 'db/getjobs.db')) {
    if (Test-Path 'db/getjobs.db.template') {
        Copy-Item 'db/getjobs.db.template' 'db/getjobs.db'
    } else {
        throw 'Missing db/getjobs.db and db/getjobs.db.template; see README.'
    }
}
& ./gradlew.bat bootRun @args
exit $LASTEXITCODE
