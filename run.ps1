param(
    [int]$Exp = 0
)

$ErrorActionPreference = "Stop"
$Root = $PSScriptRoot
$BinRoot = Join-Path $Root "bin"

$Experiments = @{
    1  = @{ Folder = "Exp1_SumOfNumbers";              Main = "expjava.expone";               Name = "Sum of numbers from 1 to N" }
    2  = @{ Folder = "Exp2_PrimeCheck";                Main = "expjava.exptwo";               Name = "Prime number check" }
    3  = @{ Folder = "Exp3_FibonacciRecursion";        Main = "expjava.exp3";                 Name = "Fibonacci sequence using recursion" }
    4  = @{ Folder = "Exp4_ClassesAndObjects";         Main = "expjava.exp4";                 Name = "Classes and objects (Car)" }
    5  = @{ Folder = "Exp5_Inheritance";               Main = "expjava.expone";               Name = "Inheritance" }
    6  = @{ Folder = "Exp6_InterfaceBanking";          Main = "task.exp6";                    Name = "Banking system using interfaces" }
    7  = @{ Folder = "Exp7_ExceptionHandling";         Main = "task.exp7";                    Name = "Exception handling (divide by zero)" }
    8  = @{ Folder = "Exp8_MultithreadedRace";         Main = "sample.exp8";                  Name = "Multithreaded race" }
    9  = @{ Folder = "Exp9_GenericBinaryTree";         Main = "task.exp9";                    Name = "Generic binary tree with DFS and BFS" }
    10 = @{ Folder = "Exp10_SocketProgramming";        Main = "task.client";                  Name = "Client server connection using sockets" }
    11 = @{ Folder = "Exp11_JDBC";                     Main = "databaseconnection.mainprg11"; Name = "MySQL database connectivity using JDBC" }
    12 = @{ Folder = "Exp12_RMI";                      Main = "Client";                       Name = "Multithreaded server using Java RMI" }
    13 = @{ Folder = "Exp13_TemperatureConverter";     Main = "Task1";                        Name = "Temperature converter GUI (Swing)" }
    14 = @{ Folder = "Exp14_MediaPlayer";              Main = "programs.Task10";              Name = "Music player (JavaFX)" }
    15 = @{ Folder = "Exp15_RealTimeDataVisualization";Main = "Task1";                        Name = "Real-time data visualization (JavaFX)" }
}

if ($Exp -eq 0) {
    Write-Host "=============================================="
    Write-Host "  OOP Lab - Yuvan Sri Darshan SA - 2117250020532"
    Write-Host "=============================================="
    1..15 | ForEach-Object {
        Write-Host (" {0,2}  {1}" -f $_, $Experiments[$_].Name)
    }
    Write-Host "=============================================="
    $Exp = [int](Read-Host "Enter experiment number (1-15)")
}

if (-not $Experiments.ContainsKey($Exp)) {
    Write-Error "Please enter a number from 1 to 15."
    exit 1
}

$Info = $Experiments[$Exp]
$SrcDir = Join-Path $Root "$($Info.Folder)\src"
$OutDir = Join-Path $BinRoot $Info.Folder
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$JavaFiles = Get-ChildItem -Path $SrcDir -Recurse -Filter "*.java" | Select-Object -ExpandProperty FullName
if (-not $JavaFiles) {
    Write-Error "No .java files found in $SrcDir"
    exit 1
}

if ($Exp -in @(14, 15)) {
    if (-not $env:PATH_TO_FX) {
        Write-Warning "Exp $Exp requires JavaFX. Set `$env:PATH_TO_FX to your JavaFX lib folder, or run with Docker: docker compose run --rm lab $Exp"
        exit 1
    }
    javac --module-path $env:PATH_TO_FX --add-modules javafx.controls,javafx.media -d $OutDir $JavaFiles
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    java --module-path $env:PATH_TO_FX --add-modules javafx.controls,javafx.media -cp $OutDir $Info.Main
    exit $LASTEXITCODE
}

if ($Exp -eq 11) {
    $LibDir = Join-Path $Root "lib"
    $Jars = if (Test-Path $LibDir) { Get-ChildItem -Path $LibDir -Filter "*.jar" | Select-Object -ExpandProperty FullName } else { @() }
    if (-not $Jars) {
        Write-Warning "Exp 11 requires MySQL Connector/J jar in .\lib\ (or run with Docker: docker compose run --rm lab 11)."
        exit 1
    }
    $Cp = ($OutDir + ";" + ($Jars -join ";"))
    javac -cp $Cp -d $OutDir $JavaFiles
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    java -cp $Cp $Info.Main
    exit $LASTEXITCODE
}

javac -d $OutDir $JavaFiles
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

if ($Exp -eq 10) {
    Write-Host "----- Starting Socket Server -----"
    $srv = Start-Process -FilePath "java" -ArgumentList "-cp", "`"$OutDir`"", "task.server" -PassThru -NoNewWindow
    Start-Sleep -Seconds 1
    try {
        Write-Host "`n----- Running Socket Client -----"
        java -cp $OutDir task.client
    } finally {
        if ($srv -and -not $srv.HasExited) { Stop-Process -Id $srv.Id -Force }
    }
} elseif ($Exp -eq 12) {
    Write-Host "----- Starting RMI Server -----"
    $srv = Start-Process -FilePath "java" -ArgumentList "-cp", "`"$OutDir`"", "Server" -PassThru -NoNewWindow
    Start-Sleep -Seconds 2
    try {
        Write-Host "`n----- Running RMI Client -----"
        Write-Host "(Example input: 2, then C1 2000 and C2 1000)"
        java -cp $OutDir Client
    } finally {
        if ($srv -and -not $srv.HasExited) { Stop-Process -Id $srv.Id -Force }
    }
} else {
    java -cp $OutDir $Info.Main
}
