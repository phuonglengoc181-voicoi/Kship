*** Settings ***
Resource           ../../Resources/Environment_Data/Env_Product/${env}.robot
Resource           ../../Pages/ban_hang.robot
Resource           ../../Pages/app.robot
*** Variables ***

*** Test Cases ***
Check giá GHN
    [Tags]    KShip_System_Moblie_Case_1       system       mobile
#    Mở app KiotViet
#    Click menu bán hàng
#    Click sản phẩm đầu tiên trong menu bán hàng
    Log    thành công