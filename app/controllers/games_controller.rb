class GamesController < ApplicationController
  require "json"
  require "open-uri"

  def new
    @alphabet = ("a".."z").to_a
    @letters = []
    10.times { @letters << @alphabet.sample }
  end

  def score
    letters = count_letter(params[:letters])
    attempt = count_letter(params[:word])
    @score = ""
    if compare?(letters, attempt)
      if english?(params[:word])
        @score =  "You won"
      else
        @score = "Sorry but #{params[:word]} isn't an english word"
      end
    else
      @score = "Sorry but #{params[:word]} can't be found in #{params[:letters]}"
    end

  end

  def count_letter(word)
    count = {}
    word.split("").each do |letter|
      if count.has_key?(letter)
        count[letter] += 1
      else
        count[letter] = 1
      end
    end
    return count
  end

  def compare?(letters, attempt)
    valid = true
    attempt.each_key do |key|
      unless letters.has_key?(key) && (attempt[key] <= letters[key])
        valid = false
      end
    end
    return valid
  end
end

def english?(attempt)
  url = "https://dictionary.lewagon.com/#{attempt}"
  word_serialized = URI.parse(url).read
  word = JSON.parse(word_serialized)
  return word["found"]
end
