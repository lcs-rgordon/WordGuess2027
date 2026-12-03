//
//  WordGuessView.swift
//  WordGuess
//
//  WHAT THIS GAME DOES NOW
//  Word Guess is a game for one player.
//  A secret word hides behind a row of empty tiles, one tile for each letter.
//  Click a letter on the keyboard to guess it.
//  If the letter is in the word, every tile with that letter shows it.
//  If it is not, you lose one of your six hearts.
//  When all six hearts are gone, the keys cannot be clicked any more.
//
//  WHAT IT DOES NOT DO YET
//  The game does not show which letters you tried that were wrong.
//  A letter can be clicked again, so a wrong letter can cost a second heart.
//  The game never says that you won or lost, and it never shows the word.
//  There is only one secret word, so the game is the same every time.
//  There is no button to play again.
//

import SwiftUI

// The game itself: what it remembers, what it shows on the screen,
// and what it does when you click a key.
struct WordGuessView: View {

    // MARK: - Stored properties

    // Each @State variable is something the game remembers.
    // When one of them changes, the screen updates by itself.

    // The word the player is trying to find.
    // TRY: Change the secret word. Use capital letters only, with no spaces.
    let secretWord: String = "SNOWFLAKE"

    // Every letter the player has clicked so far, right or wrong.
    // The tiles show each letter of the secret word that is in this list.
    // You do not need to change this.
    @State var guessedLetters: [String] = []

    // How many wrong guesses the player may make in one game.
    // TRY: Make the game easier or harder by changing 6 to another number.
    let maximumWrongGuesses: Int = 6

    // How many wrong guesses the player has made so far.
    @State var wrongGuesses: Int = 0

    // A message that tells the player what to do, or what just happened.
    @State var message: String = "Find the secret word, one letter at a time."

    // The rows of the keyboard, top to bottom.
    let keyboardRows: [String] = ["QWERTYUIOP", "ASDFGHJKL", "ZXCVBNM"]

    // MARK: - Computed properties

    // The secret word as the player can see it:
    // each letter found so far, and "_" for each letter still hidden.
    // For example, SNOWFLAKE after guessing S and A is "S_____A__".
    // You do not need to change this, or to understand every line of it.
    var maskedWord: String {
        var result: String = ""
        for character in secretWord {
            let letter: String = String(character)
            if guessedLetters.contains(letter) {
                result += letter
            } else {
                result += "_"
            }
        }
        return result
    }

    var body: some View {
        VStack(spacing: 24) {

            // The title.
            Text("Word Guess")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))

            // The hearts.
            // You do not need to change this. It draws one heart for each wrong
            // guess allowed. Hearts that are used up are empty, and the hearts
            // bounce each time wrongGuesses changes.
            HStack(spacing: 8) {
                ForEach(0..<maximumWrongGuesses, id: \.self) { heartNumber in
                    if heartNumber < maximumWrongGuesses - wrongGuesses {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(Color.red)
                    } else {
                        Image(systemName: "heart")
                            .foregroundStyle(Color.gray)
                    }
                }
            }
            .font(.title)
            .symbolEffect(.bounce, value: wrongGuesses)

            Spacer()

            // The secret word, one tile for each letter.
            // You do not need to change this. It draws one tile for each letter in maskedWord.
            // When a letter is found, its tiles change with a little bounce.
            let tiles: [String] = letters(in: maskedWord)
            HStack(spacing: 5) {
                ForEach(0..<tiles.count, id: \.self) { position in
                    LetterTileView(letter: tiles[position])
                }
            }
            .animation(.bouncy, value: guessedLetters)

            // The message for the player.
            Text(message)
                .font(.system(.headline, design: .rounded))
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.center)

            // More of the game can show here, under the message.
            // For example, a line of text made by lettersLine(letters:).

            Spacer()

            // The keyboard.
            // You do not need to change this, except for the .disabled line.
            // It draws one row of keys for each item in keyboardRows. When a key
            // is clicked, it calls guess(letter:) with that key's letter.
            VStack(spacing: 8) {
                ForEach(keyboardRows, id: \.self) { row in
                    HStack(spacing: 5) {
                        ForEach(letters(in: row), id: \.self) { letter in
                            Button {
                                guess(letter: letter)
                            } label: {
                                Text(letter)
                                    .font(.system(.title3, design: .rounded, weight: .bold))
                                    .foregroundStyle(Color.white)
                                    .frame(width: 34, height: 44)
                                    // TRY: Change the colour of the keys.
                                    .background(
                                        RoundedRectangle(cornerRadius: 8)
                                            .fill(Color.blue)
                                    )
                            }
                            .buttonStyle(.plain)
                            // Do not draw a ring around the key that the Tab key has chosen.
                            .focusable(false)
                            // This line decides when a key cannot be clicked.
                            // Now, every key stops working when the hearts are gone.
                            // This is the one line in the keyboard that you may change.
                            .disabled(wrongGuesses == maximumWrongGuesses)
                        }
                    }
                }
            }
        }
        .padding(24)
        // How big the game's window is on the Mac. It can be made taller or wider.
        .frame(minWidth: 520, minHeight: 680)
        .background(
            // TRY: Change the background colours. Keep the opacity low so the tiles stand out.
            LinearGradient(
                colors: [Color.teal.opacity(0.25), Color.blue.opacity(0.15)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    // MARK: - Functions

    // Runs when the player clicks a letter on the keyboard.
    // The letter is added to guessedLetters, so the tiles can show it.
    // A letter that is not in the secret word also costs one heart.
    // letter is the letter on the key, such as "A".
    func guess(letter: String) {

        // Remember this letter, so the tiles can show it.
        // You do not need to change this line.
        guessedLetters.append(letter)

        // A letter that is not in the secret word is a wrong guess.
        if isInSecretWord(letter: letter) == false {

            // It costs one heart.
            wrongGuesses += 1
        }
    }

    // The three functions below came with the game: isInSecretWord(letter:),
    // lettersLine(letters:), and letters(in:). You can call them in your own code.
    // You do not need to change them, or to understand every line of them.

    // Gives back true when the letter is in the secret word, and false when it is not.
    // You do not need to change this function.
    // letter is one capital letter, such as "A".
    func isInSecretWord(letter: String) -> Bool {
        var found: Bool = false
        for secretLetter in letters(in: secretWord) {
            if secretLetter == letter {
                found = true
            }
        }
        return found
    }

    // Gives back one line of text with every letter in a list, with spaces between them.
    // For example, ["S", "E", "A"] gives back "S  E  A  ".
    // An empty list gives back "", a piece of text with nothing in it.
    // You can use this to show a list of letters on the screen.
    // You do not need to change this function.
    // letters is the list of letters to put in the line.
    func lettersLine(letters: [String]) -> String {
        var line: String = ""
        for letter in letters {
            line += "\(letter)  "
        }
        return line
    }

    // Gives back a list of the letters in a piece of text.
    // For example, "CAT" gives back ["C", "A", "T"].
    // You do not need to change this, or to understand every line of it.
    // text is the piece of text to split into letters.
    func letters(in text: String) -> [String] {
        var result: [String] = []
        for character in text {
            result.append(String(character))
        }
        return result
    }
}

#Preview {
    WordGuessView()
}
