#!/bin/bash

# Check if required tools are installed.
if ! command -v trans &> /dev/null || ! command -v xclip &> /dev/null || ! command -v kdialog &> /dev/null; then
    kdialog --msgbox "Error: Make sure 'trans-cli', 'xclip', and 'kdialog' are installed. Use 'sudo apt install trans-cli xclip kdialog'."
    exit 1
fi

# Get selected text (from primary selection or clipboard)
selected_text=$(xclip -o -selection primary)
if [ -z "$selected_text" ]; then
    selected_text=$(xclip -o -selection clipboard)
fi

# Remove newlines from the selected text and replace with spaces
selected_text=$(echo "$selected_text" | tr '\n' ' ')

# Check if any text was found
if [ -z "$selected_text" ]; then
    kdialog --title "Translation" --msgbox "No text selected."
    exit 1
fi

# Use Google Translate CLI to translate the text
translation=$(trans -b :id "$selected_text")

# Check if translation is empty
if [ -z "$translation" ]; then
    kdialog --title "Translation" --msgbox "Translation failed or no result."
    exit 1
fi

# Display the translation and original text in one neat pop-up.
result="Translation:\n$translation\n\nOriginal Text:\n$selected_text"
echo -e "$result" | kdialog --title "Translation" --textbox -