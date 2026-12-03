# Word Guess

Word Guess is a game for one player. A secret word hides behind a row of empty tiles, one tile for each letter. Click letters on the keyboard to guess. A letter that is in the word shows in every tile where it belongs. A letter that is not in the word costs you a heart. You have six hearts.

## Make your own copy

1. On GitHub, fork this repository, so that you have your own copy in your account.
2. In Xcode, choose **Integrate > Clone…**, and clone your fork, not mine.

The page **Copy a Game from GitHub** on our class website shows each step.

## How to run the game

1. Open the game's folder and double-click **WordGuess.xcodeproj**. Xcode opens.
2. At the top of the Xcode window, find the menu that names a device. Make sure it says **My Mac**.
3. Press **Command-R**, or click the triangle-shaped **Run** button.

The first run takes a minute while Xcode builds the app. After that, the game opens in its own window on your Mac, and you can play.

## How the game plays now

- The secret word shows as a row of empty tiles.
- Click a letter on the keyboard to guess it.
- If the letter is in the word, every tile with that letter shows it.
- If the letter is not in the word, one heart becomes empty.
- When all six hearts are empty, the keys cannot be clicked any more.

## What the game does not do yet

- The game does not show which letters you tried that were wrong, so you must remember them yourself.
- A key can be clicked again after it is used. A wrong letter clicked twice costs two hearts.
- The game never says that you won or lost. When you find the whole word, nothing happens, and the keys still take hearts. When the hearts are gone, the game does not show the word.
- There is only one secret word, so the game is the same every time.
- There is no button to play again. To play again, quit the game and run it again.

## The code

The code is in three files, listed on the left in Xcode.

- **WordGuessView.swift** is the game. Start reading here.
  - `secretWord` is a `String`.
  - `guessedLetters` is a list of `String`: every letter clicked so far, right or wrong. The tiles show each letter of the secret word that is in this list.
  - `maximumWrongGuesses` is an `Int`: the number of hearts, 6. It never changes while the game runs.
  - `wrongGuesses` is an `Int`: how many hearts are used up.
  - `message` is a `String`. The screen shows it under the tiles. It does not change yet.
  - `guess(letter:)` runs when a key is clicked. Its parameter, `letter`, is the letter on the key. It adds the letter to `guessedLetters`. A letter that is not in the secret word also costs one heart.
  - `isInSecretWord(letter:)` gives back `true` when a letter is in the secret word.
  - `maskedWord` is the secret word as the player sees it, with `"_"` for each hidden letter.
  - `letters(in:)` gives back a list of the letters in a piece of text.
  - `lettersLine(letters:)` gives back one line of text with every letter in a list, such as `"S  E  A  "`. For a list with nothing in it, it gives back `""`. You can use it to show a list of letters on the screen.
- **LetterTileView.swift** draws one tile of the secret word.
- **WordGuessApp.swift** starts the app.

Some code only draws the screen or works with the letters of a word. You do not need to change it, or to understand every line of it. Each part like this has a comment that says "You do not need to change this":

- in **WordGuessView.swift**, the code under the comments `// The hearts.`, `// The secret word, one tile for each letter.`, and `// The keyboard.`, which draws them; in the keyboard, the `.disabled` line is the one line you may change,
- in **WordGuessView.swift**, `guessedLetters` and the line in `guess(letter:)` that adds to it, which the tiles need,
- in **WordGuessView.swift**, `maskedWord`, `isInSecretWord(letter:)`, `lettersLine(letters:)`, and `letters(in:)`. You can use them in your own code,
- all of **LetterTileView.swift**,
- all of **WordGuessApp.swift**.

## Three things to try

Look for comments that start with `// TRY:`. They mark safe places to experiment. Here are three to start with.

1. **Change the secret word.** In **WordGuessView.swift**, find `let secretWord: String = "SNOWFLAKE"`. Use your own word, in capital letters with no spaces. Then give the laptop to a friend. What happens if you use a lowercase letter?
2. **Change the number of hearts.** Find `let maximumWrongGuesses: Int = 6`. Make the game harder with 3, or easier with 8. How do the hearts at the top change?
3. **Change the colour of the keys.** Find `.fill(Color.blue)` under the `// TRY:` comment in the keyboard. Try another colour.

If something stops working, press **Command-Z** to undo, or ask a classmate or me. Every programmer breaks things, and we learn from it.

## Credits

I wrote this starter game for my ICS3U course at Lakefield College School.

When you change the game, add to this list. Name any AI tool you used and what you used it for. Name any code, images, or sounds that came from somewhere else, and say where they came from.

- Starter game: Mr. Gordon, ICS3U
