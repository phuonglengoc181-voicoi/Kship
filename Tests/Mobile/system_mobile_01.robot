*** Settings ***
Resource           ../../Resources/Environment_Data/Env_Product/${env}.robot
Resource           ../../Pages/ban_hang.robot
Resource           ../../Pages/thanh_toan.robot
Resource           ../../Pages/dich_vu_van_chuyen.robot
Resource           ../../Pages/app.robot
*** Variables ***

*** Test Cases ***
Check giá GHN
    [Tags]    KShip_System_Moblie_Case_1       system       mobile
    Mở app KiotViet
    Click menu bán hàng
    Kiểm tra nếu có popup báo còn đơn hàng chưa hoàn tất thì click button Không tiếp tục xử lý đơn hàng này
    Chọn sản phẩm đầu tiên trong menu bán hàng và click button Xong để vào màn hình Thanh toán
    Chọn khách hàng
    Click button Thanh toán
    Kiểm tra đang ở màn hình Thanh toán
    Scroll down màn hình và ấn Chọn dịch vụ vận chuyển
    Kiểm tra đang ở màn hình Dịch vụ vận chuyển
    Kiểm tra hiển thị tên dịch vụ vận chuyển - bên phải là giá tiền    Giao hàng nhanh - Tiêu chuẩn
    Kiểm tra dịch vụ vận chuyển Enable trạng thái có thể tick chọn     Giao hàng nhanh - Tiêu chuẩn
    Chụp ảnh màn hình mobile

*** Keywords ***
Kiểm tra hiển thị tên dịch vụ vận chuyển - bên phải là giá tiền
    [Arguments]    ${ten_dvvc}
    Wait for element mobile to appear on page    //android.view.View[contains(@content-desc,"${ten_dvvc}") and contains(@content-desc,",000")]

Kiểm tra dịch vụ vận chuyển Enable trạng thái có thể tick chọn
    [Arguments]    ${ten_dvvc}
    Wait for element mobile to appear on page    //android.view.View[contains(@content-desc,"Giao hàng nhanh - Tiêu chuẩn") and @enabled='true']