Import-Csv -Path ".\chrome_passwords.csv" | Select-Object `
    @{Name="folder"; Expression={""}},
    @{Name="favorite"; Expression={"0"}},
    @{Name="type"; Expression={"login"}},
    @{Name="name"; Expression={$_.name}},
    @{Name="notes"; Expression={$_.note}},
    @{Name="fields"; Expression={""}},
    @{Name="reprompt"; Expression={"0"}},
    @{Name="login_uri"; Expression={$_.url}},
    @{Name="login_username"; Expression={$_.username}},
    @{Name="login_password"; Expression={$_.password}},
    @{Name="login_totp"; Expression={""}} | 
Export-Csv -Path ".\PearPass_Ready.csv" -NoTypeInformation -Encoding UTF8
