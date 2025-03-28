*** Settings ***
Resource                ../Api/Mobile/import.robot
*** Variables ***
${button_hoan_thanh}                          //android.widget.Button[@content-desc="Hoàn thành"]
${chon_dich_vu_van_chuyen}                    //android.widget.ImageView[@content-desc="Chọn dịch vụ vận chuyển"]
${title_thanh_toan}                           //android.view.View[@content-desc="Thanh toán"]

*** Keywords ***
Kiểm tra đang ở màn hình Thanh toán
    appiumlibrary.page should contain element       ${title_thanh_toan}

Scroll down màn hình và ấn Chọn dịch vụ vận chuyển
    Scroll Down If Element Mobile Not Found    ${chon_dich_vu_van_chuyen}
    wait element mobile and click              ${chon_dich_vu_van_chuyen}