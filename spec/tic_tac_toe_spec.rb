# Write tests for your Tic Tac Toe project. In this situation, it’s not quite as straightforward as just coming up with inputs and making sure the method returns the correct thing. You’ll need to make sure the tests that determine victory or loss conditions are correctly assessed.

#     Start by writing tests to make sure players win when they should, 
#     e.g. when the board reads X X X across the top row, your #game_over method (or its equivalent) should trigger.
#     Test each of your critical methods to make sure they function properly and handle edge cases.
#     Use mocks/doubles to isolate methods to make sure that they’re sending back the right outputs.

require_relative "../lib/board"

RSpec.describe Board do
  let(:board) { Board.new }

  before do
    board.place_mark(0, " X ")
    board.place_mark(1, " X ")
    board.place_mark(2, " X ")
  end
  describe "winner?" do
    it "Wins when it has the top row" do
      expect(board.winner?).to eq(true)
    end
  end

  before do
    board.place_mark(3, " O ")
    board.place_mark(4, " O ")
    board.place_mark(5, " O ")
  end

  describe "winner?" do
    it "Wins when it has the middle row" do
      expect(board.winner?).to eq(true)
    end
  end

  before do
    board.place_mark(1, " X ")
    board.place_mark(2, " O ")
    board.place_mark(3, " X ")
    board.place_mark(4, " X ")
    board.place_mark(5, " O ")
    board.place_mark(6, " O ")
    board.place_mark(7, " O ")
    board.place_mark(8, " X ")
    board.place_mark(9, " X ")
  end

  describe "full?" do
    it "The board is full so the game is a Draw" do
      expect(board.full?).to eq(true)
    end
  end
end
