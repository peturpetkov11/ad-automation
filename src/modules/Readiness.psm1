#This modules responsibility is to do initial domain orchestration rediness check based on different criteria.
function Test-OperatingSystem {
    $Win32_OperatingSystem = Get-CimInstance Win32_OperatingSystem
    $Details = @{
        Caption = $Win32_OperatingSystem.Caption
        Version = $Win32_OperatingSystem.Version
        BuildNumber = $Win32_OperatingSystem.BuildNumber
        ProductType = $Win32_OperatingSystem.ProductType
    }
    $TestResult = [PSCustomObject]@{
        CheckName = "Operating System"
        Status = ""
        Message = ""
        Details = $Details
    }
    if ( $Details.ProductType -eq 3 )
    {
        $TestResult.Status = "PASS"
        $TestResult.Message = "Windows Server Detected"
    }
    elseif ( $Details.ProductType -eq 2 )
    {
        $TestResult.Status = "PASS"
        $TestResult.Message = "Windows Server domain controller detected"
    }
    else
    {
        $TestResult.Status = "FAIL"
        $TestResult.Message = "Windows server NOT Detected"
    }
    return $TestResult
}

function Test-PowerShellVersion {
    $DefaultVersion = [version]"5.1"
    $Details = @{
        Version = $PSVersionTable.PSVersion
        Edition = $PSVersionTable.PSEdition
    }

    $TestResult = [PSCustomObject]@{
        CheckName = "PowerShell Version"
        Status = ""
        Message = ""
        Details = $Details
    }
    
    if ( $PSVersionTable.PSVersion -eq $DefaultVersion -and $PSVersionTable.Edition -eq "Desktop"){
        $TestResult.Status = "PASS"
        $TestResult.Message = "Fully compatible PowerShell version detected."
    }
    elseif ( $PSVersionTable.PSVersion -gt $DefaultVersion -and $PSVersionTable.PSEdition -eq "Core") {
        $TestResult.Status = "WARNING"
        $TestResult.Message = "Newer PowerShell version detected. Compatibility not fully validated"
    }
    else{
        $TestResult.Status = "FAIL"
        $TestResult.Message = "Incompatible PowerShell version detected. Consider upgrade."
    }
    return $TestResult
}