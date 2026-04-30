param(
    [Parameter(Mandatory=$false)]
    [ValidateSet("x86_64", "arm64", "i386")]
    [string]$Arch = "x86_64"
)

$ErrorActionPreference = 'Stop'

[string]$Version

if (-not $Version) {
    Write-Host "Fetching the latest version..."
    try {
        $response = Invoke-WebRequest -Uri "https://api.github.com/repos/TobiTakuma/goCLIToolTest/releases/latest" -UseBasicParsing
        $json = $response.Content | ConvertFrom-Json
        $Version = $json.tag_name
        if (-not $Version) {
            Write-Error "Failed to fetch the latest version"
            exit 1
        }
    } catch {
        Write-Error "Failed to fetch the latest version"
        exit 1
    }
}

$url = "https://github.com/TobiTakuma/goCLIToolTest/releases/download/$Version/goCLIToolTest_Windows_$Arch.zip"
$output = "$env:temp\goCLIToolTest.zip"
$installDir = "$env:LocalAppData\goCLIToolTest"

Write-Host "Downloading goCLIToolTest version $Version for architecture: $Arch"
Write-Host "Download URL: $url"
Invoke-WebRequest -Uri $url -OutFile $output

Write-Host "Extracting goCLIToolTest"
Expand-Archive -Path $output -DestinationPath $installDir -Force

Write-Host "Adding goCLIToolTest to PATH"
$oldPath = [Environment]::GetEnvironmentVariable('Path', [System.EnvironmentVariableTarget]::User)
$newPath = "$oldPath;$installDir"
[Environment]::SetEnvironmentVariable('Path', $newPath, [System.EnvironmentVariableTarget]::User)

Write-Host "Installation complete. Please restart your terminal."
