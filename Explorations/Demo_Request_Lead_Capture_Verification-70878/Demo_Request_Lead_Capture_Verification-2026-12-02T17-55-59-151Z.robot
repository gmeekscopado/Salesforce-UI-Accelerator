# Automatically generated from Exploration Demo Request Lead Capture Verification (ID 70878) on Dec 2, 2026, 17:55:59 UTC. This is one time conversion.

# Generated from Exploration https://robotic.copado.com/explorations/70878/summary?projectId=106506&orgId=7374&view=details

*** Settings ***
Metadata    Organization Id    7374
Metadata    Project Id         106506
Metadata    Exploration Id     70878


# You can change imported library to "QWeb" if testing generic web application, not Salesforce.
Library                 QForce
Suite Setup             Open Browser    about:blank    chrome
Suite Teardown          Close All Browsers

*** Test Cases ***

Test case
    GoTo    https://copado.com
    ClickText    Accept
    SetConfig    ShadowDOM    True
    ClickText    Minimize
    SetConfig    ShadowDOM    False
    ClickText    Book a Consultation    anchor=1-877-COPADO0
    TypeText    First name    Michael
    TypeText    Last name    McHugh
    TypeText    Business email    mmchugh@copado.com
    TypeText    Company    Copado
    TypeText    Job title    Account Executive
    DropDown    cpd-demo-form-country    United States
    # This should pull in the time zone of the person asking for the meeting.


    ClickText    Book a meeting
    OpenWindow
    GoTo    https://login.salesforce.com/
    TypeText    Enter your email address...    gmeeks+developer@copado.com\n
    TypeText    Enter your email address...    gmeeks+developer@copado.com\n
    ClickText    Log In with Username
    TypeText    Username    gmeeks+developer@copado.com\n
    TypeSecret    Password    [enter password here]
    TypeText    Verification Code    628131\n
    UseModal    On
    ClickText    Remind Me in a Week
    UseModal    Off
    VerifyText    Info notification.\nReminder snoozed.
    ClickText    Leads
    LaunchApp    Sales
    ClickText    All Open Leads
    VerifyText    Michael McHugh