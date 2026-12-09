# Batch Calculator

## Description
A Python 3 batch calculator used from the Terminal, built for SCCM4910.

## Acceptance criteria
    batch_calculator.py will take a csv file as input containing three fields (operation a, b).

    It will then return an output tuple.
        On a success it will return 
            ("OK", result of calculation, "")
        On an error it will return 
            ("ERROR","",An error code)
    
    The error codes include:
        UNKNOWN_OPERATION - For unsupported operations
        INVALID_NUMBER - When operand is empty or not a number
        DIVISION_BY_ZERO - Division with a zero second operand

    The accepted operations are:
        add, subtract, multiply, divide

    For example
        ("add", "5", "7") should return ("OK", 12,"")
        ("power","5","2") should return ("ERROR", "", "UNKNOWN_OPERATION")

## Software and Environment
    Python version - 3.14.4
    Pytest version - 9.0.2
    Docker version - 29.9.3
    git version 2.53.0
    OS - Ubuntu 26.04.1 LTS

## Setup
    How to set up the batch_calculator from a new checkout
    (Software listed in Software and enivronment is a pre-requisite excluding pytest)

    Commands to run:
    git clone https://github.com/thodges678/Calculator.git
    cd Calculator
    - Downloads the repository and enters it

    python3 -m venv .venv
    source .venv/bin/activate
    - Activates a virtual environment to keep the projects packages seperate from Python.

    pip install -r requirements-dev.txt
    - Installs required software (only pytest)

    python3 -m pytest --version
    - Confirm that pytest was correctly installed
        - Should see pytest 9.0.2

## Running Native Checks
    To run native pytests use the command:
        ./scripts/check.sh 

## Git Hook
    Path - hooks/pre-commit
    Run chmod +x hooks/pre-commit 
        In the repository root in order to allow for execution.
    
    Run git config core.hooksPath hooks 
        To allow for the hook to run from the folder hooks not .git/hooks

## Docker
### Build
    Docker build command 
    - docker build -t calculator:1.0 .

    Docker image tag
    - calculator:1.0

### Run
    Docker run commands
    - docker run --rm -v "$(pwd)/results:/app/results" calculator:1.0

    In order to mount other inputs replacing the ending two files if necessary
        - docker run --rm -v "$(pwd)/results:/app/results" calculator:1.0 data/mixed.csv results/mixed-results.csv

## Smoke check
    To run the smoke test natively first create the calculator:ci image with 
    - docker build -t calculator:ci .

    To run the smoke test natively use the command
    - ./scripts/smokeCheck.sh

## Release notes


## Reuse acknowledgements
    calculator.py - Allows for input of two numbers and a operations of add, subtract, mutliply or divide

    run.sh - Bash file to allow calculator to be run from ./run.sh

    check.sh - Bash file to display whether a test is passed

    test_calculator.py - Pytest file to test calculator functions

    requirements-dev.txt - Contains required software to run the code

    REQUIREMENTS.md - Contains 6 requirements for calculator.py

    .gitignore - Contains files to be ignored by git

## AI acknowledgement
    Cluade ai was utlisied in order to explain difficult concepts
    and to explain what documentation and evidence would be key for me to make. 
    As well as, help me to set up new software I do not have prior experience in.