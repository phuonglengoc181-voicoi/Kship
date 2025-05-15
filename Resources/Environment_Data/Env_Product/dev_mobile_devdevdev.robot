*** Variables ***
#8.2.2.3 (25030502) app tester
${browser}                  headlesschrome
${web_url}                  https://devdevdev.kvpos.com:8443/man/#
${website}                  https://devdevdev.dev-kiotvietweb.fun/
${retry}                    5
${retry_interval}           25s
${timeout}                  30
${max_retries}              3

#KV
${account}                  admin
${password}                 123
${iframe}                   //iframe[contains(@src,"newadmin")]

#Api
${API_URL}                  https://api-man.kvpos.com:8443/api
${BRANCH_ID}                32881
${URL}                      https://api-man.kvpos.com:8443
${USER_ADMIN}               admin
${USER_ND}                  admin
${USER_PASSWORD}            123
${RETAILER_NAME}            devdevdev
${retailer_id}              18960
${api_gateway_url}          https://gateway.dev-kiotvietweb.fun/api
${URL_ADMIN_MERCHANT}       https://admin.dev-kiotvietweb.fun
${merchant_name}            devdevdev
${platform}                 retail
${api_gateway_kvw}          https://gateway.dev-kiotvietweb.fun/api
#web
${header_pattern}           //div[@id='header-pattern']