*** Settings ***
Resource                ../Api/Mobile/import.robot
*** Variables ***

${title_dich_vu_van_chuyen}                         //android.view.View[@content-desc="Dịch vụ vận chuyển"]

*** Keywords ***
Kiểm tra đang ở màn hình Dịch vụ vận chuyển
    appiumlibrary.wait until page contains element       ${title_dich_vu_van_chuyen}
