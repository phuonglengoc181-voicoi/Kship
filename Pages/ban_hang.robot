*** Settings ***
Resource                ../Api/Mobile/import.robot
*** Variables ***
${menu_ban_hang}        //android.widget.TextView[@text='Bán hàng']
${san_pham_dau_tien}    //android.view.View[@content-desc="Đặt hàng"]/preceding-sibling::android.view.View[last()]/android.view.View/android.view.View[1]

*** Keywords ***
Click menu bán hàng
    Wait Element Mobile And Click   ${menu_ban_hang}

Click sản phẩm đầu tiên trong menu bán hàng
    wait element mobile and click    ${san_pham_dau_tien}