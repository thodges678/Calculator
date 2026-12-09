 # Coursework evidence

Use these headings to organise your own results and explanations. Replace
bracketed prompts and remove unused prompts. Supplied headings are permitted
reuse; the evidence and explanation must be your own. Refer to short saved
logs rather than pasting entire CI logs.

Staff will not open your private GitHub repository. Save PR pages and CI
runs as PDFs or screenshots, with short log excerpts, in `evidence/` and
give their paths below alongside the URLs.

Complete and commit this file with your other documentation before the final
release checks. Record the final release hash, CI run and fresh-checkout outcome
in the separately submitted `SUBMISSION.txt`, outside the repository, and
submit the final CI run as a separate PDF or screenshot.

## 1. Starting point and Git review

- Starting commit: [59dbd9338f8d6f9af7189835a5e5aa79bc314aac]

- Reused lab files, tests and examples: 
    [calculator.py -Allows for input of two numbers and an operation of add, subtract, multiply or  divide
    run.sh - Bash script to allow calculator to be run from ./run.sh
    check.sh - Bash script to display whether a test is passed
    test_calculator.py - Pytest file to test calculator functions
    requirements-dev.txt - Contains required software to run the code
    REQUIREMENTS.md - Contains 6 requirements for calculator.py
    .gitignore - Contains files to be ignored by git]

- Feature branch and PR: 
    [
        Base branch - Coursework
        Feature branch - dockerImplementation
        PR link - https://github.com/thodges678/Calculator/pull/7
        PR Saved - evidence/docker-PR.pdf
    ]

- Self-review: 
    [Upon reviewing the diff for PR #7 of dockerImplementation into coursework, I discovered that the Dockerfile and .dockerignore were both correctly tracked and implemented which I checked by comparing the results of calculations from native file to the stored.

    However, it also included many other changes due to the evidence having to be tracked of these files. These were intentional as the evidence is required to be tracked. I further checked that no tokens or ignored files were committed as it could compromise the repository.
    
    Furthermore, the PR passed all CI checks ensuring that the created pytest tests still pass in a fresh checkout. This does not however, cover the quality of the Dockerfile which I had to manually review myself through the terminal.
    
    Overall, I believe the PR provided a successful implementation of the Dockerfile.]

## 2. Test failure, diagnosis and fix

Plan this before fixing the chosen missing requirement or defect. An initially
missing feature is acceptable; retain the test in the final suite.

- Requirement and retained test: [
    R1 - Addition, test_batch_calculator.py - test_proccess_addition]

- Expected result and actual failure: [
    Expected result - ("OK",13,"")
    Actual failure - NotImplementedError]

- Before/fix commits: [
    Before - cfd59fa3dd49c2a86973f0123cf929fd26928eac
    Fix - a2c88dae97497fed3ffa7de049d172f10743534f ]

- Failing/passing local runs: [
    Command python3 -m pytest -v > evidence/local-before.txt 2>&1 Outcome - Test failed with NotImplementedError, Test passed Log paths - evidence/local-before.txt, evidence/local-after.txt ]

- Failing/passing CI runs: 
    [Before - URL(https://github.com/thodges678/Calculator/actions/runs/44670624222) evidence/ci-before-commit.pdf, evidence/ci-before-commit-log-exert.txt
    After - URL https://github.com/thodges678/Calculator/actions/runs/44929071654 commit - a2c88dae97497fed3ffa7de049d172f10743534f, evidence/ci-after.pdf, evidence/ci-after.txt]

- CI diagnosis: 
    [event- push , runner- ubuntu-latest, job- tests, failed step - Run the tests, Log message - NotImplementedError, Error: Process completed with exit code 1]

- Cause and implementation fix: 
    [Tests job raised a NotImplementedError as addition wasn't implemented. process_calculation function within batch_calculator.py was subsequently updated to accommodate the wanted behaviour. Tests assertion was unchanged and went from failing to passing between the two commits]

## 3. Repeatable checks and local hook

- Common check script: [
    Path - scripts/check.sh. Run locally with ./scripts/check.sh
    CI calls it with ./scripts/check.sh after installing dependencies
    The script runs the pytest tests on both calculator.py and batch_calculator.py. The set -e command ensures that the script exits with non-zero on the first failure.
    Hook -]

- Prerequisites and hook installation: [
    Path - hooks/pre-commit
    Run chmod +x hooks/pre-commit in the repository root from the terminal in order to allow for execution.
    And run git config core.hooksPath hooks to allow for the hook to run from the folder hooks not .git/hooks
    ]

- Blocked commit attempt: [
    Base hash - e68c55c920b8312cd8f3fc4c4d9cd24b8f6d8666
    Ran command git commit, failed calculator quality gates (evidence/hook-blocked.txt), git status shows changes as still to be committed (evidence/hook-blocked.png).
    After attempt hash - 73237eb3598110f0a838c777dca29372622ba97c]

- Permitted commit after the fix: [
    Ran git commit, checks passed with no changes to commit (evidence/hook-allowed.txt)
    Hash after fix - 73237eb3598110f0a838c777dca29372622ba97c
]

- Hook limitations and independent CI checks: [
    The hook allows for checks to be rUn before changes are even committed to the local git repository. This ensures that the failure it not commited and that only working code can be stored

    However, if the hook is not implemented correctly, such as the hook/pre-commit not having the executable permission or core.hooksPath not being configured to hooks folder the hook will not run and protect the repository.

    CI checks are still required to be run independently as they start from a clean checkout and runs for everyone who pushes to origin stopping people from bypassing the tests that do not have the hook active. The CI calls the same check.sh running the same tests however from a fresh checkout stopping personal untracked files interfering. This allows for trustworthy and repeatable results.
]

The hook may use the same failure case as section 2 or another case. A blocked
commit attempt has no new commit hash; identify its base commit and changes.

## 4. Native and container batch runs

- Native normal/mixed runs: [
    commands: python3 batch_runner.py data/normal.csv results.csv > evidence/native-normal-summary.txt 2> evidence/native-normal-errors.txt
    python3 batch_runner.py data/mixed.csv mixed-results.csv > evidence/native-mixed-summary.txt 2> evidence/native-mixed-errors.txt  
    Normal - evidence/native-normal-summary.txt + evidence/native-normal-errors.txt
    Mixed - evidence/native-mixed-summary.txt + evidence/native-mixed-errors.txt]

- Container build/run commands and image tag: [
    Docker build command 
    - docker build -t calculator:1.0 .

    Docker image tag
    - calculator:1.0  built off commit (2808df30838e292ccd134f6ac52e2c1e8959c2fc)

    Docker run commands
    - docker run --rm -v "$(pwd)/results:/app/results" calculator:1.0 data/mixed.csv results/mixed-results.csv
]

- Input/output transfer: [
    Input
    - The docker file copies the data folder into the image so that the container reads its own snapshot of the files through COPY data/ ./data/
    - -v allows me to mount my local files to the docker container allowing the output to be stored in the local results folder and be saved outside of the image.

    Output
    - Local results folder is mounted at /app/results in the docker run command allowing the runner to write the output results.csv into the local results folder through the -v flag.
    - results.csv is the default CMD output unless specified otherwise through the run command.
]

- Mixed-run interpretation: [
Native run: 
    The mixed.csv file was able to be fully processed giving the summary that 8 records were processed, 4 succeeded, 4 failed. [evidence/native-mixed-summary.txt]
    This is the desired output for the input file and displays the program is working as intended.

    Record 2 failed with the DIVISION_BY_ZERO Error due to the input (divide, 9, 0) [evidence/native-mixed-errors.txt]
    However, the following record 3 (multiply, 4, 5) succeeded and the rest of the file was able to be processed.

Container run: 
    The mixed.csv file was fully processed giving an output that 8 records were processed, 4 being successful and 4 giving errors [evidence/docker-mixed-summary.txt]
    This matches the native run and shows that the image is working as intended

    Record 4 failed with UNKNOWN_OPERATION error due to the input being (power, 2, 3) a command that is not recognised [evidence/docker-mixed-errors.txt].
    However, the record 6 (divide, 5, 2) succeeded giving 2.5 and the rest of the file was able to be processed
]

- Python version and Docker environment: [
    Docker version - 29.9.3
    Python version -3.14.10
    OS - Ubuntu 26.04.1 LTS
]

## 5. Container checks in CI during development

- Checked-out source commit and CI run: [
    Commit Hash - b38b3af02a19c8d78f3bafaa420d871c5cd7e2a7
    URL - https://github.com/thodges678/Calculator/actions/runs/47950668323
    Run summary - evidence/Smoke-Test-CI.pdf
    Log excerpt - evidence/Smoke-Test-Log.txt
]

- Test gate, image build and smoke-test outcomes: [
    Checkout Code - Passed
    Set up python 3.13 - Passed
    Install test tools - Passed
    Run the tests (calls scripts/check.sh)- Passed
    Build image (calculator:ci) - Passed
    Smoke test (Calls scripts/smokeCheck.sh in image)- Passed
]

- Smoke fixture and expected-output check: [
    The smoke check script (scripts/smokeCheck.sh) creates a container from calculator:ci with the path smoke/smoke_input.csv as the input file.

    smoke_input.csv contains 8 test cases 4 which should be successful and 4 which are erroneous and contain all three possible error codes and test all four operators.

    The results of the calculations by the image (smoke_out/smoke-results.csv) is then checked against the contents of smoke/smoke_expected.csv (the expected results I calculated by hand), through use of the diff command.
]

- Failure handling: [
    The order of the CI workflow ensures that the test step is run before the docker image is created. This in turn stops the build if the tests failed as they would exit with non-zero causing the workflow to fail.

    In order to ensure that the smoke check fails upon giving an unexpected result, as typically it would return 0 as long as all data was processed irrespective of result. If smoke_out/smoke-results.csv does not match smoke/smoke_expected.csv (diff -u smoke/smoke_expected.csv smoke_out/smoke-results.csv;). The else section of the if statement is enacted and the script is exited with a value of one (exit 1). Since this is a non-zero value the workflow fails and the error is caught.
]

## 6. Reproduction notes

- Checkout tested during development: [f553378b89efcb4a218e45c4053beeed803c8d58]

- Documented setup and commands tried: [
    Followed steps from the setup to smoke test section of README.md]

- Outcome and any limitations: [
    All outputs matched the expcted results, 
    however it was only tested in the ubuntu linux terminal the same one which it was written in.
]

The final fresh checkout must test the declared release commit. Record its
outcome in `SUBMISSION.txt` after the documentation is committed, CI passes
and the final commit is tagged. Do not create another commit just to insert
that commit's own hash or CI-run URL into this file.
