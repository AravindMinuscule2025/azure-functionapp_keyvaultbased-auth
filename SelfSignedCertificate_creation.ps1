
Import-Module PnP.PowerShell

$certName = "GraphMailSenderApp"
$certPath = "C:\Certs"
$certPassword = ConvertTo-SecureString -String "Graph@123" -AsPlainText -Force

# Create folder
New-Item -ItemType Directory -Force -Path $certPath | Out-Null

# Create self-signed cert in the CurrentUser store
$cert = New-SelfSignedCertificate `
    -Subject "CN=$certName" `
    -CertStoreLocation "Cert:\CurrentUser\My" `
    -KeyExportPolicy Exportable `
    -KeySpec Signature `
    -KeyLength 2048 `
    -NotAfter (Get-Date).AddYears(3)

# Export public (.cer)
Export-Certificate -Cert $cert -FilePath "$certPath\$certName.cer" | Out-Null

# Export private (.pfx)
Export-PfxCertificate -Cert $cert -FilePath "$certPath\$certName.pfx" -Password $certPassword | Out-Null

Write-Host "✅ Certificate created successfully at: $certPath"
