function Write-Info($msg) { Write-Host $msg -ForegroundColor Green }
function Write-Warn($msg) { Write-Warning $msg }
function Write-Note($msg) { Write-Host $msg -ForegroundColor Yellow }

Write-Info "Starting MathType reset for current user."

# 删除 HKCU:\Software\Install Options 内的值和子项，但保留该项
$installOptionsPath = 'HKCU:\Software\Install Options'
if (Test-Path $installOptionsPath) {
    try {
        # 删除所有子项（但不删除父项本身）
        Get-ChildItem -Path $installOptionsPath -ErrorAction SilentlyContinue | ForEach-Object {
            Remove-Item -Path $_.PsPath -Recurse -Force -ErrorAction SilentlyContinue
        }
        # 安全获取并删除该项下的所有值（属性），避免空对象导致 Get-Member 报错
        $itemProps = Get-ItemProperty -Path $installOptionsPath -ErrorAction SilentlyContinue
        if ($null -ne $itemProps) {
            $propNames = $itemProps.PSObject.Properties |
                Where-Object { $_.MemberType -eq 'NoteProperty' } |
                Select-Object -ExpandProperty Name
            foreach ($prop in $propNames) {
                Remove-ItemProperty -Path $installOptionsPath -Name $prop -Force -ErrorAction SilentlyContinue
            }
        }
        Write-Info "Install Options cleaned: values and subkeys removed, key preserved ($installOptionsPath)."
    } catch {
        Write-Warn "Install Options cleanup failed ($installOptionsPath): $($_.Exception.Message)"
    }
} else {
    Write-Note "Install Options key not found ($installOptionsPath). Skipped."
}

# 删除 HKCU:\Software\JavaSoft\Prefs\com\wiris\editor\license 整个子项
$licensePath = 'HKCU:\Software\JavaSoft\Prefs\com\wiris\editor\license'
if (Test-Path $licensePath) {
    try {
        Remove-Item -Path $licensePath -Recurse -Force -ErrorAction Stop
        Write-Info "License removed ($licensePath)."
    } catch {
        Write-Warn "License removal failed ($licensePath): $($_.Exception.Message)"
    }
} else {
    Write-Note "License not found ($licensePath). Skipped."
}

Write-Info "Reset completed. If MathType still shows a license, restart the application."