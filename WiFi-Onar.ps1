$ErrorActionPreference = 'Stop'

$principal = New-Object Security.Principal.WindowsPrincipal(
    [Security.Principal.WindowsIdentity]::GetCurrent()
)
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    $arguments = "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
    Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList $arguments
    exit
}

try {
    $adapters = @(Get-NetAdapter -Physical | Where-Object { $_.NdisPhysicalMedium -eq 9 })
    if ($adapters.Count -eq 0) {
        throw 'Wi-Fi bagdastiricisi bulunamadi.'
    }
    if ($adapters.Count -gt 1) {
        $names = ($adapters | ForEach-Object { $_.Name }) -join ', '
        throw "Birden fazla Wi-Fi bagdastiricisi bulundu ($names); islem yapilmadi."
    }

    $adapter = $adapters[0]
    if ($adapter.Status -eq 'Disabled') {
        Enable-NetAdapter -Name $adapter.Name -Confirm:$false
        Write-Host "'$($adapter.Name)' Wi-Fi bagdastiricisi baslatildi."
    }
    else {
        Restart-NetAdapter -Name $adapter.Name -Confirm:$false
        Write-Host "'$($adapter.Name)' Wi-Fi bagdastiricisi yeniden baslatildi."
    }

    Start-Sleep -Seconds 4
    $currentAdapter = Get-NetAdapter -Name $adapter.Name
    Write-Host "Bagdastirici durumu: $($currentAdapter.Status)"
    Write-Host 'Kayitli kablosuz aginiza Windows otomatik olarak yeniden baglanmayi deneyecek.'
}
catch {
    Write-Host "Wi-Fi onarilamadi: $($_.Exception.Message)" -ForegroundColor Red
}

Read-Host 'Bu pencereyi kapatmak icin Enter tusuna basin'
