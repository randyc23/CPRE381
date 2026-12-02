param(
    [Parameter(Mandatory = $true)][string]$Jar,
    [Parameter(Mandatory = $true)][string]$Work,
    [Parameter(Mandatory = $true)][string[]]$Programs
)

New-Item -ItemType Directory -Force -Path $Work | Out-Null
foreach ($pattern in $Programs) {
    foreach ($f in Get-ChildItem $pattern) {
        $dir = Join-Path $Work $f.BaseName
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        Copy-Item $f.FullName (Join-Path $dir "prog.s") -Force
        Push-Location $dir
        Remove-Item imem.hex, dmem.hex, rars.txt, rars_err.txt -ErrorAction SilentlyContinue
        & java -jar $Jar a dump .text HexText imem.hex prog.s *> $null
        New-Item dmem.hex -ItemType File -Force | Out-Null
        & java -jar $Jar a dump .data HexText dmem.hex prog.s *> $null
        $p = Start-Process java -ArgumentList "-jar `"$Jar`" nc prog.s" -NoNewWindow -PassThru `
            -RedirectStandardOutput rars.txt -RedirectStandardError rars_err.txt
        if (-not $p.WaitForExit(30000)) { $p.Kill(); Write-Output "$($f.BaseName): RARS timeout" }
        Pop-Location
    }
}
