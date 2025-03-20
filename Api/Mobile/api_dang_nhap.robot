*** Settings ***
Library           JSONLibrary
Library           RequestsLibrary
Library           String
Library           StringFormat
Library           BuiltIn
Resource          api_access.robot
*** Variables ***
*** Keywords ***
Get Bearer token from app
    [Arguments]     ${retailer}    ${user_name}    ${password}
    ${body}    set variable    {"Password":"${password}","Retailer":"${retailer}","UseTokenCookie":true,"UserName":"${user_name}"}
    ${headers}    Create Dictionary    Content-Type=application/json    Retailer=${retailer}
    Create Session    session1    ${Endpoint_mobile}    headers=${headers}    verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${response}    post request    session1    /auth?provider=credentials    data=${body}
    log    ${response.json()}
    Log    ${response.cookies}
    Should Be Equal As Strings    ${response.status_code}    200
    ${BearerToken}    get value from json      ${response.json()}    $.BearerToken
    ${BearerToken}    set variable      Bearer ${BearerToken}[0]
    log    ${BearerToken}
    set test variable            ${resp.cookies}    ${response.cookies}
    [Return]     ${BearerToken}

API Đổi chi nhánh from app
    [Arguments]    ${branch_name}
    ${branch_id}     get branchid by branchname     ${branch_name}
    run keyword if     '${branch_id}'=='0'    FAIL     chi nhánh "${branch_name}" chưa được tạo trên gian hàng ${RETAILER_NAME}
    ${data_str}    set variable     {"branchId":"${branch_id}"}
    ${headers1}=    Create Dictionary    Authorization=${bearertoken}    Content-Type=application/json;charset=utf-8    retailer=${retailer}    branchid=${BRANCH_ID}
    Create Session    lolo    ${API_URL_MOBILE}    cookies=${resp.cookies}     verify=True   timeout=${timeout}     max_retries=${max_retries}
    ${resp1}=    Post Request    lolo    /branchs/changebranch    data=${data_str}    headers=${headers1}
    Log    ${resp1.request.body}
    Log    ${resp1.json()}
    log    ${resp1.status_code}
    Should Be Equal As Strings    ${resp1.status_code}    200
    [Return]        ${resp1}

Get Currentsession user from app
    ${header}    Create Dictionary    Authorization=${bearertoken}    content-type=application/json; charset=utf-8       retailer=${RETAILER_NAME}
    Create Session    lolo      ${API_URL_MOBILE}
    ${resp1}=    Get Request    lolo     /currentsession     headers=${header}
    Log    ${resp1.json()}
    Log    ${resp1.text}
    log    ${resp1.status_code}
    should be equal as strings     ${resp1.status_code}    200
    [Return]     ${resp1}

Lấy thông tin hợp đồng sàn TMĐT và Facebook
    ${header}    Create Dictionary    Authorization=${bearertoken}    content-type=application/json; charset=utf-8       retailer=${RETAILER_NAME}
    Create Session    lolo      ${API_URL_MOBILE}
    ${resp1}=    Get Request    lolo     /setting/posonline     headers=${header}
    Log    ${resp1.json()}
    Log    ${resp1.text}
    log    ${resp1.status_code}
    should be equal as strings     ${resp1.status_code}    200
    [Return]     ${resp1}