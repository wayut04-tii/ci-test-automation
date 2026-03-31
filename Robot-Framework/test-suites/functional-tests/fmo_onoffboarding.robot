# 
# 

*** Settings ***
Documentation       Testing FMO Onboarding Offboarding
Test Tags           audio  bat  lenovo-x1  darter-pro  dell-7330

Resource            ../../resources/ssh_keywords.resource

Suite Setup         Switch to vm   ${DOCKER_VM}
Test Timeout        3 minutes

*** Test Cases ***
Run FMO Onboarding
    [Documentation]   Start FMO Onboarding 
    [Tags]            onboarding
    Write             sudo fmo-onboarding
    ${output} 	      SSHLibrary.Read Until     ghaf:	
    Should Contain    ${output}     password
    Write             ${LOGIN}
    ${output}         SSHLibrary.Read Until     hostname:
    Should Contain    ${output}     hostname
    Write             ${DOCKER_VM_PROV}
    ${output}         SSHLibrary.Read Until     IP:
    Should Contain    ${output}     IP
    Write             ${PROV_IP_ADDRESS}
    ${output}         SSHLibrary.Read Until     N]?
    Should Contain    ${output}     alias 
    Write             N
    ${output}         SSHLibrary.Read Until     N]
    Should Contain    ${output}     agent
    Write             y
    ${output}         SSHLibrary.Read Until     to exit
    Write             ""

Run FMO Offboarding
    [Documentation]   Start FMO Offboarding (docker-vm name should follow existing one..) or make some additional logic.. 
    [Tags]            offboarding
    Write             sudo fmo-offboarding
    ${output} 	      SSHLibrary.Read Until     ghaf:	
    Should Contain    ${output}     password
    Write             ${LOGIN}
    ${output}         SSHLibrary.Read Until     N]
    Should Contain    ${output}     de-register
    Write             y

