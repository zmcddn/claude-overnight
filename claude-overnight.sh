#!/bin/bash
# claude-overnight.sh

PROJECT_DIR="/path/to/your/project"
TASK_PROMPT="continue working on the current development task"
LOG_FILE="$HOME/claude-overnight.log"

cd "$PROJECT_DIR"

while true; do
    echo "$(date): Starting Claude session..." >> "$LOG_FILE"

    # Run Claude with auto-resume detection
    claude --dangerously-skip-permissions -p "$TASK_PROMPT" 2>&1 | while read line; do
        echo "$line" >> "$LOG_FILE"

        # Detect usage limit
        if [[ $line == *"usage limit reached"* ]]; then
            # Extract timestamp and wait
            timestamp=$(echo "$line" | grep -o '[0-9]\{10\}')
            if [[ -n "$timestamp" ]]; then
                current_time=$(date +%s)
                wait_time=$((timestamp - current_time))

                if [[ $wait_time -gt 0 ]]; then
                    echo "$(date): Waiting $wait_time seconds for reset..." >> "$LOG_FILE"
                    sleep "$wait_time"
                fi
            fi
            break
        fi
    done

    # Brief pause before retry
    sleep 1200
done
