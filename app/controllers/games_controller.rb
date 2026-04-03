class GamesController < ApplicationController
  VOWELS = %w[A E I O U].freeze
  CONSONANTS = (('A'..'Z').to_a - VOWELS).freeze

  def new
  @letters = Array.new(5) { VOWELS.sample }
  @letters += Array.new(5) { CONSONANTS.sample }
  @letters.shuffle!
  end

  def score
    @letters = params[:letters].split(" ")
    @word = params[:word].upcase

    if @word.chars.all? { |letter| @word.chars.count(letter) <= @letters.count(letter) }
      response = Faraday.get("https://api.dictionaryapi.dev/api/v2/entries/en/#{@word.downcase}")
      if response.status == 200
        @result = :valid
      else
        @result = :invalid_word
      end
    else
      @result = :invalid_grid
    end
  end
end
