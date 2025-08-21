class Hangman
  attr_reader :actual_word, :masked_word, :mask_index, :mask_map

  def initialize
    @actual_word = get_random_word
    @masked_word, @mask_index = mask_word(@actual_word)
    @mask_map = map_mask_index
  end

  def get_random_word
    words = File.readlines("words.txt", chomp: true)
    words = words.select! { |w| w.length.between?(5, 12)}
    words.sample
  end

  def mask_word(word, fraction = 0.5)
    characters = word.chars

    hide_count = [[(word.length * fraction).round, word.length - 1].min, 1].max
    hide_index = (0...characters.length).to_a.sample(hide_count)

    masked = characters
      .map.with_index { |char, i| hide_index.include?(i) ? "_" : char }
    
    [masked, hide_index]
  end

  def map_mask_index
    mapping = Hash.new { |h,k| h[k] = [] }
    @mask_index.each do |mask_index|
      mapping[@actual_word[mask_index]] << mask_index
    end
    mapping
  end
end

