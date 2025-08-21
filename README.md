# Hangman CLI Game

A command-line Hangman game in Ruby where the player can guess letters to uncover a hidden word. Includes the ability to save and load games using Ruby’s Marshal serialization.

Features

- Randomly selects a word between 5 and 12 characters from a dictionary (words.txt).

- Displays the masked word with underscores (_) for hidden letters.

- Tracks correct and incorrect guesses.

- Shows remaining attempts.

- Save and resume games at any turn.