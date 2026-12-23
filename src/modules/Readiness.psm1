#This modules responsibility is to do initial domain orchestration rediness check based on different criteria.
function Test-OperatingSystem {
    $Win32_OperatingSystem = Get-CimInstance -ClassName Win32_OperatingSystem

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

<#Check the hardware specifications of the machine#>
<#In order the pass the CPU requirements test a machine have to pass the test for each CPU installed on it#>
function Test-CpuRequirements{
    $X64 = 9
    $BITS = 64
    $FREQUENCY = 1400
    $Passed = 0
    $TestResults = @()
    $AggregatedResult = [PSCustomObject]@{
        CheckName = "CPU Requirements"
        Status = ""
        Message = "Overall CPU validation outcome"
        Details = $TestResults
    }
    foreach($CPU in Get-CimInstance -ClassName Win32_Processor){
        $Details = @{
                Architecture = $CPU.Architecture
                MaxClockSpeed = $CPU.MaxClockSpeed
                AddressWidth = $CPU.AddressWidth
                DataWidth = $CPU.DataWidth
            }
        $TestResult = [PSCustomObject]@{
            CheckName = "CPU requirements check"
            Status = ""
            Message = ""
            Details = $Details
        }
        if( $CPU.Architecture -eq $X64 -and $CPU.MaxClockSpeed -ge $FREQUENCY -and $CPU.AddressWidth -eq $BITS -and $CPU.DataWidth -eq $BITS ){
            $TestResult.Status = "PASS"
            $TestResult.Message = "Minimum CPU requirements covered"
            $TestResults += $TestResult
        }
        else{
            $TestResult.Status = "FAIL"
            $TestResult.Message = "Minimum CPU requirements NOT covered. Follow the official Microsoft documentation for more information"
            $TestResults += $TestResult
        }
    }
   
   foreach($Result in $TestResults){
        If( $Result.Status -eq "PASS" ){
            $Passed++
        }else{
            continue
        }
   }

   if( $Passed -eq $TestResults.Count ){
        $AggregatedResult.Status = "PASS"
   }
   else{
    $AggregatedResult = "FAIL"
   }
   return $AggregatedResult
}