# Claude Overnight Script

Inspired by [claude-auto-resume](https://github.com/terryso/claude-auto-resume), but somehow it doesn't work with my WSL setup, so I write my own script.

This Bash script allows you to run Claude continuously overnight, automatically handling usage limits and resuming work after reset periods.

## Features
- Continuous Claude session management
- Automatic detection of usage limits
- Dynamic wait time calculation based on reset timestamps
- Comprehensive logging of all activities
- Configurable project directory and task prompt

## Prerequisites
- Claude CLI installed and configured
- Bash shell (Linux/macOS/WSL on Windows)

## Configuration
Before running the script:
1. Set `PROJECT_DIR` to your project's path
2. Set `TASK_PROMPT` to your development task description
3. Optionally modify `LOG_FILE` location

Example configuration:
```bash
PROJECT_DIR="/home/user/my_project"
TASK_PROMPT="Develop REST API endpoints for user management"
LOG_FILE="$HOME/claude_development.log"
```

## Usage
1. Make the script executable:
```bash
chmod +x claude-overnight.sh
```

2. Run the script:
```bash
./claude-overnight.sh "continue"
```

Or have it running in the background:
```bash
nohup ./claude-overnight.sh "continue" > /dev/null 2>&1 &
```

3. The script will run continuously until manually stopped (Ctrl+C)

## Logging
All output is logged to `~/claude-overnight.log` by default. The log includes:
- Session start times
- Full Claude output
- Usage limit detections
- Wait time calculations
- Resume times

## How It Works
1. Changes to the specified project directory
2. Starts a Claude session with the provided task prompt
3. Monitors output for "usage limit reached" messages
4. Extracts reset timestamp and calculates wait time
5. Pauses execution until the reset time
6. Repeats the process after a 20-minute delay 

## Notes
- The script runs indefinitely - use process management tools for long-term operation
- Ensure your system doesn't sleep during execution
- Monitor log files for storage space considerations
