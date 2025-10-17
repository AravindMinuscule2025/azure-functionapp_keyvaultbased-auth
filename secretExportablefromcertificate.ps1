Import-Module PnP.PowerShell 

$pfx = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2(
    "C:\Certs\GraphMailSenderApp.pfx",
    "Graph@123",
    [System.Security.Cryptography.X509Certificates.X509KeyStorageFlags]::Exportable
)

$pfxBase64 = [Convert]::ToBase64String(
    $pfx.Export([System.Security.Cryptography.X509Certificates.X509ContentType]::Pfx,"Graph@123")
)
write-Output $pfxBase64

