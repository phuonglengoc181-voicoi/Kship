*** Settings ***
Resource                ../Api/Mobile/import.robot

*** Variables ***

*** Keywords ***
Mở app KiotViet
#    [Arguments]         ${platformVersion}=12       ${deviceName}=SM-A035F
    open application    http://127.0.0.1:4723/wd/hub    platformName=Android    #platformVersion=${platformVersion}    deviceName=${deviceName}
    ...    appPackage=net.citigo.kiotviet.manager      appActivity=net.citigo.kiotviet.manager.MainActivity       noReset=true
#    run keyword and ignore error            Wait Element Mobile And Click           ${btn_cho_phep}
#    run keyword and ignore error            Wait Element Mobile And Click           ${btn_cho_phep}
#    Scroll Down If Element Mobile Not Found            ${button_ban_dang_nghi_gi}
    appiumlibrary.capture page screenshot