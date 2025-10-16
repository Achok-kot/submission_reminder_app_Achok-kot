#!/bin/bash

# Prompt user for their name
echo "Enter your name:"
read user_name

# Create main directory
dir_name="submission_reminder_${user_name}"
mkdir -p "$dir_name"

# Create subdirectories
mkdir -p "$dir_name/app"
mkdir -p "$dir_name/modules"
mkdir -p "$dir_name/assets"
mkdir -p "$dir_name/config"

# Create config.env file
cat > "$dir_name/config/config.env" << 'EOF'
# This is the config file
ASSIGNMENT="Shell Navigation"
DAYS_REMAINING=2
EOF

# Create functions.sh file
cat > "$dir_name/modules/functions.sh" << 'EOF'
#!/bin/bash

# Function to read submissions file and output students who have not submitted
function check_submissions {
    local submissions_file=$1
    echo "Checking submissions in $submissions_file"

    # Skip the header and iterate through the lines
    while IFS=, read -r student assignment status; do
        # Remove leading and trailing whitespace
        student=$(echo "$student" | xargs)
        assignment=$(echo "$assignment" | xargs)
        status=$(echo "$status" | xargs)

        # Check if assignment matches and status is 'not submitted'
        if [[ "$assignment" == "$ASSIGNMENT" && "$status" == "not submitted" ]]; then
            echo "Reminder: $student has not submitted the $ASSIGNMENT assignment!"
        fi
    done < <(tail -n +2 "$submissions_file") # Skip the header
}
EOF

# Create reminder.sh file
cat > "$dir_name/app/reminder.sh" << 'EOF'
#!/bin/bash

# Source environment variables and helper functions
source ./config/config.env
source ./modules/functions.sh

# Path to the submissions file
submissions_file="./assets/submissions.txt"

# Print remaining time and run the reminder function
echo "Assignment: $ASSIGNMENT"
echo "Days remaining to submit: $DAYS_REMAINING days"
echo "--------------------------------------------"

check_submissions $submissions_file
EOF

# Create submissions.txt file with additional students
cat > "$dir_name/assets/submissions.txt" << 'EOF'
student, assignment, submission status
Chinemerem, Shell Navigation, not submitted
Chiagoziem, Git, submitted
Divine, Shell Navigation, not submitted
Anissa, Shell Basics, submitted
Emmanuel, Python Introduction, submitted
Aisha, Shell Permissions, not submitted
Daniel, Git Branching, submitted
Grace, Loops and Conditions, not submitted
Kelvin, Python Functions, submitted
Sarah, Shell Navigation, not submitted
Michael, Database Design, submitted
Lisa, Web Development, not submitted
EOF

# Create startup.sh file
cat > "$dir_name/startup.sh" << 'EOF'
#!/bin/bash

echo "Starting Submission Reminder App..."
echo "===================================="

# Run the reminder application
./app/reminder.sh
EOF

# Copy copilot script to the created directory
cp copilot_shell_script.sh "$dir_name/"

# Make all .sh files executable
chmod +x "$dir_name"/*.sh
chmod +x "$dir_name/app"/*.sh
chmod +x "$dir_name/modules"/*.sh

echo "Environment created successfully in directory: $dir_name"
echo "To test the application:"
echo "1. cd $dir_name"
echo "2. ./startup.sh"
echo "To change assignment: ./copilot_shell_script.sh"