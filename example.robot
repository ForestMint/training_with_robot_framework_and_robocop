*** Settings ***

Library     Process
Suite Teardown  Terminate All Processes     kill=True


*** Test Cases ***

Ping test
    #${hi} =    Set Variable    Hello, world!
    #${hi} =    Set Variable    toto
    ${hi} =    Set Variable    momo
    Log To Console    ${hi}


    #${titi} =    Set variable if    ${hi} == Hello, world!
    #...  "toto"
    #...  "tata"




    IF    "${hi}" == "Hello, world!"
        ${titi} =    Set Variable     9
    ELSE IF    "${hi}" == "toto"
        ${titi} =    Set Variable     27
    ELSE
        Fail    hi can be equal only to "Hello, world!" or "toto" ; "${hi}" found
        ${titi} =    Set Variable     81
    END



    Log To Console    ${titi}

    ${result} =     Run Process ping 1.1.1.1 -c 1   shell=True  stdout=/home/user/stdout.txt
    Log     all output: ${result.stdout}
    Should Contain  ${result.stdout}    64 bytes from 1.1.1.1*