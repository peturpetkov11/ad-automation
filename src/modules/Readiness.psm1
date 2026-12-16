#This modules responsibility is to do initial domain orchestration rediness check based on different criteria.
function Test-OperatingSystem {
    $Win32_OperatingSystem = Get-CimInstance Win32_OperatingSystem
    $ProductType = $Win32_OperatingSystem.ProductType
    $OsVersion = $Win32_OperatingSystem.Version
    $Caption = $Win32_OperatingSystem.Caption
    if ( $ProductType -eq 3 )
    {
        $OperatingSystem = [PSCustomObject]@{
            SystemType = "Server" 
            Version = $OsVersion 
            Caption = $Caption
        }
    }
    return $OperatingSystem
}