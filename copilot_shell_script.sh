#!/bin/bash

# Check if we're in the right directory (should contain config folder)
if [ ! -d "config" ]; then
    echo "Error: Please run this script from within the submission_reminder_[name] directory"
    echo "Usage: cd submission_reminder_[yourname] && ../copilot_shell_script.sh"
    exit 1
fi

# Prompt user for assignment name
echo "Enter the new assignment name:"
read assignment_name

# Update the config.env file with the new assignment name
sed -i "s/^ASSIGNMENT=.*/ASSIGNMENT=\"$assignment_name\"/" config/config.env
sed -i 's/\r$//' config/config.env

echo "Assignment updated to: $assignment_name"
echo "Configuration saved in config/config.env"
echo ""
echo "Running startup.sh to check submissions for the new assignment..."
echo "=================================================================="

# Run startup.sh to show results for new assignment
./startup.sh