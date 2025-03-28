*** Settings ***
Resource                ../Api/Mobile/import.robot
*** Variables ***
${menu_ban_hang}                            //android.widget.TextView[@text='Bán hàng']
${san_pham_dau_tien}                        //android.view.View[@content-desc="Đặt hàng"]/preceding-sibling::android.view.View[last()]/android.view.View/android.view.View[1]
${popup_co_don_hang_chua_hoan_tat}          //android.view.View[@content-desc="Có đơn hàng bạn đang xử lý chưa được hoàn tất. Bạn có muốn tiếp tục xử lý đơn hàng này?"]
${button_khong}                             //android.widget.Button[@content-desc="Không"]
${button_xong}                              //android.widget.Button[contains(@content-desc,"Xong")]
${button_thanh_toan}                        //android.widget.Button[@content-desc="Thanh toán"]
${button_khach_le}                          //android.view.View[@content-desc="Khách lẻ"]
*** Keywords ***
Click menu bán hàng
    Wait Element Mobile And Click   ${menu_ban_hang}

Click sản phẩm đầu tiên trong menu bán hàng
    wait element mobile and click    ${san_pham_dau_tien}

Click button Xong sau khi bấm chọn sản phẩm
    wait element mobile and click    ${button_xong}

Chọn sản phẩm đầu tiên trong menu bán hàng và click button Xong để vào màn hình Thanh toán
    Click sản phẩm đầu tiên trong menu bán hàng
    Click button Xong sau khi bấm chọn sản phẩm
    Wait for element mobile to appear on page    ${button_thanh_toan}

Kiểm tra nếu có popup báo còn đơn hàng chưa hoàn tất thì click button Không tiếp tục xử lý đơn hàng này
    ${check}  run keyword and return status    Wait for element mobile to appear on page    ${popup_co_don_hang_chua_hoan_tat}    10
    run keyword if    ${check}    wait element mobile and click    ${button_khong}

Chọn khách hàng
    [Documentation]    sau khi bấm chọn KH xong sẽ tự động quay về màn Thanh toán
    [Arguments]    ${ten_khach_hang}=nguyen anh quan
    wait element mobile and click      ${button_khach_le}
    wait element mobile and click      //android.view.View[contains(@content-desc,"${ten_khach_hang}")]
    Wait for element mobile to appear on page    ${button_thanh_toan}

Click button Thanh toán
    Wait Element Mobile And Click   ${button_thanh_toan}