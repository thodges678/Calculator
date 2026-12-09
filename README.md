# Batch Calculator

## Description
A Python 3 batch calculator used from the terminal, built for SCCM4910.

## Acceptance criteria
    batch_calculator.py will be called by batch_runner.py to take a csv file as input containing three fields (operation a, b).

    It will then return an output tuple.
        On a success it will return 
            ("OK", result of calculation, "")
        On an error it will return 
            ("ERROR","",An error code)
    
    The error codes in order of their pirority include:
        UNKNOWN_OPERATION - For unsupported operations
        INVALID_NUMBER - When operand is empty or not a number
        DIVISION_BY_ZERO - Division with a zero second operand

    The accepted operations are:
        add, subtract, multiply, divide

    For example
        ("add", "5", "7") should return ("OK", 12.0,"")
        ("power","5","2") should return ("ERROR", "", "UNKNOWN_OPERATION")

## Software and Environment
    Python version - 3.14.4
    Pytest version - 9.0.2
    Docker version - 29.9.3
    git version 2.53.0
    OS - Ubuntu 26.04.1 LTS

## Setup
    How to set up the batch_calculator from a new checkout
    (Software listed in Software and environment is a prerequisite excluding pytest)

    Commands to run:
    git clone https://github.com/thodges678/Calculator.git
    cd Calculator
    - Downloads the repository and enters it

    git checkout cw-v1.0
    - Points user to the released verison

    python3 -m venv .venv
    source .venv/bin/activate
    - Activates a virtual environment to keep the projects packages separate from Python.

    pip install -r requirements-dev.txt
    - Installs required software (only pytest)

    python3 -m pytest --version
    - Confirm that pytest was correctly installed
        - Should see pytest 9.0.2

## Running Native Checks
    To run the program with supplied data run:
    python3 batch_runner.py data/normal.csv results.csv
    python3 batch_runner.py data/mixed.csv mixed-results.csv
    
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

    In order to change the input files from the default follow strucuture below:
        - docker run --rm -v "$(pwd)/results:/app/results" calculator:1.0 data/mixed.csv results/mixed-results.csv

## Smoke check
    To run the smoke test natively first create the calculator:ci image with 
    - docker build -t calculator:ci .

    To run the smoke test natively use the command
    - ./scripts/smokeCheck.sh

## Release notes
    Release cw-v1.0 builds upon the original calculator project that was made in the lab from (59dbd9338f8d6f9af7189835a5e5aa79bc314aac)

    batch_calculator.py was then implemented with the supplied batch_runner.py with the four operations, whitespace trimming and error handling.

    Both a smoke test of a docker image and pytests of the batch calculator were implemented in order to ensure the program is running as intended.

    These tests were implemented into the github workflow through the check script and pre-commit hook allowing the tests to be checked before a commit and after a push.

## Reuse acknowledgements
    calculator.py - Allows for input of two numbers and an operation of add, subtract, multiply or divide

    run.sh - Bash script to allow calculator to be run from ./run.sh

    check.sh - Bash script to display whether a test is passed, Reused parts of original code from lab

    test_calculator.py - Pytest file to test calculator functions

    requirements-dev.txt - Contains required software to run the code

    REQUIREMENTS.md - Contains 6 requirements for calculator.py

    .gitignore - Contains files to be ignored by git

    batch_runner.py - A python file which runs batch_calculator.py

## AI acknowledgement
    Claude AI was utilised in order to explain difficult concepts
    and to explain what documentation and evidence would be key for me to make. 
    As well as, help me to set up new software I do not have prior experience in.