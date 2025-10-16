# Submission Reminder App

A shell script application that alerts students about upcoming assignment deadlines.

## How to Run the Application

### Step 1: Set up the Environment
1. Run the setup script:
   ```bash
   ./create_environment.sh
   ```
2. Enter your name when prompted
3. The script will create a directory `submission_reminder_{yourName}` with all necessary files

### Step 2: Test the Application
1. Navigate to the created directory:
   ```bash
   cd submission_reminder_{yourName}
   ```
2. Run the startup script:
   ```bash
   ./startup.sh
   ```

### Step 3: Change Assignment (Optional)
1. Use the copilot script to change the assignment name:
   ```bash
   ./copilot_shell_script.sh
   ```
2. Enter the new assignment name when prompted
3. Run startup.sh again to see results for the new assignment

## Files Structure
- `create_environment.sh` - Sets up the application directory structure
- `copilot_shell_script.sh` - Allows changing the assignment name
- `README.md` - This file with instructions

## Requirements
- Bash shell environment
- Git (for version control)