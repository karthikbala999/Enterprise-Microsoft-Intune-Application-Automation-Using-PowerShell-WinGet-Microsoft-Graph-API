#############################################################
# Script Name : Authentication.ps1
# Purpose     : Generate Microsoft Graph Access Token
# Author      : Karthik B
#############################################################
 
#===============================
# Azure App Registration Details
#===============================
 
$TenantId     = "YOUR_TENANT_ID"
$ClientId     = "YOUR_CLIENT_ID"
$ClientSecret = "YOUR_CLIENT_SECRET"
 
#=====================================
# Microsoft Authentication URL
#=====================================
 
$TokenURL = "https://login.microsoftonline.com/$TenantId/oauth2/v2.0/token"
 
#=====================================
# Request Body
#=====================================
 
$Body = @{
    client_id     = $ClientId
    client_secret = $ClientSecret
    scope         = "https://graph.microsoft.com/.default"
    grant_type    = "client_credentials"
}
 
try {
 
    Write-Host ""
    Write-Host "Connecting to Microsoft Graph..." -ForegroundColor Cyan
 
    # Generate Access Token
    $TokenResponse = Invoke-RestMethod `
                        -Uri $TokenURL `
                        -Method POST `
                        -Body $Body `
                        -ContentType "application/x-www-form-urlencoded"
 
    # Store Access Token
    $AccessToken = $TokenResponse.access_token
 
    Write-Host ""
    Write-Host "Authentication Successful" -ForegroundColor Green
 
    Write-Host ""
    Write-Host "Token Expires In :" $TokenResponse.expires_in "Seconds"
 
}
catch {
 
    Write-Host ""
    Write-Host "Authentication Failed" -ForegroundColor Red
 
    Write-Host $_.Exception.Message
 
    exit
 
}
 
#=====================================
# Create Graph Header
#=====================================
 
$Headers = @{
    Authorization = "Bearer $AccessToken"
    "Content-Type" = "application/json"
}
 
#=====================================
# Test Graph API
#=====================================
 
$GraphURL = "https://graph.microsoft.com/v1.0/organization"
 
try{
 
    $Result = Invoke-RestMethod `
                -Uri $GraphURL `
                -Headers $Headers `
                -Method GET
 
    Write-Host ""
    Write-Host "Connected to Microsoft Graph Successfully." -ForegroundColor Green
 
    Write-Host ""
 
    $Result.value | Select-Object displayName,id
 
}
catch{
 
    Write-Host ""
    Write-Host "Unable to access Microsoft Graph."
 
}

#token valid for 1 hour

#installing dotnet 8 for command line interface

winget install --id Microsoft.DotNet.SDK.7 --source winget

## installing winget windows app package

dotnet tool install --global Svrooij.Winget-Intune.Cli

## getting the package inside an folder using wintunner 

wintunner package google.chrome --package-folder C:\winget

## after getting access token in the above till 100 lines do the below steps



wintuner publish Google.Chrome --access-token $AccessToken  --package-folder C:\Winget