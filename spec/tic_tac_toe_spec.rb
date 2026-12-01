# Write tests for your Tic Tac Toe project. In this situation, it’s not quite as straightforward as just coming up with inputs and making sure the method returns the correct thing. You’ll need to make sure the tests that determine victory or loss conditions are correctly assessed.

#     Start by writing tests to make sure players win when they should, 
#     e.g. when the board reads X X X across the top row, your #game_over method (or its equivalent) should trigger.
#     Test each of your critical methods to make sure they function properly and handle edge cases.
#     Use mocks/doubles to isolate methods to make sure that they’re sending back the right outputs.

require "../lib/board"

# frozen_string_literal: true

RSpec.describe Board do
  describe "winner?" do
    it "Checks for the win condition" do
      expect(win_conditions).to eq([
      [0, 1, 2], [3, 4, 5], [6, 7, 8],
      [0, 3, 6], [1, 4, 7], [2, 5, 8],
      [0, 4, 8], [2, 4, 6]
    ])
    end
  end
end
