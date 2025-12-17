    #!/bin/bash

    #----------------------------------------
    # Script name: Q03_interactive_file_size_check.sh
    # Purpose: Prompt User  for file path and display file size
    # Author: Ritik Madan

    #--------------------------------------------


    set -euo pipefail

    while true; do
        echo
        read -e -p "Enter file or directory path" FILE_PATH

        if [[ -z "$FILE_PATH" ]]; then
        echo "No Path entered. Please try again"
        continue
        fi

        if [[ ! -e "$FILE_PATH" ]]; then
        echo "Path does not exist"
        continue
        fi

        echo "Calculating size..."
        du -sh "$FILE_PATH"
    done