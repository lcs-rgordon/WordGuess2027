//
//  LetterTileView.swift
//  WordGuess
//
//  Draws one square tile in the secret word.
//  A letter that has been found shows on a coloured tile.
//  A letter still hidden (an underscore, "_") shows as an empty tile.
//  You do not need to change this file.
//

import SwiftUI

struct LetterTileView: View {

    // MARK: - Stored properties

    // The letter to show on this tile, or "_" when it is still hidden.
    let letter: String

    // MARK: - Computed properties

    var body: some View {
        ZStack {
            if letter == "_" {

                // A hidden letter: an empty tile with a border.
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.teal.opacity(0.15))
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.teal, lineWidth: 3)

            } else {

                // A letter that has been found.
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.teal)
                Text(letter)
                    .font(.system(size: 26, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.white)
                    // Shrink the letter a little if the tile is narrow.
                    .minimumScaleFactor(0.5)
            }
        }
        // Tiles may be up to 44 points wide, and are always 54 points tall,
        // so a long word's tiles get narrower but every tile lines up.
        .frame(maxWidth: 44)
        .frame(height: 54)
    }
}

#Preview {
    HStack {
        LetterTileView(letter: "S")
        LetterTileView(letter: "_")
        LetterTileView(letter: "O")
    }
    .padding()
}
