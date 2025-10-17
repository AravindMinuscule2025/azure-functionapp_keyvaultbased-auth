param($Timer)`
Write-Host "🕒 Function started at: $(Get-Date)"
try {
        $siteUrl ="https://minusculerootoutlook.sharepoint.com/sites/Europe"
        $clientId = ""
        $tenantId = ""

         $KeyVaultName = "sharepoint-dev"
         $certificateName="GraphMailSenderApp"

        $secret = Get-AzKeyVaultSecret -VaultName $KeyVaultName -Name $certificateName -AsPlainText

        Connect-PnPOnline -Url $siteUrl -ClientId $clientId -Tenant $tenantId -CertificateBase64Encoded $secret -CertificatePassword $null

          $web = Get-PnPWeb
          Write-Host "🌐 Site Title:" $web.Title

}
catch {
    Write-Host " error: $($_.Exception.Message)"

}

param($Timer)`
Write-Host "🕒 Function started at: $(Get-Date)"
try {
        $siteUrl ="https://minusculerootoutlook.sharepoint.com/sites/Europe"
        $clientId = ""
        $tenantId = ""

         $pfxPassword = ConvertTo-SecureString -String "Graph@123" -AsPlainText -Force
         
         $secretBase64 = Get-AzKeyVaultSecret -VaultName "sharepoint-dev" -Name "GraphMailSenderAppNew" -AsPlainText #You are downloading your certificate file (PFX) from Key Vault,


        Connect-PnPOnline -Url $siteUrl -ClientId $clientId -Tenant $tenantId  -CertificateBase64Encoded $secretBase64 -CertificatePassword $pfxPassword -WarningAction Ignore
   

        $web = Get-PnPWeb
        Write-Host "✅ Connected to SharePoint site: $($web.Title)"
}
catch {
    Write-Host " error: $($_.Exception.Message)"
}
param($Timer)`
Write-Host "🕒 Function started at: $(Get-Date)"
try {
        $siteUrl ="https://minusculerootoutlook.sharepoint.com/sites/Europe"
        $clientId = ""
        $tenantId = ""

         $Thump=""
         Connect-PnPOnline -Url $SiteUrl -ClientId $ClientId -Tenant $TenantId -Thumbprint $Thump

          $web = Get-PnPWeb
          Write-Host "🌐 Site Title:" $web.Title


}
catch {
    Write-Host " error: $($_.Exception.Message)"

}